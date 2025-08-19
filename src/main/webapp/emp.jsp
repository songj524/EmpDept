<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style type="text/css">
table, th, td {
border: 1px solid #ccc;
border-collapse: collapse;
}
th, td {padding: 10px 20px;}
}

</style>
</head>
<body>
<table>
<form action="insert" method="post">
<input type="hidden" name="isUpdate" value="${isUpdate}" />
<tr><td>사원번호</td><td><input type="text" name="empno" value="${dto.empno}"/></td></tr>
<tr><td>사원이름</td><td><input type="text" name="ename" value="${dto.ename}"/></td></tr>
<tr><td>직무</td><td><input type="text" name="job" value="${dto.job}"/></td></tr>
<tr><td>상사번호</td><td><input type="text" name="mgr" value="${dto.mgr}"/></td></tr>
<tr><td>입사일</td><td><input type="text" name="hiredate" value="${dto.hiredate}"/></td></tr>
<tr><td>급여</td><td><input type="text" name="sal" value="${dto.sal}"/></td></tr>
<tr><td>커미션</td><td><input type="text" name="comm" value="${dto.comm}"/></td></tr>
<tr><td>부서번호</td><td><input type="text" name="deptno" value="${dto.deptno}"/></td></tr>
<tr><td>입력 / 수정</td><td><input type="submit" /></td></tr>
</form>
</table>
<table>
<tr style="background-color: lightblue">
<td>사원번호</td><td>사원이름</td><td>직무</td><td>상사번호</td><td>입사일</td><td>급여</td><td>커미션</td><td>부서번호</td>
</tr>
<c:forEach var="dto" items="${list}">
<tr>

<td><a href="updateForm?empno=${dto.empno}">${dto.empno}</a></td><td>${dto.ename}</td><td>${dto.job}</td>
<td>${dto.mgr}</td><td>${dto.hiredate}</td><td>${dto.sal}</td><td>${dto.comm}</td><td>${dto.deptno}</td>
<td><button type="button" onclick="location.href='delete?empno=${dto.empno}'">삭제</button></td>
</tr>
</c:forEach>
</table>
</body>
</html>