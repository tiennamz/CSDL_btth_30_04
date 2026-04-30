CREATE DATABASE bt_30_04;
USE bt_30_04;

CREATE TABLE teachers(
	teacher_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL,
    salary BIGINT CHECK(salary > 0)

);

CREATE TABLE courses(
	course_id INT PRIMARY KEY AUTO_INCREMENT,
    course_name VARCHAR(100) NOT NULL,
    teacher_id INT,
    FOREIGN KEY (teacher_id) REFERENCES teachers(teacher_id),
    credits INT NOT NULL CHECK(credits > 0),
    tuition_fee INT NOT NULL CHECK(tuition_fee > 0)

);

CREATE TABLE students(
	student_id INT PRIMARY KEY AUTO_INCREMENT,
    full_name VARCHAR(100) NOT NULL, 	
    date_of_birth DATE,
    gender ENUM('Nam', 'Nữ')


);

CREATE TABLE enrollments(
	enrollment_id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT,
    FOREIGN KEY (student_id) REFERENCES students(student_id),
	course_id INT,
    FOREIGN KEY (course_id) REFERENCES courses(course_id),
	date_of_enrollment DATE,
    score FLOAT 

);


INSERT INTO teachers (full_name, salary) 
VALUES
('Phạm Minh Tuấn', 15500000.00),
('Lê Thị Hương Giang', 18200000.00),
('Vũ Hoàng Bách', 16800000.00);


INSERT INTO courses (course_name, teacher_id, credits, tuition_fee) 
VALUES
('Toán Rời Rạc', 1, 3, 1500000.00),
('Lập Trình Hướng Đối Tượng', 2, 4, 2000000.00),
('Hệ Quản Trị Cơ Sở Dữ Liệu', 2, 3, 1800000.00),
('Mạng Máy Tính Căn Bản', 3, 3, 1500000.00),
('Cấu Trúc Dữ Liệu Và Giải Thuật', 3, 4, 2500000.00),
('Phát Triển Ứng Dụng Di Động', NULL, 3, 1900000.00); 


INSERT INTO students (full_name, date_of_birth, gender) 
VALUES
('Đỗ Tiến Nam', '2007-08-15', 'Nam'),
('Nguyễn Hải Đăng', '2007-02-20', 'Nam'),
('Trần Mai Phương', '2007-05-12', 'Nữ'),
('Lê Quyết Thắng', '2007-11-05', 'Nam'),
('Phạm Quỳnh Anh', '2007-03-28', 'Nữ'),
('Vũ Đức Mạnh', '2007-07-10', 'Nam'),
('Hoàng Bích Trâm', '2007-12-22', 'Nữ'),
('Ngô Kiến Quốc', '2007-09-18', 'Nam'),
('Đặng Thùy Trang', '2007-01-14', 'Nữ'),
('Bùi Tuấn Kiệt', '2007-06-30', 'Nam');


INSERT INTO enrollments (student_id, course_id, date_of_enrollment, score) 
VALUES
(1, 1, '2025-08-15', 8.50),
(1, 2, '2025-08-16', 9.00),
(2, 1, '2025-08-15', 7.50),
(2, 4, '2025-08-18', 8.00),
(3, 2, '2025-08-17', 9.50),
(3, 5, '2025-08-20', 8.50),
(4, 3, '2025-08-19', 7.00),
(4, 6, '2025-08-21', 8.00),
(5, 1, '2025-08-22', 6.50),
(6, 4, '2025-08-23', 7.50),
(7, 2, '2025-08-24', 8.50),
(8, 3, '2025-08-25', 9.00),
(9, 6, '2025-08-26', 7.50),
(10, 5, '2026-01-10', NULL), 
(1, 3, '2026-01-12', NULL);

-- 	Các giảng viên môn 'IT' vừa được duyệt tăng lương cơ bản thêm 10%. Hãy viết lệnh để tăng lương trong hệ thống. 

UPDATE teachers
SET salary = salary * 1.1
WHERE teacher_id IN (
	SELECT teacher_id
	FROM courses
    WHERE course_name = 'IT'

);

