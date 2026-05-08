create database miniProject;

use miniProject;

create table Department(
dept_id int auto_increment primary key,
dept_name varchar(100) not null,
location varchar(100)
);

create table Employee(
emp_id int auto_increment primary key,
emp_name varchar(100) not null,
gender int default 1,
birth_date date,
salary decimal(10,2),
dept_id int,

foreign key (dept_id) references Department(dept_id)
);

create table Project(
project_id int primary key auto_increment,
project_name varchar(150) not null,
emp_id int,
start_date date default (current_date),
end_date date,

foreign key (emp_id) references Employee(emp_id)
);

alter table Employee
add email Varchar(100) unique not null;

alter table Project
modify project_name varchar(200) not null;

alter table Project
modify end_date date ;

insert into Department(dept_id,dept_name,location) values
(1,'IT','Ha noi'),
(2,'Hr','HCM'),
(3,'Marketing','Da nang');

insert into  Employee(emp_id,emp_name,gender,birth_date,salary,dept_id,email) values
(1,'Nguyen Van A',1,'1990-01-15',1500,1,'a@gmail.com'),
(2,'Tran Thi B',1,'1990-01-15',1500,1,'a@gmail.com'),
(3,'Nguyen Van C',1,'1990-01-15',1500,1,'a@gmail.com'),
(4,'Nguyen Van D',1,'1990-01-15',1500,1,'a@gmail.com');


