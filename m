From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpv: drop dev output from mpv-unwrapped
Date: Sun, 24 May 2026 19:37:36 +0000
Message-ID: <523500.c4529763417@nixpkgs.nixlore.dev>
In-Reply-To: <523500@nixpkgs.nixlore.dev>
References: <523500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523500#issuecomment-4529763417
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 523500`
Commit: `83b0650b9194203c777f5ee5cda51feb136fa022`

---
### `x86_64-linux`

  :x: 23 packages failed to build:

- bluebubbles
- castero
- cine
- delfin
- hydrus
- jellyfin-mpv-shim
- jftui
- kdePackages.kalarm
- klipperscreen
- linux-wallpaperengine
- memento
- minitube
- mpc-qt
- mpvpaper
- plex-mpv-shim
- python313Packages.mpv
- python314Packages.mpv
- qimgv
- qtgreet
- simple-live-app
- switchfin
- tomato-c
- vidcutter

  :white_check_mark: 32 packages built:

- adl
- ani-cli
- cplay-ng
- curseradio
- dmlive
- dra-cla
- ff2mpv
- ff2mpv-go
- gonic
- gophertube
- gtk-pipe-viewer
- hypnotix
- invidtui
- jellyfin-tui
- jellytui
- kikoplay
- mov-cli
- mpv
- mpv-handler
- photoqt
- pipe-viewer
- previewqt
- radio-cli
- radioboat
- somafm-cli
- stremio-linux-shell
- subtitleedit
- svp
- wtwitch
- youtube-tui
- ytfzf
- ytui-music

---

Error logs: `x86_64-linux`

bluebubbles
<pre>           &lt;asynchronous suspension&gt;
           #6      CommandRunner.runCommand (package:args/command_runner.dart:212:13)
           &lt;asynchronous suspension&gt;
           #7      FlutterCommandRunner.runCommand.&lt;anonymous closure&gt; (package:flutter_tools/src/runner/flutter_command_runner.dart:492:9)
           &lt;asynchronous suspension&gt;
           #8      AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #9      FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:431:5)
           &lt;asynchronous suspension&gt;
           #10     run.&lt;anonymous closure&gt;.&lt;anonymous closure&gt; (package:flutter_tools/runner.dart:98:11)
           &lt;asynchronous suspension&gt;
           #11     AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #12     main (package:flutter_tools/executable.dart:99:3)
           &lt;asynchronous suspension&gt;

[        ] Running 1 shutdown hook
[   +4 ms] Shutdown hooks complete
[  +24 ms] exiting with code 1</pre>

delfin
<pre>Version: 1.10.2
Source dir: /build/source
Build dir: /build/source/build
Build type: native build
Project name: delfin
Project version: 0.4.8
Rust compiler for the host machine: rustc -C linker=gcc (rustc 1.95.0 &quot;1.95.0&quot;)
Rust linker for the host machine:  ld.bfd 2.46
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/1m05k7xgfnw6jc21xxk5681ni3ar97wf-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency gtk4 found: YES 4.22.4
Run-time dependency libadwaita-1 found: YES 1.9.0
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency mpv found: NO (tried pkgconfig)

meson.build:12:0: ERROR: Dependency &quot;mpv&quot; not found, tried pkgconfig

A full log can be found at /build/source/build/meson-logs/meson-log.txt</pre>

jftui
<pre>   11 | #include &lt;mpv/client.h&gt;
      |          ^~~~~~~~~~~~~~
compilation terminated.
In file included from src/config.h:4,
                 from src/net.c:2:
src/shared.h:11:10: fatal error: mpv/client.h: No such file or directory
   11 | #include &lt;mpv/client.h&gt;
      |          ^~~~~~~~~~~~~~
compilation terminated.
In file included from src/mpv.c:1:
src/mpv.h:5:10: fatal error: mpv/client.h: No such file or directory
    5 | #include &lt;mpv/client.h&gt;
      |          ^~~~~~~~~~~~~~
compilation terminated.
In file included from src/main.c:1:
src/shared.h:11:10: fatal error: mpv/client.h: No such file or directory
   11 | #include &lt;mpv/client.h&gt;
      |          ^~~~~~~~~~~~~~
compilation terminated.
make: *** [Makefile:41: build/jftui] Error 1</pre>

kdePackages.kalarm
<pre>-- Looking for XOpenDisplay in /nix/store/7gwd2kvkx1s369cwiv5z4x2xjxbppav6-libx11-1.8.13/lib/libX11.so;/nix/store/l1im0bii1ld332kcgg0gr72k6xla2dq1-libxext-1.3.7/lib/libXext.so
-- Looking for XOpenDisplay in /nix/store/7gwd2kvkx1s369cwiv5z4x2xjxbppav6-libx11-1.8.13/lib/libX11.so;/nix/store/l1im0bii1ld332kcgg0gr72k6xla2dq1-libxext-1.3.7/lib/libXext.so - found
-- Looking for gethostbyname
-- Looking for gethostbyname - found
-- Looking for connect
-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
CMake Error at /nix/store/r9941n32g4wyvggz2703dlplbdq8a6rd-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
  Could NOT find Libmpv (missing: Libmpv_INCLUDE_DIRS) (Required is at least
  version &quot;2.2.0&quot;)
Call Stack (most recent call first):
  /nix/store/r9941n32g4wyvggz2703dlplbdq8a6rd-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
  cmake/modules/FindLibmpv.cmake:52 (find_package_handle_standard_args)
  CMakeLists.txt:147 (find_package)

-- Configuring incomplete, errors occurred!</pre>

linux-wallpaperengine
<pre>-- Looking for gethostbyname - found
-- Looking for connect
-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
-- Found OpenGL: /nix/store/dpi7sgi4dmnddwjwdi57d8x06sx49vkn-libglvnd-1.7.0/lib/libOpenGL.so
-- Found GLEW: /nix/store/sgv15gwny6xh4vsj775h8x1w6fgrk6n1-glew-2.2.0-dev/lib/cmake/glew/glew-config.cmake
-- Found GLUT: /nix/store/l4vddxkxwpm5991ga0jmcr57cl50bafi-freeglut-3.8.0/lib/libglut.so
-- Found ZLIB: /nix/store/61a1nwx3w6rqyaisj5rn1sal1981apm7-zlib-1.3.2/lib/libz.so (found version &quot;1.3.2&quot;)
CMake Error at /nix/store/r9941n32g4wyvggz2703dlplbdq8a6rd-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
  Could NOT find MPV (missing: MPV_INCLUDE_DIR)
Call Stack (most recent call first):
  /nix/store/r9941n32g4wyvggz2703dlplbdq8a6rd-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
  CMakeModules/FindMPV.cmake:73 (find_package_handle_standard_args)
  CMakeLists.txt:33 (find_package)

-- Configuring incomplete, errors occurred!</pre>

memento
<pre>-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Found JsonC: /nix/store/6i31ijsdf1f9rwrismd143qdhj6i96sk-json-c-0.18/lib/libjson-c.so
-- Found libzip: /nix/store/h05vjlnh3zmbln8b6zm0y8a5d4aspirv-libzip-1.11.4/lib/libzip.so
CMake Error at /nix/store/r9941n32g4wyvggz2703dlplbdq8a6rd-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
  Could NOT find mpv (missing: mpv_INCLUDE_DIR)
Call Stack (most recent call first):
  /nix/store/r9941n32g4wyvggz2703dlplbdq8a6rd-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
  cmake/Findmpv.cmake:6 (find_package_handle_standard_args)
  CMakeLists.txt:139 (find_package)

-- Configuring incomplete, errors occurred!</pre>

minitube
<pre>      |                       ~~~~~~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtCore/QtCore:152:
/nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtCore/qlibraryinfo.h:49:20: note: declared here
   49 |     static QString location(LibraryLocation location)
      |                    ^~~~~~~~
src/main.cpp:94:22: warning: ignoring return value of &#x27;bool QTranslator::load(const QString&amp;, const QString&amp;, const QString&amp;, const QString&amp;)&#x27;, declared with attribute &#x27;nodiscard&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
   94 |     qtTranslator.load(QLatin1String(&quot;qt_&quot;) + QLocale::system().name(),
      |     ~~~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   95 |                       QLibraryInfo::location(QLibraryInfo::TranslationsPath));
      |                       ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtCore/QtCore:296:
/nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtCore/qtranslator.h:34:24: note: declared here
   34 |     [[nodiscard]] bool load(const QString &amp; filename,
      |                        ^~~~
src/main.cpp:114:20: warning: ignoring return value of &#x27;bool QTranslator::load(const QLocale&amp;, const QString&amp;, const QString&amp;, const QString&amp;, const QString&amp;)&#x27;, declared with attribute &#x27;nodiscard&#x27; [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-unused-result-Wunused-result8;;]
  114 |     translator.load(QLocale::system(), QString(), QString(), localeDir);
      |     ~~~~~~~~~~~~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/wzvm2pvf98a71v0scgfhmi01lqcxahfr-qtbase-6.11.0/include/QtCore/qtranslator.h:38:24: note: declared here
   38 |     [[nodiscard]] bool load(const QLocale &amp; locale,
      |                        ^~~~</pre>

mpc-qt
<pre>/build/source/build/src/mpc-qt_autogen/NX6PWWVH4D/../../../../src/ipc/../mpvwidget.h:11:10: fatal error: mpv/client.h: No such file or directory
   11 | #include &lt;mpv/client.h&gt;
      |          ^~~~~~~~~~~~~~
compilation terminated.
[30/60] Building CXX object src/CMakeFiles/mpc-qt.dir/platform/devicemanager.cpp.o
[31/60] Building CXX object src/CMakeFiles/mpc-qt.dir/logger.cpp.o
[32/60] Building CXX object src/CMakeFiles/mpc-qt.dir/platform/screensaver.cpp.o
[33/60] Building CXX object src/CMakeFiles/mpc-qt.dir/storage.cpp.o
[34/60] Building CXX object src/CMakeFiles/mpc-qt.dir/logwindow.cpp.o
[35/60] Building CXX object src/CMakeFiles/mpc-qt.dir/gotowindow.cpp.o
[36/60] Building CXX object src/CMakeFiles/mpc-qt.dir/openfiledialog.cpp.o
[37/60] Building CXX object src/CMakeFiles/mpc-qt.dir/favoriteswindow.cpp.o
[38/60] Building CXX object src/CMakeFiles/mpc-qt.dir/librarywindow.cpp.o
[39/60] Building CXX object src/CMakeFiles/mpc-qt.dir/platform/unify.cpp.o
[40/60] Building CXX object src/CMakeFiles/mpc-qt.dir/propertieswindow.cpp.o
[41/60] Building CXX object src/CMakeFiles/mpc-qt.dir/playlist.cpp.o
[42/60] Building CXX object src/CMakeFiles/mpc-qt.dir/helpers.cpp.o
[43/60] Building CXX object src/CMakeFiles/mpc-qt.dir/playlistwindow.cpp.o
[44/60] Building CXX object src/CMakeFiles/mpc-qt.dir/settingswindow.cpp.o
ninja: build stopped: subcommand failed.</pre>

mpvpaper
<pre>Build type: native build
Project name: mpvpaper
Project version: undefined
C compiler for the host machine: gcc (gcc 15.2.0 &quot;gcc (GCC) 15.2.0&quot;)
C linker for the host machine: gcc ld.bfd 2.46
Host machine cpu family: x86_64
Host machine cpu: x86_64
Library dl found: YES
Found pkg-config: YES (/nix/store/1m05k7xgfnw6jc21xxk5681ni3ar97wf-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency wayland-protocols found: YES 1.48
Run-time dependency wayland-client found: YES 1.25.0
Run-time dependency wayland-egl found: YES 18.1.0
Run-time dependency egl found: YES 1.5
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency mpv found: NO (tried pkgconfig)

meson.build:9:4: ERROR: Dependency &quot;mpv&quot; not found, tried pkgconfig

A full log can be found at /build/source/build/meson-logs/meson-log.txt</pre>

python313Packages.mpv
<pre>	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig
=========================== short test summary info ============================
FAILED tests/test_mpv.py::RegressionTests::test_wait_for_property_concurrency - SystemError: (&#x27;Error running mpv command&#x27;, -12, (&lt;MpvHandle object at 0x7ff...
=================== 1 failed, 46 passed in 70.53s (0:01:10) ====================</pre>

python314Packages.mpv
<pre>	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig
=========================== short test summary info ============================
FAILED tests/test_mpv.py::RegressionTests::test_wait_for_property_concurrency - SystemError: (&#x27;Error running mpv command&#x27;, -12, (&lt;MpvHandle object at 0x7ff...
=================== 1 failed, 46 passed in 61.28s (0:01:01) ====================</pre>

qimgv
<pre>-- Looking for connect
-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
-- Found OpenCV: / (found version &quot;4.13.0&quot;) found components: core imgproc
-- Checking for module &#x27;mpv&#x27;
--   No package &#x27;mpv&#x27; found
CMake Error at /nix/store/r9941n32g4wyvggz2703dlplbdq8a6rd-cmake-4.1.2/share/cmake-4.1/Modules/FindPkgConfig.cmake:639 (message):
  The following required packages were not found:

   - mpv

Call Stack (most recent call first):
  /nix/store/r9941n32g4wyvggz2703dlplbdq8a6rd-cmake-4.1.2/share/cmake-4.1/Modules/FindPkgConfig.cmake:867 (_pkg_check_modules_internal)
  plugins/player_mpv/CMakeLists.txt:16 (pkg_check_modules)

-- Configuring incomplete, errors occurred!</pre>

qtgreet
<pre>C compiler for the host machine: gcc (gcc 15.2.0 &quot;gcc (GCC) 15.2.0&quot;)
C linker for the host machine: gcc ld.bfd 2.46
C++ compiler for the host machine: g++ (gcc 15.2.0 &quot;g++ (GCC) 15.2.0&quot;)
C++ linker for the host machine: g++ ld.bfd 2.46
Host machine cpu family: x86_64
Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/1m05k7xgfnw6jc21xxk5681ni3ar97wf-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency qt6 (modules: Core, DBus, Gui, OpenGLWidgets, Widgets) found: YES 6.11.0 (pkg-config)
Run-time dependency wayqt-qt6 found: YES 0.3.0
Run-time dependency df6application found: YES 0.3.0
Run-time dependency df6ipc found: YES 0.3.0
Run-time dependency df6utils found: YES 0.3.0
Run-time dependency df6login1 found: YES 0.3.0
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency mpv found: NO (tried pkgconfig)

meson.build:50:17: ERROR: Dependency &quot;mpv&quot; not found, tried pkgconfig

A full log can be found at /build/source/build/meson-logs/meson-log.txt</pre>

simple-live-app
<pre>           &lt;asynchronous suspension&gt;
           #6      CommandRunner.runCommand (package:args/command_runner.dart:212:13)
           &lt;asynchronous suspension&gt;
           #7      FlutterCommandRunner.runCommand.&lt;anonymous closure&gt; (package:flutter_tools/src/runner/flutter_command_runner.dart:490:9)
           &lt;asynchronous suspension&gt;
           #8      AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #9      FlutterCommandRunner.runCommand (package:flutter_tools/src/runner/flutter_command_runner.dart:431:5)
           &lt;asynchronous suspension&gt;
           #10     run.&lt;anonymous closure&gt;.&lt;anonymous closure&gt; (package:flutter_tools/runner.dart:98:11)
           &lt;asynchronous suspension&gt;
           #11     AppContext.run.&lt;anonymous closure&gt; (package:flutter_tools/src/base/context.dart:154:19)
           &lt;asynchronous suspension&gt;
           #12     main (package:flutter_tools/executable.dart:102:3)
           &lt;asynchronous suspension&gt;

[        ] Running 1 shutdown hook
[        ] Shutdown hooks complete
[   +2 ms] exiting with code 1</pre>

switchfin
<pre>-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY
-- Performing Test COMPILER_HAS_HIDDEN_INLINE_VISIBILITY - Success
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR
-- Performing Test COMPILER_HAS_DEPRECATED_ATTR - Success
-- Find SDL2: /nix/store/v1kvfspid0wnwg3k843ckzm8w1l6jhhy-sdl2-compat-2.32.68-dev/include/SDL2, SDL2::SDL2main;SDL2::SDL2
-- BOREALIS_SOURCE: /build/source/library/borealis/library/lib/platforms/sdl;/build/source/library/borealis/library/lib/platforms/desktop;/build/source/library/borealis/library/lib/core;/build/source/library/borealis/library/lib/core/touch;/build/source/library/borealis/library/lib/views;/build/source/library/borealis/library/lib/views/cells;/build/source/library/borealis/library/lib/views/widgets;/build/source/library/borealis/library/lib/extern/glad;/build/source/library/borealis/library/lib/extern/libretro-common/compat;/build/source/library/borealis/library/lib/extern/libretro-common/encodings;/build/source/library/borealis/library/lib/extern/libretro-common/features
-- borealis driver BOREALIS_USE_OPENGL
-- Found CURL: /nix/store/xm1x557414bq1lgrx18gvb7cbz1qrdy8-curl-8.20.0/lib/libcurl.so (found version &quot;8.20.0&quot;)
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
CMake Error at /nix/store/r9941n32g4wyvggz2703dlplbdq8a6rd-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:227 (message):
  Could NOT find MPV (missing: MPV_INCLUDE_DIR)
Call Stack (most recent call first):
  /nix/store/r9941n32g4wyvggz2703dlplbdq8a6rd-cmake-4.1.2/share/cmake-4.1/Modules/FindPackageHandleStandardArgs.cmake:591 (_FPHSA_FAILURE_MESSAGE)
  cmake/FindMPV.cmake:77 (find_package_handle_standard_args)
  CMakeLists.txt:149 (find_package)

-- Configuring incomplete, errors occurred!</pre>

tomato-c
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: SHELL=/nix/store/gik3rh1vz2jlgnifb9dh6vc6sxwwz9jj-bash-5.3p9/bin/bash PREFIX=/nix/store/1igy71m357pay5kac070yk3nr88d0h07-tomato-c-0-unstable-2024-04-19
gcc -std=c99 -Wall -Wextra -pedantic -Wunused-result -Wno-unused-variable -Os -D_ISOC99_SOURCE -DTOMATONOISE=\&quot;/nix/store/1igy71m357pay5kac070yk3nr88d0h07-tomato-c-0-unstable-2024-04-19/bin/tomatonoise\&quot; -DLOGPREFIX=\&quot;.local/share/tomato\&quot; -DLOGFILE=\&quot;.local/share/tomato/tomato.log\&quot; -DTMPFILE=\&quot;.local/share/tomato/tmp.log\&quot; -DTIMERFILE=\&quot;.local/share/tomato/time.log\&quot; -DNOTEPADFILE=\&quot;.local/share/tomato/notepad.log\&quot; -I/usr/local/include -L/usr/local/lib  tomatonoise.c  `pkg-config --libs ncursesw mpv` -o tomatonoise
Package mpv was not found in the pkg-config search path.
Perhaps you should add the directory containing `mpv.pc&#x27;
to the PKG_CONFIG_PATH environment variable
No package &#x27;mpv&#x27; found
tomatonoise.c:1:10: fatal error: mpv/client.h: No such file or directory
    1 | #include &lt;mpv/client.h&gt;
      |          ^~~~~~~~~~~~~~
compilation terminated.
make: *** [&lt;builtin&gt;: tomatonoise] Error 1</pre>

vidcutter
<pre>copying vidcutter/libs/graphicseffects.py -&gt; build/lib.linux-x86_64-cpython-313/vidcutter/libs
copying vidcutter/libs/iso639.py -&gt; build/lib.linux-x86_64-cpython-313/vidcutter/libs
copying vidcutter/libs/mpvwidget.py -&gt; build/lib.linux-x86_64-cpython-313/vidcutter/libs
copying vidcutter/libs/munch.py -&gt; build/lib.linux-x86_64-cpython-313/vidcutter/libs
copying vidcutter/libs/notifications.py -&gt; build/lib.linux-x86_64-cpython-313/vidcutter/libs
copying vidcutter/libs/singleapplication.py -&gt; build/lib.linux-x86_64-cpython-313/vidcutter/libs
copying vidcutter/libs/taskbarprogress.py -&gt; build/lib.linux-x86_64-cpython-313/vidcutter/libs
copying vidcutter/libs/videoservice.py -&gt; build/lib.linux-x86_64-cpython-313/vidcutter/libs
copying vidcutter/libs/widgets.py -&gt; build/lib.linux-x86_64-cpython-313/vidcutter/libs
running build_ext
building &#x27;vidcutter.libs.mpv&#x27; extension
creating build/temp.linux-x86_64-cpython-313/vidcutter/libs/pympv
gcc -fno-strict-overflow -Wsign-compare -DNDEBUG -g -O3 -Wall -fPIC -I/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/include/python3.13 -c vidcutter/libs/pympv/mpv.c -o build/temp.linux-x86_64-cpython-313/vidcutter/libs/pympv/mpv.o -g0
vidcutter/libs/pympv/mpv.c:1243:10: fatal error: mpv/client.h: No such file or directory
 1243 | #include &quot;mpv/client.h&quot;
      |          ^~~~~~~~~~~~~~
compilation terminated.
error: command &#x27;/nix/store/788mx070y81zjlg5ipcl0cra3afviw9k-gcc-wrapper-15.2.0/bin/gcc&#x27; failed with exit code 1

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
