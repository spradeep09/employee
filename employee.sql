create database companyEmp;
drop database companyEmp;
use companyEmp;
create table Employee(
EMPLOYE_ID int,
FIRST_NAME varchar(25),
LAST_NAME varchar(25),
SALARY int,
JOINING_DATE varchar(10),
DEPARTMENT varchar(30),
primary key(EMPLOYE_ID)
);
insert into Employee(EMPLOYE_ID,FIRST_NAME,LAST_NAME,SALARY,JOINING_DATE,DEPARTMENT)value (
1,"Venkatesh","S",100000,"08/28/2015","BANKING"),(
2,"Ragavi","P",75000,"08/28/2015","BUSINESS"),(
3,"Gopinath","C",50000,"03/02/2016","PHARMA"),(
4,"Dinesh","G",50000,"03/02/2016","INSURANCE"),(
5,"Saibabu","E",40000,"07/08/2017","SOFTWARE"),(
6,"Hasan","S",29000,"07/08/2017","MANUFACTURING"),(
7,"Diviya","P",33000,"07/08/2017","HEALTHCARE"),(
8,"Aravindan","R",40000,"07/08/2017","HEALTHCARE"),(
9,"Sathish","MD",45000,"03/02/2016","AUTOMOBILE"),(
10,"Prasanth","PKP",34000,"03/02/2016","INSURANCE"),(
11,"Vijay","R",25681,"03/02/2016","BUSINESS"),(
12,"Sivakumar","K",54789,"03/02/2016","SOFTWARE");
select*from Employee;
use companyEmp;
create table Incentives(
EMPLOYEE_REF_ID int,
INCENTIVE_DATE varchar(30),
INCENTIVE_AMOUNT int,
foreign key(EMPLOYEE_REF_ID)references Employee(EMPLOYE_ID)
);
insert into Incentives(EMPLOYEE_REF_ID,INCENTIVE_DATE,INCENTIVE_AMOUNT)value(
1,"01-FEB-16",5000),(
2,"01-FEB-16",3000),(
3,"01-FEB-17",4000),(
1,"01-JAN-17",4500),(
2,"01-JAN-17",3500);
select*from Incentives;
-- Get all employee details from the employee table
select*from Employee;
-- Get First_Name,Last_Name from employee table
select FIRST_NAME,LAST_NAME from Employee;
-- Get First_Name for Employee table using alias name" Employee Name"
select FIRST_NAME as Employee from Employee Name;
-- Get First_Name from employee table in upper case
select upper(FIRST_NAME) from Employee;
-- Get First_Name from employee table in lower case
select lower(FIRST_NAME) from Employee;
-- Get unique DEPARTMENT from employee table
select distinct DEPARTMENT from Employee;
-- select first 3 character of FIRST_NAME from EMPLOYEE
select substr(FIRST_NAME,1,3) from Employee;
-- Get position of 'a' in name 'ragavi' from employee table
select position('a' in "RAGAVI") from Employee;
-- Get FIRST_NAME from employee table after removing white space from right side
select rtrim(FIRST_NAME) from Employee;
-- Get FIRST NAME from employee table after removing white space from left side
select ltrim(FIRST_NAME) from Employee;  
-- Get length of FIRST_NAME from employee table
select length(FIRST_NAME) from Employee;
-- Get First_Name from employee table after replacing 'a' with '$'
select replace(FIRST_NAME,"a","$") from Employee;
-- Get First_Name and Last_Name as single column from employee table by a'_'
select concat(FIRST_NAME,'_',LAST_NAME) from Employee
-- Get FIRST_NAME,joining year,joining Month,joining Date from employee table
select concat(FIRST_NAME,"",JOINING_DATE) from Employee;
-- Get all employee details from the employee table order by First_Name Ascending
select*from Employee order by FIRST_NAME;
-- Get all employee details from the employee table order by First_Name descending
select*from Employee order by FIRST_NAME des;
