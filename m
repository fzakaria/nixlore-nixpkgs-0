From: "VeilSilence" <VeilSilence@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: fceux-qt6
Date: Wed, 26 Nov 2025 11:14:25 +0000
Message-ID: <465225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465225
X-GitHub-Login: VeilSilence
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Steps to reproduce

Nixpkgs commit: ee09932cedcef15aaf476f9343d1dea2cb77e261
1: Install fceux-qt6
2: Build error

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/314826148

### Relevant log output

```console
[  7%] Building CXX object src/CMakeFiles/fceux.dir/netplay.cpp.o
make[2]: *** [src/CMakeFiles/fceux.dir/build.make:365: src/CMakeFiles/fceux.dir/movie.cpp.o] Error 2
/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash: -c: line 1: syntax error near unexpected token `>'
/nix/store/rlq03x4cwf8zn73hxaxnx0zn5q9kifls-bash-5.3p3/bin/bash: -c: line 1: `cd /build/source/build/src && 
/nix/store/vr15iyyykg9zai6fpgvhcgyw7gckl78w-gcc-wrapper-14.3.0/bin/g++ -DFCEUDEF_DEBUGGER -DFCEUX_BUILD_TIMESTAMP="\"00:00:00  Jan 01 1980\"" -DHAVE_ASPRINTF -DLUA_USE_LINUX -DQT_CORE_LIB -DQT_DBUS_LIB -DQT_DEPRECATED_WARNINGS -DQT_GUI_LIB -DQT_HELP_LIB -DQT_NETWORK_LIB -DQT_NO_DEBUG -DQT_OPENGLWIDGETS_LIB 
-DQT_OPENGL_LIB -DQT_QMLINTEGRATION_LIB -DQT_QML_LIB -DQT_SQL_LIB -DQT_UITOOLS_LIB -DQT_WIDGETS_LIB -DX264_API_IMPORTS -D_GNU_SOURCE=1 -D_HAS_X11 -D_HAS_XKB 
-D_REENTRANT -D_S9XLUA_H -D_SYSTEM_MINIZIP -D_USE_LIBAV -D_USE_X264 -D__FCEU_QNETWORK_ENABLE__ -D__FCEU_QSCRIPT_ENABLE__ -D__QT_DRIVER__ -D__QT_UI_TOOLS__ 
-D__SDL__ -I/build/source/build/src/fceux_autogen/include -I/nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtDBus 
-I/nix/store/q0v782wajb13g2xh6vypazvcmwlpc1qg-qttools-6.10.1/include/QtUiPlugin -I/build/source/src -I/build/source/src/drivers -isystem 
/nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtWidgets -isystem /nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtCore -isystem /nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtGui -isystem 
/nix/store/zgpfg77x3nq1x6f7xlbg01g4ql21yn2w-qtdeclarative-6.10.1/include/QtQml -isystem 
/nix/store/zgpfg77x3nq1x6f7xlbg01g4ql21yn2w-qtdeclarative-6.10.1/include/QtQmlIntegration -isystem 
/nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtNetwork -isystem 
/nix/store/q0v782wajb13g2xh6vypazvcmwlpc1qg-qttools-6.10.1/include/QtUiTools -isystem 
/nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtOpenGLWidgets -isystem 
/nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtOpenGL -isystem /nix/store/q0v782wajb13g2xh6vypazvcmwlpc1qg-qttools-6.10.1/include/QtHelp -isystem /nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/include/QtSql -isystem 
/nix/store/zp6r9bxds1hldvkx1vbrk0d1ady17zhh-qtbase-6.10.1/mkspecs/linux-g++ -O3 -DNDEBUG   
src/CMakeFiles/fceux.dir/compiler_depend.tssrc/CMakeFiles/fceux.dir/compiler_depend.tsAND:src/CMakeFiles/fceux.dir/compiler_depend.tsSTREQUAL:src/CMakeFiles/fceux.dir/compiler_depend.tsTARGET_PROPERTY:TYPE>,EXECUTABLE>,src/CMakeFiles/fceux.dir/compiler_depend.tsBOOL:src/CMakeFiles/fceux.dir/compiler_depend.tsTARGET_PROPERTY:QT_ENABLE_QML_DEBUG>>>:QT_QML_DEBUG> -Wall -Wno-write-strings -Wno-parentheses -Wno-unused-local-typedefs -fPIC 
-I/nix/store/qqz8l3jpsrkz0w9k8iksmc2dv2lsqv5c-minizip-1.3.1/include/minizip 
-I/nix/store/7dny77ld937lanrjbchdnfmai8iv8qg0-x264-0-unstable-2025-01-03-dev/include -I/nix/store/c1sg6zbmdq5pc8bw3h58563w7aw8p2c3-ffmpeg-8.0-dev/include 
-I/nix/store/crgawvhg4k8lh37mp40jiqg11rdyv5g0-libxkbcommon-1.11.0-dev/include -I/nix/store/zrk9hppfabwygs5nmqcwn9xmlw93zbj3-sdl2-compat-2.32.58-dev/include 
-I/nix/store/zrk9hppfabwygs5nmqcwn9xmlw93zbj3-sdl2-compat-2.32.58-dev/include/SDL2 -I/nix/store/z9xl0wlld9ln9a4q3vwhdmrm5jpb6yxd-lua-5.1.5/include -fPIC -MD 
-MT src/CMakeFiles/fceux.dir/netplay.cpp.o -MF CMakeFiles/fceux.dir/netplay.cpp.o.d -o CMakeFiles/fceux.dir/netplay.cpp.o -c /build/source/src/netplay.cpp'
make[2]: *** [src/CMakeFiles/fceux.dir/build.make:379: src/CMakeFiles/fceux.dir/netplay.cpp.o] Error 2
make[1]: *** [CMakeFiles/Makefile2:109: src/CMakeFiles/fceux.dir/all] Error 2
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.17.9-Veil, NixOS, 25.11 (Xantusia), 25.11.20251125.dirty`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.32.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/b7y8n2gjl58r9zxr4kjza1z316ry6i1z-source`

### Notify maintainers

@sbruder 

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22). 
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/465225
