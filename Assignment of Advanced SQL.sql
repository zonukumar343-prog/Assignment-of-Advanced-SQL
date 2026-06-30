### Answer 1

#A CTE is a temporary result set defined within a SQL statement, Large queries become easier to understand by separating calculations and filtering into named sections.



### Answer 2

#Updatable View
#A view is updatable when each row in the view maps directly to a single row in one base table.
#example, 
CREATE VIEW EmployeeView AS
SELECT EmployeeID, Name, Salary
FROM Employees;

#Read-only View
#A view becomes read-only when it contains operations that prevent SQL from determining which base table row should be modified.
#Example,
CREATE VIEW DepartmentSalary AS
SELECT DepartmentID, AVG(Salary) AS AvgSalary
FROM Employees
GROUP BY DepartmentID;
#Reason: AvgSalary is a calculated value. SQL cannot determine how to distribute the new average among all employees in that department.



### Answer 3

#A stored procedure is a precompiled collection of SQL statements stored in the database. It can be executed whenever needed by calling its name instead of writing the same SQL queries repeatedly.
#Reduces Code Repetition,
#Write the SQL code once and reuse it multiple times.
#Avoids writing the same query again and again.



### Answer 4

# A trigger is a special type of stored program that automatically executes when a specified database event occurs, such as an INSERT, UPDATE, or DELETE operation on a table.
# Triggers are used >
#Automatically enforce business rules without requiring application code.
#Maintain data integrity by preventing invalid changes.
#Audit changes by recording who changed data and when.
#Synchronize related tables automatically.
#Perform automatic calculations or updates after data modifications.
CREATE TRIGGER LogSalaryUpdate
AFTER UPDATE ON Employees
FOR EACH ROW
INSERT INTO SalaryAudit(EmployeeID, OldSalary, NewSalary, ChangeDate)
VALUES (OLD.EmployeeID, OLD.Salary, NEW.Salary, NOW());
#Now, whenever an employee's salary is updated, the trigger automatically inserts a record into the SalaryAudit table.
UPDATE Employees
SET Salary = 65000
WHERE EmployeeID = 101;



### Answer 5

#Data modelling is the process of designing the structure of a database by defining tables, columns, and relationships. It helps create a clear, efficient, and maintainable database design.
#Normalization is the process of organizing data into related tables to eliminate redundancy and improve data integrity. Together, data modelling and normalization produce a database that is efficient, consistent, scalable, and easy to maintain.



use sys;

CREATE TABLE Products (
ProductID INT PRIMARY KEY,
ProductName VARCHAR(100),
Category VARCHAR(50),
Price DECIMAL(10,2));

select * from products;

INSERT INTO Products VALUES
(1, 'Keyboard', 'Electronics', 1200),
(2, 'Mouse', 'Electronics', 800),
(3, 'Chair', 'Furniture', 2500),
(4, 'Desk', 'Furniture', 5500);

CREATE TABLE Sales (
SaleID INT PRIMARY KEY,
ProductID INT,
Quantity INT,
SaleDate DATE,
FOREIGN KEY (ProductID) REFERENCES Products(ProductID));

select * from sales;

INSERT INTO Sales VALUES
(1, 1, 4, '2024-01-05'),
(2, 2, 10, '2024-01-06'),
(3, 3, 2, '2024-01-10'),
(4, 4, 1, '2024-01-11');



### Answer 6

with Product_Revanue as (
select p.ProductID,
p.ProductName,
p.Price,
s.Quantity,
(s.Quantity*p.Price) Total_Revanue
from Products p
join Sales s
on p.ProductID = s.ProductID)
select * from Product_Revanue
where Total_Revanue > 3000;



### Answer 7

create view vw_CategorySummary as
select Category, 
count(*) TotalProduct,
avg(Price) Avg_Price
from Products
group by Category;

Select * from vw_CategorySummary;



### Answer 8 

create view vw_ProductDetails as
select ProductID,
ProductName,
Price
from Products;

update vw_ProductDetails
set Price = 1500
where ProductID = 1;

select * from vw_Productdetails
where ProductId = 1;



### Answer 9


DELIMITER $$

CREATE PROCEDURE GetProductsByCategory(
IN p_Category VARCHAR(50))
BEGIN
SELECT *
FROM Products
WHERE Category = p_Category;
END $$
DELIMITER ;

call getproductsbycategory("Electronics");



### Answer 10


CREATE TABLE ProductArchive (
ProductID INT,
ProductName VARCHAR(100),
Category VARCHAR(50),
Price DECIMAL(10,2),
DeletedAt DATETIME);

DELIMITER $$

CREATE TRIGGER trg_AfterDeleteProduct
AFTER DELETE
ON Products
FOR EACH ROW
BEGIN
INSERT INTO ProductArchive
(ProductID,
ProductName,
Category,
Price,
DeletedAt)
VALUES
(OLD.ProductID,
OLD.ProductName,
OLD.Category,
OLD.Price,
NOW());
END $$
DELIMITER ;

SELECT *
FROM ProductArchive;