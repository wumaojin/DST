@echo off
setlocal enabledelayedexpansion
if exist modoverrides.lua  (
	echo 正在去除无用信息,并保存至临时文件...
	echo.
   	for /f %%i in (modoverrides.lua) do (
		echo %%i|findstr workshop >> 临时文件.txt
	)
	echo 去除成功,正在提取mod编号并保存至新文件...
	echo.
	for /f %%i in (临时文件.txt) do (
		set str=%%i
		set str1=!str:["workshop-=!
		set str2=!str1:"]=!
		set str3="!str2:~0,-2!"
		echo ServerModSetup(!str3!^)>> dedicated_server_mods_setup.lua
	)
	echo 生成成功！
	echo.
	echo 删除临时文件
	del 临时文件.txt
	echo.
	echo 成功！生成的文件在代码同目录下,替换至游戏目录mods文件夹下即可
	echo.
)  else (
	echo.
    echo 文件不存在,请将代码和modoverrides.lua文件放一起
	echo.
)
pause


rem                                                        --by橙之刃2119820756