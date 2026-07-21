From: "TurnrDev" <TurnrDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: openscad-unstable
Date: Tue, 21 Jul 2026 08:47:03 +0000
Message-ID: <543373.c5031943575@nixpkgs.nixlore.dev>
In-Reply-To: <543373@nixpkgs.nixlore.dev>
References: <543373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543373#issuecomment-5031943575
X-GitHub-Login: TurnrDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I too am having these issues
 - system: `"x86_64-linux"`
 - host os: `Linux 7.1.3, NixOS, 26.11 (Zokor), 26.11.20260715.753cc8a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.8`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/7hlsbdxjq2mgczhlipabzn52sarzx0yd-source`

```console
Running phase: qtPreHook
@nix { "action": "setPhase", "phase": "qtPreHook" }
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/6x3v2dnjx5db312ynny7gad7n89cl2qc-source
source root is source
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
patching script interpreter paths in scripts/
scripts/batch-2d.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/sh"
scripts/batch-examples-stl.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/sh"
scripts/batch-tests-stl.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/sh"
scripts/beautify.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash"
scripts/builder.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash"
scripts/check-dependencies.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash"
scripts/circleci-download-artifacts.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/jyqidd4sdxwhlmc8bvr8qdsw6igd4a4n-python3-3.14.6-env/bin/python3"
scripts/coverity.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash"
scripts/create-stl.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/sh"
scripts/generate-potfiles.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash"
scripts/generate-svg-icons.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash"
scripts/git-archive-all.py: interpreter directive changed from "#! /usr/bin/env python3" to "/nix/store/jyqidd4sdxwhlmc8bvr8qdsw6igd4a4n-python3-3.14.6-env/bin/python3"
scripts/git_merge_fix_false_deletions.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash"
scripts/github-ci.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash"
scripts/github-release.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash"
scripts/hard_beautify.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash"
scripts/installer-linux.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash"
scripts/macosx-build-dependencies.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash"
scripts/macosx-build-homebrew.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash"
scripts/macosx-sanity-check.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/jyqidd4sdxwhlmc8bvr8qdsw6igd4a4n-python3-3.14.6-env/bin/python3"
scripts/makereleasejson.py: interpreter directive changed from "#!/usr/bin/env python3" to "/nix/store/jyqidd4sdxwhlmc8bvr8qdsw6igd4a4n-python3-3.14.6-env/bin/python3"
scripts/makereleasenotes.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/sh"
scripts/mingw-x-build-dependencies.sh: interpreter directive changed from "#!/bin/sh -e" to "/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/sh -e"
scripts/openscad-linux: interpreter directive changed from "#!/bin/bash" to "/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash"
scripts/publish-macosx.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/sh"
scripts/release-common.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash"
scripts/sort_cmake_filelist.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash"
scripts/translation-make.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/sh"
scripts/translation-update.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash"
scripts/uni-build-dependencies.sh: interpreter directive changed from "#!/bin/sh -e" to "/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/sh -e"
scripts/uni-get-dependencies.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/sh"
scripts/update-snapshots.sh: interpreter directive changed from "#!/usr/bin/env -S bash -e" to "/nix/store/cp7wjv1pl4wapfk48svvizxd089v9h0a-coreutils-9.11/bin/env -S /nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash -e"
scripts/update-web.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash"
scripts/wasm-base-docker-run.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/bash"
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
cmake flags: -GNinja -DCMAKE_FIND_USE_SYSTEM_PACKAGE_REGISTRY=OFF -DCMAKE_FIND_USE_PACKAGE_REGISTRY=OFF -DCMAKE_EXPORT_NO_PACKAGE_REGISTRY=ON -DCMAKE_BUILD_TYPE=Release -DCMAKE_INSTALL_LOCALEDIR=/nix/store/qawiy8h76k186pfqa9vcy6i96mfw7k6k-openscad-unstable-2021.01-unstable-2026-02-25/share/locale -DCMAKE_INSTALL_LIBEXECDIR=/nix/store/qawiy8h76k186pfqa9vcy6i96mfw7k6k-openscad-unstable-2021.01-unstable-2026-02-25/libexec -DCMAKE_INSTALL_LIBDIR=/nix/store/qawiy8h76k186pfqa9vcy6i96mfw7k6k-openscad-unstable-2021.01-unstable-2026-02-25/lib -DCMAKE_INSTALL_DOCDIR=/nix/store/qawiy8h76k186pfqa9vcy6i96mfw7k6k-openscad-unstable-2021.01-unstable-2026-02-25/share/doc/OpenSCAD -DCMAKE_INSTALL_INFODIR=/nix/store/qawiy8h76k186pfqa9vcy6i96mfw7k6k-openscad-unstable-2021.01-unstable-2026-02-25/share/info -DCMAKE_INSTALL_MANDIR=/nix/store/qawiy8h76k186pfqa9vcy6i96mfw7k6k-openscad-unstable-2021.01-unstable-2026-02-25/share/man -DCMAKE_INSTALL_INCLUDEDIR=/nix/store/qawiy8h76k186pfqa9vcy6i96mfw7k6k-openscad-unstable-2021.01-unstable-2026-02-25/include -DCMAKE_INSTALL_SBINDIR=/nix/store/qawiy8h76k186pfqa9vcy6i96mfw7k6k-openscad-unstable-2021.01-unstable-2026-02-25/sbin -DCMAKE_INSTALL_BINDIR=/nix/store/qawiy8h76k186pfqa9vcy6i96mfw7k6k-openscad-unstable-2021.01-unstable-2026-02-25/bin -DCMAKE_INSTALL_NAME_DIR=/nix/store/qawiy8h76k186pfqa9vcy6i96mfw7k6k-openscad-unstable-2021.01-unstable-2026-02-25/lib -DCMAKE_STRIP=/nix/store/l56920apsf6c40hylrqladab7npy8pfv-llvm-binutils-wrapper-21.1.8/bin/strip -DCMAKE_RANLIB=/nix/store/l56920apsf6c40hylrqladab7npy8pfv-llvm-binutils-wrapper-21.1.8/bin/ranlib -DCMAKE_AR=/nix/store/l56920apsf6c40hylrqladab7npy8pfv-llvm-binutils-wrapper-21.1.8/bin/ar -DCMAKE_C_COMPILER=clang -DCMAKE_CXX_COMPILER=clang++ -DCMAKE_INSTALL_PREFIX=/nix/store/qawiy8h76k186pfqa9vcy6i96mfw7k6k-openscad-unstable-2021.01-unstable-2026-02-25 -DEXPERIMENTAL=ON -DSNAPSHOT=ON -DUSE_BUILTIN_OPENCSG=OFF -DUSE_BUILTIN_MANIFOLD=OFF -DUSE_BUILTIN_CLIPPER2=OFF -DOPENSCAD_VERSION=\'2026.02.25-unstable\' -DCMAKE_UNITY_BUILD=OFF -DCMAKE_EXE_LINKER_FLAGS=-fuse-ld=lld -DCMAKE_INTERPROCEDURAL_OPTIMIZATION=ON -DUSE_QT6=OFF -DVENV_DIR=/nix/store/jyqidd4sdxwhlmc8bvr8qdsw6igd4a4n-python3-3.14.6-env -DVENV_BIN_PATH=/nix/store/jyqidd4sdxwhlmc8bvr8qdsw6igd4a4n-python3-3.14.6-env/bin
-- OPENSCAD_SHORTVERSION: 2026.02.25
-- OPENSCAD_YEAR: 2026
-- OPENSCAD_MONTH: 2
-- OPENSCAD_DAY: 25
-- OPENSCAD_PATCH: unstable
-- OPENSCAD_BUILD: 
-- The C compiler identification is Clang 21.1.8
-- The CXX compiler identification is Clang 21.1.8
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/m59w5gavjx8db0ay3m1yzbw02l54109b-clang-wrapper-21.1.8/bin/clang - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/m59w5gavjx8db0ay3m1yzbw02l54109b-clang-wrapper-21.1.8/bin/clang++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- Found PkgConfig: /nix/store/sn8r7j6q1js540y5briylnb62203zxq5-pkg-config-wrapper-0.29.2/bin/pkg-config (found version "0.29.2")
-- Using already installed mimalloc package, version 3.3
-- Eigen: 3.4.1
-- Boost: 1.89.0
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Harfbuzz: 13.2.1
-- Fontconfig: 2.18.1
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
Package sysprof-capture-4 was not found in the pkg-config search path.
Perhaps you should add the directory containing `sysprof-capture-4.pc'
to the PKG_CONFIG_PATH environment variable
Package 'sysprof-capture-4', required by 'glib-2.0', not found
-- Glib: 2.88.1
-- OpenCSG: 1.8.2
-- USE_GLAD/USE_GLEW not specified: Defaulting to GLAD
-- OpenGL: /nix/store/adas3ix7v8zry5i1nqagc2j76y0ka7rx-libglvnd-1.7.0/lib/libOpenGL.so;/nix/store/adas3ix7v8zry5i1nqagc2j76y0ka7rx-libglvnd-1.7.0/lib/libGLX.so;/nix/store/441b6bi8vw66km9rg07inj2nfmlnxpq1-glu-9.0.3/lib/libGLU.so
-- Targeting Ninja
-- Using /nix/store/m59w5gavjx8db0ay3m1yzbw02l54109b-clang-wrapper-21.1.8/bin/clang++ compiler.
-- Boost include dirs: /nix/store/pb7333fnknqxbwr229aqdd2abfvi97yv-boost-1.89.0-dev/include
-- Boost libraries:    
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Success
-- Found Threads: TRUE
-- CGAL: 6.2.0
-- CGAL: Using target CGAL::CGAL CGAL::CGAL_Core
-- libzip: 1.11.4
-- LibXml2: 2.15.3
-- HidAPI: 0.15.0
-- SpNav: found
-- Cairo: 1.18.4
-- Flex: 2.6.4
-- Bison: 3.8.2
-- Found Lib3MF: /nix/store/00gv8p1mf8pnxb1clrr9pqh92v794zrk-lib3mf-2.5.0/lib/lib3mf.so (found version "2.5.0")
-- lib3mf: 2.5.0
-- Qt5: 5.15.19
-- QScintilla: 2.14.1
-- DBus input driver enabled
-- Qt5Gamepad input driver disabled (not found)
-- Freetype: 2.14.3
-- Found X11: /nix/store/gpihgz8lb7gv9a4gfpazl4d8xbj1jwjz-xorgproto-2025.1/include
-- Looking for XOpenDisplay in /nix/store/arpk7prynk6iqwbh0204k878nv1ypyg2-libx11-1.8.13/lib/libX11.so;/nix/store/3lhr3884dxnfks82vzbpsg60yfq64d5p-libxext-1.3.7/lib/libXext.so
-- Looking for XOpenDisplay in /nix/store/arpk7prynk6iqwbh0204k878nv1ypyg2-libx11-1.8.13/lib/libX11.so;/nix/store/3lhr3884dxnfks82vzbpsg60yfq64d5p-libxext-1.3.7/lib/libXext.so - found
-- Looking for gethostbyname
-- Looking for gethostbyname - found
-- Looking for connect
-- Looking for connect - found
-- Looking for remove
-- Looking for remove - found
-- Looking for shmat
-- Looking for shmat - found
-- Looking for IceConnectionNumber in ICE
-- Looking for IceConnectionNumber in ICE - found
-- Offscreen OpenGL Context - using Unix EGL GLX
-- Clipper2: 2.0.1
-- TBB: 2022.3.0
-- manifold: 3.5.2
-- Configuring OpenSCAD Unit Tests
-- Configuring tests in a subdirectory
-- Found Python at /nix/store/jyqidd4sdxwhlmc8bvr8qdsw6igd4a4n-python3-3.14.6-env/bin/python3.14
-- Preparing image_compare.py for test suite image comparison: /nix/store/jyqidd4sdxwhlmc8bvr8qdsw6igd4a4n-python3-3.14.6-env
-- venv found, testing libraries
/build/source/tests/image_compare.py library check successful
-- venv libraries complete
-- venv already setup for /nix/store/jyqidd4sdxwhlmc8bvr8qdsw6igd4a4n-python3-3.14.6-env/bin/python
-- creating CTestCustom.cmake
--  
-- ====================================
-- OpenSCAD Build Configuration Summary
-- ====================================
--  
-- OpenSCAD version: 2026.02.25-unstable
--  
-- Environment: Linux
-- Python: disabled
--  
-- CMAKE_VERSION:         4.1.2
-- CMAKE_TOOLCHAIN_FILE:  
-- CMAKE_GENERATOR:       Ninja
-- CPACK_CMAKE_GENERATOR: Ninja
-- CMAKE_BUILD_TYPE:      Release
-- CMAKE_PREFIX_PATH:     
-- CMAKE_CXX_COMPILER_ID: Clang
-- CMAKE_CXX_COMPILER_VERSION: 21.1.8
--  
-- SUFFIX:                
--  
-- Experimental Features: ON
-- Snapshot build:        ON
-- CGAL enabled:          ON
-- Manifold enabled:      ON
-- Headless build:        OFF
-- NULLGL build:          OFF
-- OpenGL wrangler:       GLAD
-- Profiling/coverage:    OFF
-- Use mimalloc:          ON
-- Use built-in OpenCSG:  OFF
-- CSG node id-prefix:    OFF
-- Offline documentation: OFF
--  
-- GL Offscreen Context:  Unix EGL GLX
--  
-- Input Drivers
-- - HID API Driver (enabled)
-- - Space Navigator Library Driver (enabled)
-- - Joystick Driver (enabled)
-- - DBus Remote Driver (enabled)
--  
-- DEFINES = ENABLE_EXPERIMENTAL;_REENTRANT;UNICODE;_UNICODE;_USE_MATH_DEFINES;USE_MIMALLOC;MI_LINK_SHARED;BOOST_DLL_USE_STD_FS;ENABLE_OPENCSG;ENABLE_CGAL;CGAL_DEBUG;CGAL_USE_GMPXX;ENABLE_LIBZIP;ENABLE_HIDAPI;ENABLE_SPNAV;ENABLE_CAIRO;ENABLE_LIB3MF;USE_GLAD;USE_QOPENGLWIDGET;ENABLE_DBUS;STACKSIZE=8388608;OPENSCAD_OS="Unix";ENABLE_EGL;ENABLE_GLX;USE_MANIFOLD_TRIANGULATOR;ENABLE_JOYSTICK;ENABLE_MANIFOLD;OPENSCAD_SNAPSHOT
-- LINK OPTIONS = -v
--  
-- Configuring done (18.4s)
-- Generating done (0.1s)
[33mCMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY

[0m
-- Build files have been written to: /build/source/build
cmake: enabled parallel building
cmake: enabled parallel installing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
build flags: -j22
[1/283] [FLEX][comment_lexer] Building scanner with flex 2.6.4
[2/283] [FLEX][openscad_lexer] Building scanner with flex 2.6.4
[3/283] [BISON][comment_parser] Building parser with bison 3.8.2
[4/283] Generating svg viewbox tests
[5/283] [BISON][openscad_parser] Building parser with bison 3.8.2
[6/283] Generating issue2342.scad
[7/283] Building CXX object CMakeFiles/svg.dir/src/libsvg/transformation.cc.o
[8/283] Building CXX object CMakeFiles/svg.dir/src/libsvg/group.cc.o
[9/283] Building CXX object CMakeFiles/svg.dir/src/libsvg/circle.cc.o
[10/283] Building CXX object CMakeFiles/svg.dir/src/libsvg/text.cc.o
[11/283] Building CXX object CMakeFiles/svg.dir/src/libsvg/tspan.cc.o
[12/283] Building CXX object CMakeFiles/svg.dir/src/libsvg/polygon.cc.o
[13/283] Building CXX object CMakeFiles/svg.dir/src/libsvg/data.cc.o
[14/283] Building CXX object CMakeFiles/svg.dir/src/libsvg/svgpage.cc.o
[15/283] Building CXX object CMakeFiles/svg.dir/src/libsvg/line.cc.o
[16/283] Building CXX object CMakeFiles/svg.dir/src/libsvg/ellipse.cc.o
[17/283] Building CXX object CMakeFiles/svg.dir/src/libsvg/use.cc.o
[18/283] Building CXX object CMakeFiles/svg.dir/src/libsvg/rect.cc.o
[19/283] Building CXX object CMakeFiles/svg.dir/src/libsvg/libsvg.cc.o
[20/283] Building CXX object CMakeFiles/svg.dir/src/libsvg/path.cc.o
[21/283] Building CXX object CMakeFiles/svg.dir/src/libsvg/polyline.cc.o
[22/283] Automatic MOC and UIC for target OpenSCADLibInternal
[23/283] Generating openscad_interface.cpp, openscad_interface.h
[24/283] Generating openscad_adaptor.cpp, openscad_adaptor.h
[25/283] Generating openscad_interface.moc
[26/283] Generating openscad_adaptor.moc
[27/283] Automatic RCC for resources/common.qrc
[28/283] Automatic RCC for resources/icons-chokusen.qrc
[29/283] Automatic RCC for resources/icons-chokusen-dark.qrc
[30/283] Building CXX object CMakeFiles/svg.dir/src/libsvg/shape.cc.o
[31/283] Building CXX object CMakeFiles/svg.dir/src/libsvg/util.cc.o
[32/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/manifold/Polygon2d-manifold.cc.o
[33/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/OpenSCADLibInternal_autogen/mocs_compilation.cpp.o
[34/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/version.cc.o
[35/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/Feature.cc.o
[36/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/manifold/manifold-applyops.cc.o
[37/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/openscad.cc.o
[38/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/cgal/cgalutils-closed.cc.o
[39/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/FontCache.cc.o
[40/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/cgal/cgalutils-convex.cc.o
[41/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/cgal/CGALCache.cc.o
[42/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/cgal/cgalutils-applyops.cc.o
[43/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/AST.cc.o
[44/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/manifold/ManifoldGeometry.cc.o
[45/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/cgal/cgalutils-kernel.cc.o
[46/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/io/export_nef.cc.o
[47/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/Assignment.cc.o
[48/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/Arguments.cc.o
[49/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/cgal/cgalutils-orient.cc.o
[50/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/Builtins.cc.o
[51/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/BuiltinContext.cc.o
[52/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/cgal/cgalutils-mesh.cc.o
[53/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/Children.cc.o
[54/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/CgalAdvNode.cc.o
[55/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/CSGNode.cc.o
[56/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/cgal/cgalutils-tess.cc.o
[57/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/CSGTreeEvaluator.cc.o
[58/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/Context.cc.o
[59/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/ContextFrame.cc.o
[60/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/ContextMemoryManager.cc.o
[61/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/ColorNode.cc.o
[62/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/EvaluationSession.cc.o
[63/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/FunctionType.cc.o
[64/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/DrawingCallback.cc.o
[65/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/CsgOpNode.cc.o
[66/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/io/import_nef.cc.o
[67/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/GroupModule.cc.o
[68/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/cgal/cgalutils-triangulate.cc.o
[69/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/NodeVisitor.cc.o
[70/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/LocalScope.cc.o
[71/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/FreetypeRenderer.cc.o
[72/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/ModuleInstantiation.cc.o
[73/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/CurveDiscretizer.cc.o
[74/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/manifold/manifoldutils.cc.o
[75/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/ColorUtil.cc.o
[76/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/LinearExtrudeNode.cc.o
[77/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/LibraryInfo.cc.o
[78/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/node_clone.cc.o
[79/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/Expression.cc.o
[80/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/ProjectionNode.cc.o
[81/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/RenderNode.cc.o
[82/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/cgal/cgalutils-applyops-minkowski.cc.o
[83/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/OffsetNode.cc.o
[84/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/Parameters.cc.o
[85/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/RotateExtrudeNode.cc.o
[86/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/RenderVariables.cc.o
[87/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/Selection.cc.o
[88/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/NodeDumper.cc.o
[89/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/StatCache.cc.o
[90/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/ScopeContext.cc.o
[91/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/UndefType.cc.o
[92/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/SourceFileCache.cc.o
[93/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/SourceFile.cc.o
[94/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/cgal/cgalutils.cc.o
[95/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/TextNode.cc.o
[96/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/cgal/CGALNefGeometry.cc.o
[97/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/customizer/Annotation.cc.o
[98/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/UserModule.cc.o
[99/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/manifold/manifold-applyops-minkowski.cc.o
[100/283] Building C object CMakeFiles/OpenSCADLibInternal.dir/src/ext/libtess2/Source/bucketalloc.c.o
[101/283] Building C object CMakeFiles/OpenSCADLibInternal.dir/src/ext/libtess2/Source/dict.c.o
[102/283] Building C object CMakeFiles/OpenSCADLibInternal.dir/src/ext/libtess2/Source/geom.c.o
[103/283] Building C object CMakeFiles/OpenSCADLibInternal.dir/src/ext/libtess2/Source/mesh.c.o
[104/283] Building C object CMakeFiles/OpenSCADLibInternal.dir/src/ext/libtess2/Source/priorityq.c.o
[105/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/function.cc.o
[106/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/cgal/cgalutils-project.cc.o
[107/283] Building C object CMakeFiles/OpenSCADLibInternal.dir/src/ext/libtess2/Source/sweep.c.o
[108/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/progress.cc.o
[109/283] Building C object CMakeFiles/OpenSCADLibInternal.dir/src/ext/libtess2/Source/tess.c.o
[110/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/TransformNode.cc.o
[111/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/control.cc.o
[112/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/SurfaceNode.cc.o
[113/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/parsersettings.cc.o
[114/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/node.cc.o
[115/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/Tree.cc.o
[116/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/module.cc.o
[117/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/RenderStatistic.cc.o
[118/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/customizer/ParameterSet.cc.o
[119/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/ext/lodepng/lodepng.cpp.o
[120/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/customizer/CommentParser.cc.o
[121/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/builtin_functions.cc.o
[122/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/customizer/ParameterObject.cc.o
[123/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/linalg.cc.o
[124/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/glview/OffscreenContextFactory.cc.o
[125/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/ClipperUtils.cc.o
[126/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/PolySet.cc.o
[127/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/primitives.cc.o
[128/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/Geometry.cc.o
[129/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/glview/Camera.cc.o
[130/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/Settings.cc.o
[131/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/rotate_extrude.cc.o
[132/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/ImportNode.cc.o
[133/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/linear_extrude.cc.o
[134/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/glview/ColorMap.cc.o
[135/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/Value.cc.o
[136/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/glview/RenderSettings.cc.o
[137/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/glview/preview/CSGTreeNormalizer.cc.o
[138/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/io/dxfdim.cc.o
[139/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/io/DxfData.cc.o
[140/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/handle_dep.cc.o
[141/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/io/export_obj.cc.o
[142/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/io/export_dxf.cc.o
[143/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/io/export_off.cc.o
[144/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/io/export_pov.cc.o
[145/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/io/export.cc.o
[146/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/io/fileutils.cc.o
[147/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/cgal/cgalutils-polyhedron.cc.o
[148/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/io/export_svg.cc.o
[149/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/io/export_wrl.cc.o
[150/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/platform/PlatformUtils.cc.o
[151/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/utils/calc.cc.o
[152/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/utils/hash.cc.o
[153/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/io/export_param.cc.o
[154/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/io/export_pdf.cc.o
[155/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/utils/degree_trig.cc.o
[156/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/io/imageutils-lodepng.cc.o
[157/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/GeometryCache.cc.o
[158/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/utils/printutils.cc.o
[159/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/io/import_svg.cc.o
[160/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/utils/vector_math.cc.o
[161/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/io/import_json.cc.o
[162/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/glview/offscreen-old/OffscreenContextGLX.cc.o
[163/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/Polygon2d.cc.o
[164/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/io/import_obj.cc.o
[165/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/io/import_stl.cc.o
[166/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/GeometryUtils.cc.o
[167/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/platform/PlatformUtils-posix.cc.o
[168/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/glview/offscreen-old/OffscreenContextEGL.cc.o
[169/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/glview/OffscreenContextGLX.cc.o
[170/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/io/import_off.cc.o
[171/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/objects/comment_parser.cxx.o
[172/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/glview/OffscreenContextEGL.cc.o
[173/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/GeometryEvaluator.cc.o
[174/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/objects/lexer.cxx.o
[175/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/glview/OpenGLContext.cc.o
[176/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/PolySetUtils.cc.o
[177/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/objects/comment_lexer.cxx.o
[178/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/glview/hershey.cc.o
[179/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/glview/VertexState.cc.o
[180/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/boolean_utils.cc.o
[181/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/core/RoofNode.cc.o
[182/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/objects/parser.cxx.o
[183/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/glview/fbo.cc.o
[184/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/glview/Renderer.cc.o
[185/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/glview/ShaderUtils.cc.o
[186/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/io/imageutils.cc.o
[187/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/roof_vd.cc.o
[188/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/glview/system-gl.cc.o
[189/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/AutoUpdater.cc.o
[190/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/glview/GLView.cc.o
[191/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/io/export_amf.cc.o
[192/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/glview/VBOBuilder.cc.o
[193/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/PolySetBuilder.cc.o
[194/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/io/import_amf.cc.o
[195/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/glview/OffscreenView.cc.o
[196/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/Dock.cc.o
[197/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/io/export_stl.cc.o
[198/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/glview/preview/ThrownTogetherRenderer.cc.o
[199/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/glview/preview/OpenCSGRenderer.cc.o
[200/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/glview/VBORenderer.cc.o
[201/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/ErrorLog.cc.o
[202/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/ImportUtils.cc.o
[203/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/CGALWorker.cc.o
[204/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/utils/svg.cc.o
[205/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/Export3mfDialog.cc.o
[206/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/Editor.cc.o
[207/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/ExportSvgDialog.cc.o
[208/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/LaunchingScreen.cc.o
[209/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/OctoPrintApiKeyDialog.cc.o
[210/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/io/export_3mf_v2.cc.o
[211/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/ExportPdfDialog.cc.o
[212/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/LibraryInfoDialog.cc.o
[213/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/Console.cc.o
[214/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/InitConfigurator.cc.o
[215/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/FontListTableView.cc.o
[216/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/ViewportControl.cc.o
[217/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/FontList.cc.o
[218/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/io/import_3mf_v2.cc.o
[219/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/Measurement.cc.o
[220/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/MouseSelector.cc.o
[221/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/ColorList.cc.o
[222/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/openscad_gui.cc.o
[223/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/ColorLabel.cc.o
[224/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/EditorColorMap.cc.o
[225/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/ColorLayout.cc.o
[226/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/OpenCSGWarningDialog.cc.o
[227/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/ProgressWidget.cc.o
[228/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/QGLView2.cc.o
[229/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/Animate.cc.o
[230/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/OctoPrint.cc.o
[231/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/QSettingsCached.cc.o
[232/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/QWordSearchField.cc.o
[233/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/glview/PolySetRenderer.cc.o
[234/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/glview/cgal/CGALRenderer.cc.o
[235/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/geometry/roof_ss.cc.o
[236/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/SettingsWriter.cc.o
[237/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/IgnoreWheelWhenNotFocused.cc.o
[238/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/input/InputDriver.cc.o
[239/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/UIUtils.cc.o
[240/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/OpenSCADApp.cc.o
[241/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/input/ButtonConfigWidget.cc.o
[242/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/ScadApi.cc.o
[243/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/RubberBandManager.cc.o
[244/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/PrintInitDialog.cc.o
[245/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/parameter/GroupWidget.cc.o
[246/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/io/export_png.cc.o
[247/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/ExternalToolInterface.cc.o
[248/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/input/AxisConfigWidget.cc.o
[249/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/ScadLexer.cc.o
[250/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/input/InputEventMapper.cc.o
[251/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/input/MouseConfigWidget.cc.o
[252/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/parameter/ParameterCheckBox.cc.o
[253/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/ScintillaEditor.cc.o
[254/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/parameter/ParameterSpinBox.cc.o
[255/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/input/JoystickInputDriver.cc.o
[256/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/PrintService.cc.o
[257/283] Linking CXX static library libsvg.a
[258/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/QGLView.cc.o
[259/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/parameter/ParameterComboBox.cc.o
[260/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/OpenSCADLibInternal_autogen/3YJK5W5UP7/qrc_icons-chokusen.cpp.o
[261/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/OpenSCADLibInternal_autogen/3YJK5W5UP7/qrc_icons-chokusen-dark.cpp.o
[262/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/WindowManager.cc.o
[263/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/Preferences.cc.o
[264/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/OpenSCADLibInternal_autogen/3YJK5W5UP7/qrc_common.cpp.o
[265/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/parameter/ParameterSlider.cc.o
[266/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/parameter/ParameterVirtualWidget.cc.o
[267/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/TabManager.cc.o
[268/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/openscad_adaptor.cpp.o
[269/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/parameter/ParameterVector.cc.o
[270/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/input/HidApiInputDriver.cc.o
[271/283] Building CXX object CMakeFiles/OpenSCADExe.dir/src/main_wrapper.cc.o
[272/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/input/SpaceNavInputDriver.cc.o
[273/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/input/DBusInputDriver.cc.o
[274/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/parameter/ParameterWidget.cc.o
[275/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/openscad_interface.cpp.o
[276/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/parameter/ParameterText.cc.o
[277/283] Building CXX object CMakeFiles/OpenSCADUnitTests.dir/src/utils/vector_math_test.cc.o
[278/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/input/InputDriverManager.cc.o
[279/283] Building CXX object CMakeFiles/OpenSCADUnitTests.dir/src/gui/Measurement_test.cc.o
[280/283] Building CXX object CMakeFiles/OpenSCADLibInternal.dir/src/gui/MainWindow.cc.o
[281/283] Linking CXX static library libopenscadinternal.a
[282/283] Linking CXX executable OpenSCADUnitTests
FAILED: [code=1] OpenSCADUnitTests OpenSCADUnitTests-b12d07c_tests.cmake /build/source/build/OpenSCADUnitTests-b12d07c_tests.cmake 
: && /nix/store/m59w5gavjx8db0ay3m1yzbw02l54109b-clang-wrapper-21.1.8/bin/clang++ -O3 -DNDEBUG -flto=thin -fuse-ld=lld -v -Xlinker --dependency-file=CMakeFiles/OpenSCADUnitTests.dir/link.d CMakeFiles/OpenSCADUnitTests.dir/src/utils/vector_math_test.cc.o CMakeFiles/OpenSCADUnitTests.dir/src/gui/Measurement_test.cc.o -o OpenSCADUnitTests  /nix/store/pjpi8kgl9advvnln4zv7b5fsd1273l28-catch2-3.15.0/lib/libCatch2Main.a  libopenscadinternal.a  libsvg.a  /nix/store/pjpi8kgl9advvnln4zv7b5fsd1273l28-catch2-3.15.0/lib/libCatch2.a  /nix/store/cnwiwy9551ml65v5l1bacc2kqixa4zlk-mimalloc-3.3.2/lib/libmimalloc.so.3.3  /nix/store/p1yr3wxw0qn3yly7fyaqj7n2yf3kdbyr-boost-1.89.0/lib/libboost_regex.so.1.89.0  /nix/store/p1yr3wxw0qn3yly7fyaqj7n2yf3kdbyr-boost-1.89.0/lib/libboost_program_options.so.1.89.0  /nix/store/sqnii8dl55xsjyyp11z8yj8kn4m98arv-harfbuzz-13.2.1/lib/libharfbuzz.so  /nix/store/g71zvvjz6h8rf7cz8z8v7j8ijw25s6km-fontconfig-2.18.1-lib/lib/libfontconfig.so  /nix/store/vx2aqxs99ii6pkzndddnbrsqbc4jwpb6-glib-2.88.1/lib/libglib-2.0.so  /nix/store/zmda0frhv13206zhxkdsq195bigimzjh-double-conversion-3.4.0/lib/libdouble-conversion.so  /nix/store/bg6h451nbbsz2mzp54wzbyjrl06v54yj-opencsg-1.8.2/lib/libopencsg.so  /nix/store/adas3ix7v8zry5i1nqagc2j76y0ka7rx-libglvnd-1.7.0/lib/libOpenGL.so  /nix/store/adas3ix7v8zry5i1nqagc2j76y0ka7rx-libglvnd-1.7.0/lib/libGLX.so  /nix/store/441b6bi8vw66km9rg07inj2nfmlnxpq1-glu-9.0.3/lib/libGLU.so  /nix/store/sy8ark85hgjhhcr1ycgarf5w7ajw8jcc-gmp-with-cxx-6.3.0/lib/libgmpxx.so  /nix/store/bdvnvbidl34l6pvng6587m6axbzwz9hi-mpfr-4.2.2/lib/libmpfr.so  /nix/store/sy8ark85hgjhhcr1ycgarf5w7ajw8jcc-gmp-with-cxx-6.3.0/lib/libgmp.so  /nix/store/00gv8p1mf8pnxb1clrr9pqh92v794zrk-lib3mf-2.5.0/lib/lib3mf.so  -ldl  /nix/store/5law2qmj6jwjnlk0asjrdaw1lmhv8y7h-libzip-1.11.4/lib/libzip.so  /nix/store/xiw2v37lj1v1p7r0q4k1272glm21wfz4-hidapi-0.15.0/lib/libhidapi-libusb.so  /nix/store/ffxmjx36q580y2607xvgsvhyld6h7r3r-libspnav-1.2/lib/libspnav.so  -lcairo  /nix/store/09gac8c1amws12ysg2d8lbhd6ya0rwwa-freetype-2.14.3/lib/libfreetype.so  -ldl  /nix/store/5law2qmj6jwjnlk0asjrdaw1lmhv8y7h-libzip-1.11.4/lib/libzip.so  /nix/store/xiw2v37lj1v1p7r0q4k1272glm21wfz4-hidapi-0.15.0/lib/libhidapi-libusb.so  /nix/store/ffxmjx36q580y2607xvgsvhyld6h7r3r-libspnav-1.2/lib/libspnav.so  -lcairo  /nix/store/09gac8c1amws12ysg2d8lbhd6ya0rwwa-freetype-2.14.3/lib/libfreetype.so  /nix/store/adas3ix7v8zry5i1nqagc2j76y0ka7rx-libglvnd-1.7.0/lib/libEGL.so  /nix/store/adas3ix7v8zry5i1nqagc2j76y0ka7rx-libglvnd-1.7.0/lib/libOpenGL.so  /nix/store/arpk7prynk6iqwbh0204k878nv1ypyg2-libx11-1.8.13/lib/libX11.so  /nix/store/irbx6rh36hj4pwsfxfrb2vyxfr9h67wp-manifold-3.5.2/lib/libmanifold.so.3.5.2  /nix/store/p09pr5fl4k0sanz576pj6w3pzzqs326x-onetbb-2022.3.0/lib/libtbb.so.12.17  /nix/store/cfpbzj19r1x92yhv3n9lghmvia95m3bi-qtmultimedia-5.15.19/lib/libQt5Multimedia.so.5.15.19  /nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib/libQt5OpenGL.so.5.15.19  /nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib/libQt5Concurrent.so.5.15.19  /nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib/libQt5Network.so.5.15.19  /nix/store/5gb8kkjbl408ifhlk99kmnx13ra41120-qtsvg-5.15.19/lib/libQt5Svg.so.5.15.19  /nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib/libQt5Widgets.so.5.15.19  /nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib/libQt5Gui.so.5.15.19  /nix/store/3wcknbh4zd7jnlyywgbvp3cy91k8ckx1-qscintilla-qt5-2.14.1/lib/libqscintilla2.so  /nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib/libQt5DBus.so.5.15.19  /nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib/libQt5Core.so.5.15.19  /nix/store/xdj75qn68sq2sba1w3dbmhi7xkzqhaw7-libxml2-2.15.3/lib/libxml2.so  /nix/store/f0s7d3l50sggslnnwqv1xkjd2df0q7cl-clipper2-2.0.1/lib/libClipper2.so.2.0.1  -lm && cd /build/source/build && /nix/store/rfad6gqp02yfhjkh7m080jzcrq104jq8-cmake-4.1.2/bin/cmake -D TEST_TARGET=OpenSCADUnitTests -D TEST_EXECUTABLE=/build/source/build/OpenSCADUnitTests -D TEST_EXECUTOR= -D TEST_WORKING_DIR=/build/source/build -D TEST_SPEC= -D TEST_EXTRA_ARGS= -D "TEST_PROPERTIES=SKIP_RETURN_CODE;4" -D TEST_PREFIX= -D TEST_SUFFIX= -D TEST_LIST=OpenSCADUnitTests_TESTS -D TEST_REPORTER= -D TEST_OUTPUT_DIR= -D TEST_OUTPUT_PREFIX= -D TEST_OUTPUT_SUFFIX= -D TEST_DL_PATHS= -D TEST_DL_FRAMEWORK_PATHS= -D CTEST_FILE=/build/source/build/OpenSCADUnitTests-b12d07c_tests.cmake -D ADD_TAGS_AS_LABELS=TRUE -P /nix/store/pjpi8kgl9advvnln4zv7b5fsd1273l28-catch2-3.15.0/lib/cmake/Catch2/CatchAddTests.cmake
clang version 21.1.8
Target: x86_64-unknown-linux-gnu
Thread model: posix
InstalledDir: /nix/store/kfhjmd11ml2i4kpn57577k89ag4makaw-clang-21.1.8/bin
Found candidate GCC installation: /nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0
Selected GCC installation: /nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0
Candidate multilib: .;@m64
Selected multilib: .;@m64
 "/nix/store/l56920apsf6c40hylrqladab7npy8pfv-llvm-binutils-wrapper-21.1.8/bin/ld.lld" --hash-style=gnu --eh-frame-hdr -m elf_x86_64 -pie -o OpenSCADUnitTests /nix/store/ias8xacs1h3jy7xgwi2awvim61k2ji6c-glibc-2.42-67/lib/Scrt1.o /nix/store/ias8xacs1h3jy7xgwi2awvim61k2ji6c-glibc-2.42-67/lib/crti.o /nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/crtbeginS.o -L/nix/store/jyqidd4sdxwhlmc8bvr8qdsw6igd4a4n-python3-3.14.6-env/lib -L/nix/store/jyqidd4sdxwhlmc8bvr8qdsw6igd4a4n-python3-3.14.6-env/lib -L/nix/store/cnlr9nvdkjmrzz6pwv73lf8p8p72mwdl-bison-3.8.2/lib -L/nix/store/cnlr9nvdkjmrzz6pwv73lf8p8p72mwdl-bison-3.8.2/lib -L/nix/store/y3baf247w0620hii9sbadc7cqkzf2mcp-flex-2.6.4/lib -L/nix/store/y3baf247w0620hii9sbadc7cqkzf2mcp-flex-2.6.4/lib -L/nix/store/xdj75qn68sq2sba1w3dbmhi7xkzqhaw7-libxml2-2.15.3/lib -L/nix/store/xdj75qn68sq2sba1w3dbmhi7xkzqhaw7-libxml2-2.15.3/lib -L/nix/store/83888ahq5wnfc2bd6rs2hnckbhgjwwwy-libxslt-1.1.45/lib -L/nix/store/83888ahq5wnfc2bd6rs2hnckbhgjwwwy-libxslt-1.1.45/lib -L/nix/store/1p2gjq4x396yj65rig8fyzhrdza0psd6-openssl-3.6.3/lib -L/nix/store/1p2gjq4x396yj65rig8fyzhrdza0psd6-openssl-3.6.3/lib -L/nix/store/ys77wd39wlgzrwqz9gfw1c45bc1mmklh-sqlite-3.53.1/lib -L/nix/store/ys77wd39wlgzrwqz9gfw1c45bc1mmklh-sqlite-3.53.1/lib -L/nix/store/b2swxfi8srrbsafvh9iyyhd26mz9giwf-zlib-1.3.2/lib -L/nix/store/b2swxfi8srrbsafvh9iyyhd26mz9giwf-zlib-1.3.2/lib -L/nix/store/d6fbn1dgh5kq7sl8ydqp2kghj0gx63hb-bzip2-1.0.8/lib -L/nix/store/d6fbn1dgh5kq7sl8ydqp2kghj0gx63hb-bzip2-1.0.8/lib -L/nix/store/ysap8hrzgxnrk1dbhp7sijk244hvlq3h-brotli-1.2.0-lib/lib -L/nix/store/ysap8hrzgxnrk1dbhp7sijk244hvlq3h-brotli-1.2.0-lib/lib -L/nix/store/p2qkymfwxislcs4dfsw1hl8pia59q8pz-libpng-apng-1.6.58/lib -L/nix/store/p2qkymfwxislcs4dfsw1hl8pia59q8pz-libpng-apng-1.6.58/lib -L/nix/store/09gac8c1amws12ysg2d8lbhd6ya0rwwa-freetype-2.14.3/lib -L/nix/store/09gac8c1amws12ysg2d8lbhd6ya0rwwa-freetype-2.14.3/lib -L/nix/store/v1ichmdzxbjfxq484gq5im2b8j9p3i9k-graphite2-1.3.15/lib -L/nix/store/v1ichmdzxbjfxq484gq5im2b8j9p3i9k-graphite2-1.3.15/lib -L/nix/store/sqnii8dl55xsjyyp11z8yj8kn4m98arv-harfbuzz-13.2.1/lib -L/nix/store/sqnii8dl55xsjyyp11z8yj8kn4m98arv-harfbuzz-13.2.1/lib -L/nix/store/x3fjniif504vhp099s91jl733kidr32f-icu4c-76.1/lib -L/nix/store/x3fjniif504vhp099s91jl733kidr32f-icu4c-76.1/lib -L/nix/store/2my7dfwg31bziws1ck2sqrwbj05nbdn1-libjpeg-turbo-3.1.4.1/lib -L/nix/store/2my7dfwg31bziws1ck2sqrwbj05nbdn1-libjpeg-turbo-3.1.4.1/lib -L/nix/store/n2r7cb0l9w9wx02k2hpwgzzp5vmb216a-pcre2-10.46/lib -L/nix/store/n2r7cb0l9w9wx02k2hpwgzzp5vmb216a-pcre2-10.46/lib -L/nix/store/93vg59k99hwa17z57vphd5ik6fiwmsh8-dbus-1.16.2-lib/lib -L/nix/store/93vg59k99hwa17z57vphd5ik6fiwmsh8-dbus-1.16.2-lib/lib -L/nix/store/rkfkkdgwz8y31hk76i4b9s59h5raya9n-libffi-3.5.2/lib -L/nix/store/rkfkkdgwz8y31hk76i4b9s59h5raya9n-libffi-3.5.2/lib -L/nix/store/dymb441kkml42b8405pg0xixl99298gl-gettext-1.0/lib -L/nix/store/dymb441kkml42b8405pg0xixl99298gl-gettext-1.0/lib -L/nix/store/vx2aqxs99ii6pkzndddnbrsqbc4jwpb6-glib-2.88.1/lib -L/nix/store/vx2aqxs99ii6pkzndddnbrsqbc4jwpb6-glib-2.88.1/lib -L/nix/store/s5n27jdfikq95618hl8x1mz9rnb9hsl8-systemd-minimal-libs-261/lib -L/nix/store/s5n27jdfikq95618hl8x1mz9rnb9hsl8-systemd-minimal-libs-261/lib -L/nix/store/j85hqiiwgldwzhzydp5cx36wh3dxqnjg-expat-2.8.2/lib -L/nix/store/j85hqiiwgldwzhzydp5cx36wh3dxqnjg-expat-2.8.2/lib -L/nix/store/g71zvvjz6h8rf7cz8z8v7j8ijw25s6km-fontconfig-2.18.1-lib/lib -L/nix/store/g71zvvjz6h8rf7cz8z8v7j8ijw25s6km-fontconfig-2.18.1-lib/lib -L/nix/store/i7j9cxklwxjm54qx1y2s172bz4irqfbh-libdrm-2.4.134/lib -L/nix/store/i7j9cxklwxjm54qx1y2s172bz4irqfbh-libdrm-2.4.134/lib -L/nix/store/arpk7prynk6iqwbh0204k878nv1ypyg2-libx11-1.8.13/lib -L/nix/store/arpk7prynk6iqwbh0204k878nv1ypyg2-libx11-1.8.13/lib -L/nix/store/saa2pa0w6alzxg9bzvfvvw7fjny51i1x-libxfixes-6.0.2/lib -L/nix/store/saa2pa0w6alzxg9bzvfvvw7fjny51i1x-libxfixes-6.0.2/lib -L/nix/store/msfrj5vvllf79hnkqki8gb1j9w6xzi78-libxcomposite-0.4.7/lib -L/nix/store/msfrj5vvllf79hnkqki8gb1j9w6xzi78-libxcomposite-0.4.7/lib -L/nix/store/4shkpw9q0f12z737zjvh89246zszkiq8-libxau-1.0.12/lib -L/nix/store/4shkpw9q0f12z737zjvh89246zszkiq8-libxau-1.0.12/lib -L/nix/store/3lhr3884dxnfks82vzbpsg60yfq64d5p-libxext-1.3.7/lib -L/nix/store/3lhr3884dxnfks82vzbpsg60yfq64d5p-libxext-1.3.7/lib -L/nix/store/xfpyv9rxq0bx44kpgd1hh3a02z3rn734-libxi-1.8.3/lib -L/nix/store/xfpyv9rxq0bx44kpgd1hh3a02z3rn734-libxi-1.8.3/lib -L/nix/store/2d66s80gf82kkyy6kdh5x3qkmazwjzb4-libxrender-0.9.12/lib -L/nix/store/2d66s80gf82kkyy6kdh5x3qkmazwjzb4-libxrender-0.9.12/lib -L/nix/store/zyvz6mkqf6iihqr5yfvmfr2inafxdlq4-libxcb-1.17.0/lib -L/nix/store/zyvz6mkqf6iihqr5yfvmfr2inafxdlq4-libxcb-1.17.0/lib -L/nix/store/xg73b708qsrdvb82vdwvir097p9w7vr3-libxkbcommon-1.13.2/lib -L/nix/store/xg73b708qsrdvb82vdwvir097p9w7vr3-libxkbcommon-1.13.2/lib -L/nix/store/6qlqk7a8w96xk2mlmpv62ap0a4ngfykm-libxcb-util-0.4.1/lib -L/nix/store/6qlqk7a8w96xk2mlmpv62ap0a4ngfykm-libxcb-util-0.4.1/lib -L/nix/store/rx35ariba4ys5ag2i425wanhap01y87x-libxcb-image-0.4.1/lib -L/nix/store/rx35ariba4ys5ag2i425wanhap01y87x-libxcb-image-0.4.1/lib -L/nix/store/3aplawghkywd394wwam4h0in8y80hw4p-libxcb-keysyms-0.4.1/lib -L/nix/store/3aplawghkywd394wwam4h0in8y80hw4p-libxcb-keysyms-0.4.1/lib -L/nix/store/nq2696n10z28vjcj92jpdjiyybdywy7n-libxcb-render-util-0.3.10/lib -L/nix/store/nq2696n10z28vjcj92jpdjiyybdywy7n-libxcb-render-util-0.3.10/lib -L/nix/store/zbsrnkr626v86a4z2mlslk5zpzggv3qi-libxcb-wm-0.4.2/lib -L/nix/store/zbsrnkr626v86a4z2mlslk5zpzggv3qi-libxcb-wm-0.4.2/lib -L/nix/store/adas3ix7v8zry5i1nqagc2j76y0ka7rx-libglvnd-1.7.0/lib -L/nix/store/adas3ix7v8zry5i1nqagc2j76y0ka7rx-libglvnd-1.7.0/lib -L/nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib -L/nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib -L/nix/store/5gb8kkjbl408ifhlk99kmnx13ra41120-qtsvg-5.15.19/lib -L/nix/store/5gb8kkjbl408ifhlk99kmnx13ra41120-qtsvg-5.15.19/lib -L/nix/store/16rb6lwc5w8dqbdzplyqy6p2chqg9p3s-qtdeclarative-5.15.19/lib -L/nix/store/16rb6lwc5w8dqbdzplyqy6p2chqg9p3s-qtdeclarative-5.15.19/lib -L/nix/store/6cqijh7apck0h7b889zfd59jpsa11mj7-qtwayland-5.15.19/lib -L/nix/store/6cqijh7apck0h7b889zfd59jpsa11mj7-qtwayland-5.15.19/lib -L/nix/store/n8rkxsazccpbqka5w51d4a850nl4fvc0-at-spi2-core-2.60.4/lib -L/nix/store/n8rkxsazccpbqka5w51d4a850nl4fvc0-at-spi2-core-2.60.4/lib -L/nix/store/6cb7wx69cn0wislifq716mgm4dl9gq82-pixman-0.46.4/lib -L/nix/store/6cb7wx69cn0wislifq716mgm4dl9gq82-pixman-0.46.4/lib -L/nix/store/ndsghg0fsahw01qjgyazcvhgxgywp9nl-cairo-1.18.4/lib -L/nix/store/ndsghg0fsahw01qjgyazcvhgxgywp9nl-cairo-1.18.4/lib -L/nix/store/sy2s2bx8cc155mblr31hcbcc2k8nh1pl-fribidi-1.0.16/lib -L/nix/store/sy2s2bx8cc155mblr31hcbcc2k8nh1pl-fribidi-1.0.16/lib -L/nix/store/qv6q79r6jwpzi6qm178ifdckavbpq9dq-zstd-1.5.7/lib -L/nix/store/qv6q79r6jwpzi6qm178ifdckavbpq9dq-zstd-1.5.7/lib -L/nix/store/zgpjwny2lj1xzvb48ssx9g7g5p8bngvf-libdeflate-1.25/lib -L/nix/store/zgpjwny2lj1xzvb48ssx9g7g5p8bngvf-libdeflate-1.25/lib -L/nix/store/q7fhx54vz7hs8yr9jph2q8qq8pbg9crz-xz-5.8.3/lib -L/nix/store/q7fhx54vz7hs8yr9jph2q8qq8pbg9crz-xz-5.8.3/lib -L/nix/store/0n517hiwwwja7dmaz536f6rdanfs0gdc-libwebp-1.6.0/lib -L/nix/store/0n517hiwwwja7dmaz536f6rdanfs0gdc-libwebp-1.6.0/lib -L/nix/store/jh4w8x8djc9hgiln92kp91b0pk71n5h9-lerc-4.1.0/lib -L/nix/store/jh4w8x8djc9hgiln92kp91b0pk71n5h9-lerc-4.1.0/lib -L/nix/store/bviwi9lin0hv2dnqhcc6d63cc91sgn2c-libtiff-4.7.1/lib -L/nix/store/bviwi9lin0hv2dnqhcc6d63cc91sgn2c-libtiff-4.7.1/lib -L/nix/store/qjhvmcbysvdvvrxc26bgz0b28jhikqs5-gdk-pixbuf-2.44.6/lib -L/nix/store/qjhvmcbysvdvvrxc26bgz0b28jhikqs5-gdk-pixbuf-2.44.6/lib -L/nix/store/wms4868xa78il56lmd87shiyahdvv39m-libice-1.1.2/lib -L/nix/store/wms4868xa78il56lmd87shiyahdvv39m-libice-1.1.2/lib -L/nix/store/z0a0jv900jhh66bp051zqcj10qqyyf8c-libsm-1.2.6/lib -L/nix/store/z0a0jv900jhh66bp051zqcj10qqyyf8c-libsm-1.2.6/lib -L/nix/store/ja3h2cmxcdwg03fbiycrabi1mksdz2g8-libxcursor-1.2.3/lib -L/nix/store/ja3h2cmxcdwg03fbiycrabi1mksdz2g8-libxcursor-1.2.3/lib -L/nix/store/pi7z4dpcgzm29hc6rak5dha7757paypf-libxdamage-1.1.7/lib -L/nix/store/pi7z4dpcgzm29hc6rak5dha7757paypf-libxdamage-1.1.7/lib -L/nix/store/cm72xvi6241dx43xs1cx5l8wzwhpjrb4-libxrandr-1.5.5/lib -L/nix/store/cm72xvi6241dx43xs1cx5l8wzwhpjrb4-libxrandr-1.5.5/lib -L/nix/store/63cfg8v0qaaqfhxc0nm1kldc0ddlv6a9-libxft-2.3.9/lib -L/nix/store/63cfg8v0qaaqfhxc0nm1kldc0ddlv6a9-libxft-2.3.9/lib -L/nix/store/5x3899zr68zkavkq8lcl539ny9mzr1ml-pango-1.57.1/lib -L/nix/store/5x3899zr68zkavkq8lcl539ny9mzr1ml-pango-1.57.1/lib -L/nix/store/b4r5xlxclsvy3z6fvvwf74vln5l1hw4y-wayland-1.25.0/lib -L/nix/store/b4r5xlxclsvy3z6fvvwf74vln5l1hw4y-wayland-1.25.0/lib -L/nix/store/1fdpddjd2qswwmdib3w4l21q6ldl58xj-libxinerama-1.1.6/lib -L/nix/store/1fdpddjd2qswwmdib3w4l21q6ldl58xj-libxinerama-1.1.6/lib -L/nix/store/sy8ark85hgjhhcr1ycgarf5w7ajw8jcc-gmp-with-cxx-6.3.0/lib -L/nix/store/sy8ark85hgjhhcr1ycgarf5w7ajw8jcc-gmp-with-cxx-6.3.0/lib -L/nix/store/xkq37i5382d249a74s1bdsh5hk4kp5yf-cups-2.4.19-lib/lib -L/nix/store/xkq37i5382d249a74s1bdsh5hk4kp5yf-cups-2.4.19-lib/lib -L/nix/store/2s390ny0h0mk176dmqhy7x41rw6crlb0-gtk+3-3.24.52/lib -L/nix/store/2s390ny0h0mk176dmqhy7x41rw6crlb0-gtk+3-3.24.52/lib -L/nix/store/asams9pxmvyf0b1z604rckjlcwsqfjsz-librsvg-2.62.3/lib -L/nix/store/asams9pxmvyf0b1z604rckjlcwsqfjsz-librsvg-2.62.3/lib -L/nix/store/0ahrygiswkzmac7c3h7vlmhrzh72065z-ghostscript-with-X-10.07.1/lib -L/nix/store/0ahrygiswkzmac7c3h7vlmhrzh72065z-ghostscript-with-X-10.07.1/lib -L/nix/store/5l0r36qjyy1lnrfvkc6gvs8qb0dx6vmb-dconf-0.49.0-lib/lib -L/nix/store/5l0r36qjyy1lnrfvkc6gvs8qb0dx6vmb-dconf-0.49.0-lib/lib -L/nix/store/pjpi8kgl9advvnln4zv7b5fsd1273l28-catch2-3.15.0/lib -L/nix/store/pjpi8kgl9advvnln4zv7b5fsd1273l28-catch2-3.15.0/lib -L/nix/store/f0s7d3l50sggslnnwqv1xkjd2df0q7cl-clipper2-2.0.1/lib -L/nix/store/f0s7d3l50sggslnnwqv1xkjd2df0q7cl-clipper2-2.0.1/lib -L/nix/store/kzas1vl7damy8a7nwqp01k57p6kdhdi5-glm-1.0.3/lib -L/nix/store/kzas1vl7damy8a7nwqp01k57p6kdhdi5-glm-1.0.3/lib -L/nix/store/p09pr5fl4k0sanz576pj6w3pzzqs326x-onetbb-2022.3.0/lib -L/nix/store/p09pr5fl4k0sanz576pj6w3pzzqs326x-onetbb-2022.3.0/lib -L/nix/store/cnwiwy9551ml65v5l1bacc2kqixa4zlk-mimalloc-3.3.2/lib -L/nix/store/cnwiwy9551ml65v5l1bacc2kqixa4zlk-mimalloc-3.3.2/lib -L/nix/store/p1yr3wxw0qn3yly7fyaqj7n2yf3kdbyr-boost-1.89.0/lib -L/nix/store/p1yr3wxw0qn3yly7fyaqj7n2yf3kdbyr-boost-1.89.0/lib -L/nix/store/zmda0frhv13206zhxkdsq195bigimzjh-double-conversion-3.4.0/lib -L/nix/store/zmda0frhv13206zhxkdsq195bigimzjh-double-conversion-3.4.0/lib -L/nix/store/bg6h451nbbsz2mzp54wzbyjrl06v54yj-opencsg-1.8.2/lib -L/nix/store/bg6h451nbbsz2mzp54wzbyjrl06v54yj-opencsg-1.8.2/lib -L/nix/store/xiw2v37lj1v1p7r0q4k1272glm21wfz4-hidapi-0.15.0/lib -L/nix/store/xiw2v37lj1v1p7r0q4k1272glm21wfz4-hidapi-0.15.0/lib -L/nix/store/5law2qmj6jwjnlk0asjrdaw1lmhv8y7h-libzip-1.11.4/lib -L/nix/store/5law2qmj6jwjnlk0asjrdaw1lmhv8y7h-libzip-1.11.4/lib -L/nix/store/00gv8p1mf8pnxb1clrr9pqh92v794zrk-lib3mf-2.5.0/lib -L/nix/store/00gv8p1mf8pnxb1clrr9pqh92v794zrk-lib3mf-2.5.0/lib -L/nix/store/ffxmjx36q580y2607xvgsvhyld6h7r3r-libspnav-1.2/lib -L/nix/store/ffxmjx36q580y2607xvgsvhyld6h7r3r-libspnav-1.2/lib -L/nix/store/irbx6rh36hj4pwsfxfrb2vyxfr9h67wp-manifold-3.5.2/lib -L/nix/store/irbx6rh36hj4pwsfxfrb2vyxfr9h67wp-manifold-3.5.2/lib -L/nix/store/bdvnvbidl34l6pvng6587m6axbzwz9hi-mpfr-4.2.2/lib -L/nix/store/bdvnvbidl34l6pvng6587m6axbzwz9hi-mpfr-4.2.2/lib -L/nix/store/3wcknbh4zd7jnlyywgbvp3cy91k8ckx1-qscintilla-qt5-2.14.1/lib -L/nix/store/3wcknbh4zd7jnlyywgbvp3cy91k8ckx1-qscintilla-qt5-2.14.1/lib -L/nix/store/cfpbzj19r1x92yhv3n9lghmvia95m3bi-qtmultimedia-5.15.19/lib -L/nix/store/cfpbzj19r1x92yhv3n9lghmvia95m3bi-qtmultimedia-5.15.19/lib -L/nix/store/fgbrpz911jb9pxw0ys4cp5cv2rr7yh6p-libxdmcp-1.1.5/lib -L/nix/store/fgbrpz911jb9pxw0ys4cp5cv2rr7yh6p-libxdmcp-1.1.5/lib -L/nix/store/441b6bi8vw66km9rg07inj2nfmlnxpq1-glu-9.0.3/lib -L/nix/store/441b6bi8vw66km9rg07inj2nfmlnxpq1-glu-9.0.3/lib -L/nix/store/jyqidd4sdxwhlmc8bvr8qdsw6igd4a4n-python3-3.14.6-env/lib -L/nix/store/jyqidd4sdxwhlmc8bvr8qdsw6igd4a4n-python3-3.14.6-env/lib -L/nix/store/cnlr9nvdkjmrzz6pwv73lf8p8p72mwdl-bison-3.8.2/lib -L/nix/store/cnlr9nvdkjmrzz6pwv73lf8p8p72mwdl-bison-3.8.2/lib -L/nix/store/y3baf247w0620hii9sbadc7cqkzf2mcp-flex-2.6.4/lib -L/nix/store/y3baf247w0620hii9sbadc7cqkzf2mcp-flex-2.6.4/lib -L/nix/store/xdj75qn68sq2sba1w3dbmhi7xkzqhaw7-libxml2-2.15.3/lib -L/nix/store/xdj75qn68sq2sba1w3dbmhi7xkzqhaw7-libxml2-2.15.3/lib -L/nix/store/83888ahq5wnfc2bd6rs2hnckbhgjwwwy-libxslt-1.1.45/lib -L/nix/store/83888ahq5wnfc2bd6rs2hnckbhgjwwwy-libxslt-1.1.45/lib -L/nix/store/1p2gjq4x396yj65rig8fyzhrdza0psd6-openssl-3.6.3/lib -L/nix/store/1p2gjq4x396yj65rig8fyzhrdza0psd6-openssl-3.6.3/lib -L/nix/store/ys77wd39wlgzrwqz9gfw1c45bc1mmklh-sqlite-3.53.1/lib -L/nix/store/ys77wd39wlgzrwqz9gfw1c45bc1mmklh-sqlite-3.53.1/lib -L/nix/store/b2swxfi8srrbsafvh9iyyhd26mz9giwf-zlib-1.3.2/lib -L/nix/store/b2swxfi8srrbsafvh9iyyhd26mz9giwf-zlib-1.3.2/lib -L/nix/store/d6fbn1dgh5kq7sl8ydqp2kghj0gx63hb-bzip2-1.0.8/lib -L/nix/store/d6fbn1dgh5kq7sl8ydqp2kghj0gx63hb-bzip2-1.0.8/lib -L/nix/store/ysap8hrzgxnrk1dbhp7sijk244hvlq3h-brotli-1.2.0-lib/lib -L/nix/store/ysap8hrzgxnrk1dbhp7sijk244hvlq3h-brotli-1.2.0-lib/lib -L/nix/store/p2qkymfwxislcs4dfsw1hl8pia59q8pz-libpng-apng-1.6.58/lib -L/nix/store/p2qkymfwxislcs4dfsw1hl8pia59q8pz-libpng-apng-1.6.58/lib -L/nix/store/09gac8c1amws12ysg2d8lbhd6ya0rwwa-freetype-2.14.3/lib -L/nix/store/09gac8c1amws12ysg2d8lbhd6ya0rwwa-freetype-2.14.3/lib -L/nix/store/v1ichmdzxbjfxq484gq5im2b8j9p3i9k-graphite2-1.3.15/lib -L/nix/store/v1ichmdzxbjfxq484gq5im2b8j9p3i9k-graphite2-1.3.15/lib -L/nix/store/sqnii8dl55xsjyyp11z8yj8kn4m98arv-harfbuzz-13.2.1/lib -L/nix/store/sqnii8dl55xsjyyp11z8yj8kn4m98arv-harfbuzz-13.2.1/lib -L/nix/store/x3fjniif504vhp099s91jl733kidr32f-icu4c-76.1/lib -L/nix/store/x3fjniif504vhp099s91jl733kidr32f-icu4c-76.1/lib -L/nix/store/2my7dfwg31bziws1ck2sqrwbj05nbdn1-libjpeg-turbo-3.1.4.1/lib -L/nix/store/2my7dfwg31bziws1ck2sqrwbj05nbdn1-libjpeg-turbo-3.1.4.1/lib -L/nix/store/n2r7cb0l9w9wx02k2hpwgzzp5vmb216a-pcre2-10.46/lib -L/nix/store/n2r7cb0l9w9wx02k2hpwgzzp5vmb216a-pcre2-10.46/lib -L/nix/store/93vg59k99hwa17z57vphd5ik6fiwmsh8-dbus-1.16.2-lib/lib -L/nix/store/93vg59k99hwa17z57vphd5ik6fiwmsh8-dbus-1.16.2-lib/lib -L/nix/store/rkfkkdgwz8y31hk76i4b9s59h5raya9n-libffi-3.5.2/lib -L/nix/store/rkfkkdgwz8y31hk76i4b9s59h5raya9n-libffi-3.5.2/lib -L/nix/store/dymb441kkml42b8405pg0xixl99298gl-gettext-1.0/lib -L/nix/store/dymb441kkml42b8405pg0xixl99298gl-gettext-1.0/lib -L/nix/store/vx2aqxs99ii6pkzndddnbrsqbc4jwpb6-glib-2.88.1/lib -L/nix/store/vx2aqxs99ii6pkzndddnbrsqbc4jwpb6-glib-2.88.1/lib -L/nix/store/s5n27jdfikq95618hl8x1mz9rnb9hsl8-systemd-minimal-libs-261/lib -L/nix/store/s5n27jdfikq95618hl8x1mz9rnb9hsl8-systemd-minimal-libs-261/lib -L/nix/store/j85hqiiwgldwzhzydp5cx36wh3dxqnjg-expat-2.8.2/lib -L/nix/store/j85hqiiwgldwzhzydp5cx36wh3dxqnjg-expat-2.8.2/lib -L/nix/store/g71zvvjz6h8rf7cz8z8v7j8ijw25s6km-fontconfig-2.18.1-lib/lib -L/nix/store/g71zvvjz6h8rf7cz8z8v7j8ijw25s6km-fontconfig-2.18.1-lib/lib -L/nix/store/i7j9cxklwxjm54qx1y2s172bz4irqfbh-libdrm-2.4.134/lib -L/nix/store/i7j9cxklwxjm54qx1y2s172bz4irqfbh-libdrm-2.4.134/lib -L/nix/store/arpk7prynk6iqwbh0204k878nv1ypyg2-libx11-1.8.13/lib -L/nix/store/arpk7prynk6iqwbh0204k878nv1ypyg2-libx11-1.8.13/lib -L/nix/store/saa2pa0w6alzxg9bzvfvvw7fjny51i1x-libxfixes-6.0.2/lib -L/nix/store/saa2pa0w6alzxg9bzvfvvw7fjny51i1x-libxfixes-6.0.2/lib -L/nix/store/msfrj5vvllf79hnkqki8gb1j9w6xzi78-libxcomposite-0.4.7/lib -L/nix/store/msfrj5vvllf79hnkqki8gb1j9w6xzi78-libxcomposite-0.4.7/lib -L/nix/store/4shkpw9q0f12z737zjvh89246zszkiq8-libxau-1.0.12/lib -L/nix/store/4shkpw9q0f12z737zjvh89246zszkiq8-libxau-1.0.12/lib -L/nix/store/3lhr3884dxnfks82vzbpsg60yfq64d5p-libxext-1.3.7/lib -L/nix/store/3lhr3884dxnfks82vzbpsg60yfq64d5p-libxext-1.3.7/lib -L/nix/store/xfpyv9rxq0bx44kpgd1hh3a02z3rn734-libxi-1.8.3/lib -L/nix/store/xfpyv9rxq0bx44kpgd1hh3a02z3rn734-libxi-1.8.3/lib -L/nix/store/2d66s80gf82kkyy6kdh5x3qkmazwjzb4-libxrender-0.9.12/lib -L/nix/store/2d66s80gf82kkyy6kdh5x3qkmazwjzb4-libxrender-0.9.12/lib -L/nix/store/zyvz6mkqf6iihqr5yfvmfr2inafxdlq4-libxcb-1.17.0/lib -L/nix/store/zyvz6mkqf6iihqr5yfvmfr2inafxdlq4-libxcb-1.17.0/lib -L/nix/store/xg73b708qsrdvb82vdwvir097p9w7vr3-libxkbcommon-1.13.2/lib -L/nix/store/xg73b708qsrdvb82vdwvir097p9w7vr3-libxkbcommon-1.13.2/lib -L/nix/store/6qlqk7a8w96xk2mlmpv62ap0a4ngfykm-libxcb-util-0.4.1/lib -L/nix/store/6qlqk7a8w96xk2mlmpv62ap0a4ngfykm-libxcb-util-0.4.1/lib -L/nix/store/rx35ariba4ys5ag2i425wanhap01y87x-libxcb-image-0.4.1/lib -L/nix/store/rx35ariba4ys5ag2i425wanhap01y87x-libxcb-image-0.4.1/lib -L/nix/store/3aplawghkywd394wwam4h0in8y80hw4p-libxcb-keysyms-0.4.1/lib -L/nix/store/3aplawghkywd394wwam4h0in8y80hw4p-libxcb-keysyms-0.4.1/lib -L/nix/store/nq2696n10z28vjcj92jpdjiyybdywy7n-libxcb-render-util-0.3.10/lib -L/nix/store/nq2696n10z28vjcj92jpdjiyybdywy7n-libxcb-render-util-0.3.10/lib -L/nix/store/zbsrnkr626v86a4z2mlslk5zpzggv3qi-libxcb-wm-0.4.2/lib -L/nix/store/zbsrnkr626v86a4z2mlslk5zpzggv3qi-libxcb-wm-0.4.2/lib -L/nix/store/adas3ix7v8zry5i1nqagc2j76y0ka7rx-libglvnd-1.7.0/lib -L/nix/store/adas3ix7v8zry5i1nqagc2j76y0ka7rx-libglvnd-1.7.0/lib -L/nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib -L/nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib -L/nix/store/5gb8kkjbl408ifhlk99kmnx13ra41120-qtsvg-5.15.19/lib -L/nix/store/5gb8kkjbl408ifhlk99kmnx13ra41120-qtsvg-5.15.19/lib -L/nix/store/16rb6lwc5w8dqbdzplyqy6p2chqg9p3s-qtdeclarative-5.15.19/lib -L/nix/store/16rb6lwc5w8dqbdzplyqy6p2chqg9p3s-qtdeclarative-5.15.19/lib -L/nix/store/6cqijh7apck0h7b889zfd59jpsa11mj7-qtwayland-5.15.19/lib -L/nix/store/6cqijh7apck0h7b889zfd59jpsa11mj7-qtwayland-5.15.19/lib -L/nix/store/n8rkxsazccpbqka5w51d4a850nl4fvc0-at-spi2-core-2.60.4/lib -L/nix/store/n8rkxsazccpbqka5w51d4a850nl4fvc0-at-spi2-core-2.60.4/lib -L/nix/store/6cb7wx69cn0wislifq716mgm4dl9gq82-pixman-0.46.4/lib -L/nix/store/6cb7wx69cn0wislifq716mgm4dl9gq82-pixman-0.46.4/lib -L/nix/store/ndsghg0fsahw01qjgyazcvhgxgywp9nl-cairo-1.18.4/lib -L/nix/store/ndsghg0fsahw01qjgyazcvhgxgywp9nl-cairo-1.18.4/lib -L/nix/store/sy2s2bx8cc155mblr31hcbcc2k8nh1pl-fribidi-1.0.16/lib -L/nix/store/sy2s2bx8cc155mblr31hcbcc2k8nh1pl-fribidi-1.0.16/lib -L/nix/store/qv6q79r6jwpzi6qm178ifdckavbpq9dq-zstd-1.5.7/lib -L/nix/store/qv6q79r6jwpzi6qm178ifdckavbpq9dq-zstd-1.5.7/lib -L/nix/store/zgpjwny2lj1xzvb48ssx9g7g5p8bngvf-libdeflate-1.25/lib -L/nix/store/zgpjwny2lj1xzvb48ssx9g7g5p8bngvf-libdeflate-1.25/lib -L/nix/store/q7fhx54vz7hs8yr9jph2q8qq8pbg9crz-xz-5.8.3/lib -L/nix/store/q7fhx54vz7hs8yr9jph2q8qq8pbg9crz-xz-5.8.3/lib -L/nix/store/0n517hiwwwja7dmaz536f6rdanfs0gdc-libwebp-1.6.0/lib -L/nix/store/0n517hiwwwja7dmaz536f6rdanfs0gdc-libwebp-1.6.0/lib -L/nix/store/jh4w8x8djc9hgiln92kp91b0pk71n5h9-lerc-4.1.0/lib -L/nix/store/jh4w8x8djc9hgiln92kp91b0pk71n5h9-lerc-4.1.0/lib -L/nix/store/bviwi9lin0hv2dnqhcc6d63cc91sgn2c-libtiff-4.7.1/lib -L/nix/store/bviwi9lin0hv2dnqhcc6d63cc91sgn2c-libtiff-4.7.1/lib -L/nix/store/qjhvmcbysvdvvrxc26bgz0b28jhikqs5-gdk-pixbuf-2.44.6/lib -L/nix/store/qjhvmcbysvdvvrxc26bgz0b28jhikqs5-gdk-pixbuf-2.44.6/lib -L/nix/store/wms4868xa78il56lmd87shiyahdvv39m-libice-1.1.2/lib -L/nix/store/wms4868xa78il56lmd87shiyahdvv39m-libice-1.1.2/lib -L/nix/store/z0a0jv900jhh66bp051zqcj10qqyyf8c-libsm-1.2.6/lib -L/nix/store/z0a0jv900jhh66bp051zqcj10qqyyf8c-libsm-1.2.6/lib -L/nix/store/ja3h2cmxcdwg03fbiycrabi1mksdz2g8-libxcursor-1.2.3/lib -L/nix/store/ja3h2cmxcdwg03fbiycrabi1mksdz2g8-libxcursor-1.2.3/lib -L/nix/store/pi7z4dpcgzm29hc6rak5dha7757paypf-libxdamage-1.1.7/lib -L/nix/store/pi7z4dpcgzm29hc6rak5dha7757paypf-libxdamage-1.1.7/lib -L/nix/store/cm72xvi6241dx43xs1cx5l8wzwhpjrb4-libxrandr-1.5.5/lib -L/nix/store/cm72xvi6241dx43xs1cx5l8wzwhpjrb4-libxrandr-1.5.5/lib -L/nix/store/63cfg8v0qaaqfhxc0nm1kldc0ddlv6a9-libxft-2.3.9/lib -L/nix/store/63cfg8v0qaaqfhxc0nm1kldc0ddlv6a9-libxft-2.3.9/lib -L/nix/store/5x3899zr68zkavkq8lcl539ny9mzr1ml-pango-1.57.1/lib -L/nix/store/5x3899zr68zkavkq8lcl539ny9mzr1ml-pango-1.57.1/lib -L/nix/store/b4r5xlxclsvy3z6fvvwf74vln5l1hw4y-wayland-1.25.0/lib -L/nix/store/b4r5xlxclsvy3z6fvvwf74vln5l1hw4y-wayland-1.25.0/lib -L/nix/store/1fdpddjd2qswwmdib3w4l21q6ldl58xj-libxinerama-1.1.6/lib -L/nix/store/1fdpddjd2qswwmdib3w4l21q6ldl58xj-libxinerama-1.1.6/lib -L/nix/store/sy8ark85hgjhhcr1ycgarf5w7ajw8jcc-gmp-with-cxx-6.3.0/lib -L/nix/store/sy8ark85hgjhhcr1ycgarf5w7ajw8jcc-gmp-with-cxx-6.3.0/lib -L/nix/store/xkq37i5382d249a74s1bdsh5hk4kp5yf-cups-2.4.19-lib/lib -L/nix/store/xkq37i5382d249a74s1bdsh5hk4kp5yf-cups-2.4.19-lib/lib -L/nix/store/2s390ny0h0mk176dmqhy7x41rw6crlb0-gtk+3-3.24.52/lib -L/nix/store/2s390ny0h0mk176dmqhy7x41rw6crlb0-gtk+3-3.24.52/lib -L/nix/store/asams9pxmvyf0b1z604rckjlcwsqfjsz-librsvg-2.62.3/lib -L/nix/store/asams9pxmvyf0b1z604rckjlcwsqfjsz-librsvg-2.62.3/lib -L/nix/store/0ahrygiswkzmac7c3h7vlmhrzh72065z-ghostscript-with-X-10.07.1/lib -L/nix/store/0ahrygiswkzmac7c3h7vlmhrzh72065z-ghostscript-with-X-10.07.1/lib -L/nix/store/5l0r36qjyy1lnrfvkc6gvs8qb0dx6vmb-dconf-0.49.0-lib/lib -L/nix/store/5l0r36qjyy1lnrfvkc6gvs8qb0dx6vmb-dconf-0.49.0-lib/lib -L/nix/store/pjpi8kgl9advvnln4zv7b5fsd1273l28-catch2-3.15.0/lib -L/nix/store/pjpi8kgl9advvnln4zv7b5fsd1273l28-catch2-3.15.0/lib -L/nix/store/f0s7d3l50sggslnnwqv1xkjd2df0q7cl-clipper2-2.0.1/lib -L/nix/store/f0s7d3l50sggslnnwqv1xkjd2df0q7cl-clipper2-2.0.1/lib -L/nix/store/kzas1vl7damy8a7nwqp01k57p6kdhdi5-glm-1.0.3/lib -L/nix/store/kzas1vl7damy8a7nwqp01k57p6kdhdi5-glm-1.0.3/lib -L/nix/store/p09pr5fl4k0sanz576pj6w3pzzqs326x-onetbb-2022.3.0/lib -L/nix/store/p09pr5fl4k0sanz576pj6w3pzzqs326x-onetbb-2022.3.0/lib -L/nix/store/cnwiwy9551ml65v5l1bacc2kqixa4zlk-mimalloc-3.3.2/lib -L/nix/store/cnwiwy9551ml65v5l1bacc2kqixa4zlk-mimalloc-3.3.2/lib -L/nix/store/p1yr3wxw0qn3yly7fyaqj7n2yf3kdbyr-boost-1.89.0/lib -L/nix/store/p1yr3wxw0qn3yly7fyaqj7n2yf3kdbyr-boost-1.89.0/lib -L/nix/store/zmda0frhv13206zhxkdsq195bigimzjh-double-conversion-3.4.0/lib -L/nix/store/zmda0frhv13206zhxkdsq195bigimzjh-double-conversion-3.4.0/lib -L/nix/store/bg6h451nbbsz2mzp54wzbyjrl06v54yj-opencsg-1.8.2/lib -L/nix/store/bg6h451nbbsz2mzp54wzbyjrl06v54yj-opencsg-1.8.2/lib -L/nix/store/xiw2v37lj1v1p7r0q4k1272glm21wfz4-hidapi-0.15.0/lib -L/nix/store/xiw2v37lj1v1p7r0q4k1272glm21wfz4-hidapi-0.15.0/lib -L/nix/store/5law2qmj6jwjnlk0asjrdaw1lmhv8y7h-libzip-1.11.4/lib -L/nix/store/5law2qmj6jwjnlk0asjrdaw1lmhv8y7h-libzip-1.11.4/lib -L/nix/store/00gv8p1mf8pnxb1clrr9pqh92v794zrk-lib3mf-2.5.0/lib -L/nix/store/00gv8p1mf8pnxb1clrr9pqh92v794zrk-lib3mf-2.5.0/lib -L/nix/store/ffxmjx36q580y2607xvgsvhyld6h7r3r-libspnav-1.2/lib -L/nix/store/ffxmjx36q580y2607xvgsvhyld6h7r3r-libspnav-1.2/lib -L/nix/store/irbx6rh36hj4pwsfxfrb2vyxfr9h67wp-manifold-3.5.2/lib -L/nix/store/irbx6rh36hj4pwsfxfrb2vyxfr9h67wp-manifold-3.5.2/lib -L/nix/store/bdvnvbidl34l6pvng6587m6axbzwz9hi-mpfr-4.2.2/lib -L/nix/store/bdvnvbidl34l6pvng6587m6axbzwz9hi-mpfr-4.2.2/lib -L/nix/store/3wcknbh4zd7jnlyywgbvp3cy91k8ckx1-qscintilla-qt5-2.14.1/lib -L/nix/store/3wcknbh4zd7jnlyywgbvp3cy91k8ckx1-qscintilla-qt5-2.14.1/lib -L/nix/store/cfpbzj19r1x92yhv3n9lghmvia95m3bi-qtmultimedia-5.15.19/lib -L/nix/store/cfpbzj19r1x92yhv3n9lghmvia95m3bi-qtmultimedia-5.15.19/lib -L/nix/store/fgbrpz911jb9pxw0ys4cp5cv2rr7yh6p-libxdmcp-1.1.5/lib -L/nix/store/fgbrpz911jb9pxw0ys4cp5cv2rr7yh6p-libxdmcp-1.1.5/lib -L/nix/store/441b6bi8vw66km9rg07inj2nfmlnxpq1-glu-9.0.3/lib -L/nix/store/441b6bi8vw66km9rg07inj2nfmlnxpq1-glu-9.0.3/lib -L/nix/store/ias8xacs1h3jy7xgwi2awvim61k2ji6c-glibc-2.42-67/lib -L/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0 -L/nix/store/8lahnh9pn3lrrnhax5nk7ibvjcbjmnkm-gcc-15.2.0-lib/lib -L/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0//lib -L/nix/store/wlj7fzgbchbxhd6hplwm2dwl15gizcn5-gcc-15.2.0-libgcc/lib -L/nix/store/972k9fgbydiyaxz2fi7wyx65s7gkf27n-clang-21.1.8-lib/lib -L/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0 -plugin-opt=mcpu=x86-64 -plugin-opt=O3 -plugin-opt=thinlto -plugin-opt=-enable-tlsdesc -dynamic-linker=/nix/store/ias8xacs1h3jy7xgwi2awvim61k2ji6c-glibc-2.42-67/lib/ld-linux-x86-64.so.2 --dependency-file=CMakeFiles/OpenSCADUnitTests.dir/link.d CMakeFiles/OpenSCADUnitTests.dir/src/utils/vector_math_test.cc.o CMakeFiles/OpenSCADUnitTests.dir/src/gui/Measurement_test.cc.o /nix/store/pjpi8kgl9advvnln4zv7b5fsd1273l28-catch2-3.15.0/lib/libCatch2Main.a libopenscadinternal.a libsvg.a /nix/store/pjpi8kgl9advvnln4zv7b5fsd1273l28-catch2-3.15.0/lib/libCatch2.a /nix/store/cnwiwy9551ml65v5l1bacc2kqixa4zlk-mimalloc-3.3.2/lib/libmimalloc.so.3.3 /nix/store/p1yr3wxw0qn3yly7fyaqj7n2yf3kdbyr-boost-1.89.0/lib/libboost_regex.so.1.89.0 /nix/store/p1yr3wxw0qn3yly7fyaqj7n2yf3kdbyr-boost-1.89.0/lib/libboost_program_options.so.1.89.0 /nix/store/sqnii8dl55xsjyyp11z8yj8kn4m98arv-harfbuzz-13.2.1/lib/libharfbuzz.so /nix/store/g71zvvjz6h8rf7cz8z8v7j8ijw25s6km-fontconfig-2.18.1-lib/lib/libfontconfig.so /nix/store/vx2aqxs99ii6pkzndddnbrsqbc4jwpb6-glib-2.88.1/lib/libglib-2.0.so /nix/store/zmda0frhv13206zhxkdsq195bigimzjh-double-conversion-3.4.0/lib/libdouble-conversion.so /nix/store/bg6h451nbbsz2mzp54wzbyjrl06v54yj-opencsg-1.8.2/lib/libopencsg.so /nix/store/adas3ix7v8zry5i1nqagc2j76y0ka7rx-libglvnd-1.7.0/lib/libOpenGL.so /nix/store/adas3ix7v8zry5i1nqagc2j76y0ka7rx-libglvnd-1.7.0/lib/libGLX.so /nix/store/441b6bi8vw66km9rg07inj2nfmlnxpq1-glu-9.0.3/lib/libGLU.so /nix/store/sy8ark85hgjhhcr1ycgarf5w7ajw8jcc-gmp-with-cxx-6.3.0/lib/libgmpxx.so /nix/store/bdvnvbidl34l6pvng6587m6axbzwz9hi-mpfr-4.2.2/lib/libmpfr.so /nix/store/sy8ark85hgjhhcr1ycgarf5w7ajw8jcc-gmp-with-cxx-6.3.0/lib/libgmp.so /nix/store/00gv8p1mf8pnxb1clrr9pqh92v794zrk-lib3mf-2.5.0/lib/lib3mf.so -ldl /nix/store/5law2qmj6jwjnlk0asjrdaw1lmhv8y7h-libzip-1.11.4/lib/libzip.so /nix/store/xiw2v37lj1v1p7r0q4k1272glm21wfz4-hidapi-0.15.0/lib/libhidapi-libusb.so /nix/store/ffxmjx36q580y2607xvgsvhyld6h7r3r-libspnav-1.2/lib/libspnav.so -lcairo /nix/store/09gac8c1amws12ysg2d8lbhd6ya0rwwa-freetype-2.14.3/lib/libfreetype.so -ldl /nix/store/5law2qmj6jwjnlk0asjrdaw1lmhv8y7h-libzip-1.11.4/lib/libzip.so /nix/store/xiw2v37lj1v1p7r0q4k1272glm21wfz4-hidapi-0.15.0/lib/libhidapi-libusb.so /nix/store/ffxmjx36q580y2607xvgsvhyld6h7r3r-libspnav-1.2/lib/libspnav.so -lcairo /nix/store/09gac8c1amws12ysg2d8lbhd6ya0rwwa-freetype-2.14.3/lib/libfreetype.so /nix/store/adas3ix7v8zry5i1nqagc2j76y0ka7rx-libglvnd-1.7.0/lib/libEGL.so /nix/store/adas3ix7v8zry5i1nqagc2j76y0ka7rx-libglvnd-1.7.0/lib/libOpenGL.so /nix/store/arpk7prynk6iqwbh0204k878nv1ypyg2-libx11-1.8.13/lib/libX11.so /nix/store/irbx6rh36hj4pwsfxfrb2vyxfr9h67wp-manifold-3.5.2/lib/libmanifold.so.3.5.2 /nix/store/p09pr5fl4k0sanz576pj6w3pzzqs326x-onetbb-2022.3.0/lib/libtbb.so.12.17 /nix/store/cfpbzj19r1x92yhv3n9lghmvia95m3bi-qtmultimedia-5.15.19/lib/libQt5Multimedia.so.5.15.19 /nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib/libQt5OpenGL.so.5.15.19 /nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib/libQt5Concurrent.so.5.15.19 /nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib/libQt5Network.so.5.15.19 /nix/store/5gb8kkjbl408ifhlk99kmnx13ra41120-qtsvg-5.15.19/lib/libQt5Svg.so.5.15.19 /nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib/libQt5Widgets.so.5.15.19 /nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib/libQt5Gui.so.5.15.19 /nix/store/3wcknbh4zd7jnlyywgbvp3cy91k8ckx1-qscintilla-qt5-2.14.1/lib/libqscintilla2.so /nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib/libQt5DBus.so.5.15.19 /nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib/libQt5Core.so.5.15.19 /nix/store/xdj75qn68sq2sba1w3dbmhi7xkzqhaw7-libxml2-2.15.3/lib/libxml2.so /nix/store/f0s7d3l50sggslnnwqv1xkjd2df0q7cl-clipper2-2.0.1/lib/libClipper2.so.2.0.1 -lm -rpath /nix/store/qawiy8h76k186pfqa9vcy6i96mfw7k6k-openscad-unstable-2021.01-unstable-2026-02-25/lib -lstdc++ -lm -lgcc_s -lgcc -lc -lgcc_s -lgcc /nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/crtendS.o /nix/store/ias8xacs1h3jy7xgwi2awvim61k2ji6c-glibc-2.42-67/lib/crtn.o
ld.lld: error: OpenSCADUnitTests.lto.libopenscadinternal.a(openscad.cc.o at 31755504).o:(.debug_gdb_scripts): string is not null terminated
ld.lld: error: OpenSCADUnitTests.lto.libopenscadinternal.a(manifold-applyops.cc.o at 8714672).o:(.debug_gdb_scripts): string is not null terminated
ld.lld: error: OpenSCADUnitTests.lto.libopenscadinternal.a(roof_ss.cc.o at 57499456).o:(.debug_gdb_scripts): string is not null terminated
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
[283/283] Linking CXX executable openscad; Compiling language files
FAILED: [code=1] openscad 
: && /nix/store/m59w5gavjx8db0ay3m1yzbw02l54109b-clang-wrapper-21.1.8/bin/clang++ -O3 -DNDEBUG -flto=thin -fuse-ld=lld -v -Xlinker --dependency-file=CMakeFiles/OpenSCADExe.dir/link.d CMakeFiles/OpenSCADExe.dir/src/main_wrapper.cc.o -o openscad  libopenscadinternal.a  libsvg.a  /nix/store/cnwiwy9551ml65v5l1bacc2kqixa4zlk-mimalloc-3.3.2/lib/libmimalloc.so.3.3  /nix/store/p1yr3wxw0qn3yly7fyaqj7n2yf3kdbyr-boost-1.89.0/lib/libboost_regex.so.1.89.0  /nix/store/p1yr3wxw0qn3yly7fyaqj7n2yf3kdbyr-boost-1.89.0/lib/libboost_program_options.so.1.89.0  /nix/store/sqnii8dl55xsjyyp11z8yj8kn4m98arv-harfbuzz-13.2.1/lib/libharfbuzz.so  /nix/store/g71zvvjz6h8rf7cz8z8v7j8ijw25s6km-fontconfig-2.18.1-lib/lib/libfontconfig.so  /nix/store/vx2aqxs99ii6pkzndddnbrsqbc4jwpb6-glib-2.88.1/lib/libglib-2.0.so  /nix/store/zmda0frhv13206zhxkdsq195bigimzjh-double-conversion-3.4.0/lib/libdouble-conversion.so  /nix/store/bg6h451nbbsz2mzp54wzbyjrl06v54yj-opencsg-1.8.2/lib/libopencsg.so  /nix/store/adas3ix7v8zry5i1nqagc2j76y0ka7rx-libglvnd-1.7.0/lib/libOpenGL.so  /nix/store/adas3ix7v8zry5i1nqagc2j76y0ka7rx-libglvnd-1.7.0/lib/libGLX.so  /nix/store/441b6bi8vw66km9rg07inj2nfmlnxpq1-glu-9.0.3/lib/libGLU.so  /nix/store/sy8ark85hgjhhcr1ycgarf5w7ajw8jcc-gmp-with-cxx-6.3.0/lib/libgmpxx.so  /nix/store/bdvnvbidl34l6pvng6587m6axbzwz9hi-mpfr-4.2.2/lib/libmpfr.so  /nix/store/sy8ark85hgjhhcr1ycgarf5w7ajw8jcc-gmp-with-cxx-6.3.0/lib/libgmp.so  /nix/store/00gv8p1mf8pnxb1clrr9pqh92v794zrk-lib3mf-2.5.0/lib/lib3mf.so  -ldl  /nix/store/5law2qmj6jwjnlk0asjrdaw1lmhv8y7h-libzip-1.11.4/lib/libzip.so  /nix/store/xiw2v37lj1v1p7r0q4k1272glm21wfz4-hidapi-0.15.0/lib/libhidapi-libusb.so  /nix/store/ffxmjx36q580y2607xvgsvhyld6h7r3r-libspnav-1.2/lib/libspnav.so  -lcairo  /nix/store/09gac8c1amws12ysg2d8lbhd6ya0rwwa-freetype-2.14.3/lib/libfreetype.so  -ldl  /nix/store/5law2qmj6jwjnlk0asjrdaw1lmhv8y7h-libzip-1.11.4/lib/libzip.so  /nix/store/xiw2v37lj1v1p7r0q4k1272glm21wfz4-hidapi-0.15.0/lib/libhidapi-libusb.so  /nix/store/ffxmjx36q580y2607xvgsvhyld6h7r3r-libspnav-1.2/lib/libspnav.so  -lcairo  /nix/store/09gac8c1amws12ysg2d8lbhd6ya0rwwa-freetype-2.14.3/lib/libfreetype.so  /nix/store/adas3ix7v8zry5i1nqagc2j76y0ka7rx-libglvnd-1.7.0/lib/libEGL.so  /nix/store/adas3ix7v8zry5i1nqagc2j76y0ka7rx-libglvnd-1.7.0/lib/libOpenGL.so  /nix/store/arpk7prynk6iqwbh0204k878nv1ypyg2-libx11-1.8.13/lib/libX11.so  /nix/store/irbx6rh36hj4pwsfxfrb2vyxfr9h67wp-manifold-3.5.2/lib/libmanifold.so.3.5.2  /nix/store/p09pr5fl4k0sanz576pj6w3pzzqs326x-onetbb-2022.3.0/lib/libtbb.so.12.17  /nix/store/cfpbzj19r1x92yhv3n9lghmvia95m3bi-qtmultimedia-5.15.19/lib/libQt5Multimedia.so.5.15.19  /nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib/libQt5OpenGL.so.5.15.19  /nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib/libQt5Concurrent.so.5.15.19  /nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib/libQt5Network.so.5.15.19  /nix/store/5gb8kkjbl408ifhlk99kmnx13ra41120-qtsvg-5.15.19/lib/libQt5Svg.so.5.15.19  /nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib/libQt5Widgets.so.5.15.19  /nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib/libQt5Gui.so.5.15.19  /nix/store/3wcknbh4zd7jnlyywgbvp3cy91k8ckx1-qscintilla-qt5-2.14.1/lib/libqscintilla2.so  /nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib/libQt5DBus.so.5.15.19  /nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib/libQt5Core.so.5.15.19  /nix/store/xdj75qn68sq2sba1w3dbmhi7xkzqhaw7-libxml2-2.15.3/lib/libxml2.so  /nix/store/f0s7d3l50sggslnnwqv1xkjd2df0q7cl-clipper2-2.0.1/lib/libClipper2.so.2.0.1  -lm && cd /build/source/build && /nix/store/v8llyqw71lygr2llhmcc8ya5bdlzq45v-bash-5.3p9/bin/sh /build/source/scripts/translation-make.sh
clang version 21.1.8
Target: x86_64-unknown-linux-gnu
Thread model: posix
InstalledDir: /nix/store/kfhjmd11ml2i4kpn57577k89ag4makaw-clang-21.1.8/bin
Found candidate GCC installation: /nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0
Selected GCC installation: /nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0
Candidate multilib: .;@m64
Selected multilib: .;@m64
 "/nix/store/l56920apsf6c40hylrqladab7npy8pfv-llvm-binutils-wrapper-21.1.8/bin/ld.lld" --hash-style=gnu --eh-frame-hdr -m elf_x86_64 -pie -o openscad /nix/store/ias8xacs1h3jy7xgwi2awvim61k2ji6c-glibc-2.42-67/lib/Scrt1.o /nix/store/ias8xacs1h3jy7xgwi2awvim61k2ji6c-glibc-2.42-67/lib/crti.o /nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/crtbeginS.o -L/nix/store/jyqidd4sdxwhlmc8bvr8qdsw6igd4a4n-python3-3.14.6-env/lib -L/nix/store/jyqidd4sdxwhlmc8bvr8qdsw6igd4a4n-python3-3.14.6-env/lib -L/nix/store/cnlr9nvdkjmrzz6pwv73lf8p8p72mwdl-bison-3.8.2/lib -L/nix/store/cnlr9nvdkjmrzz6pwv73lf8p8p72mwdl-bison-3.8.2/lib -L/nix/store/y3baf247w0620hii9sbadc7cqkzf2mcp-flex-2.6.4/lib -L/nix/store/y3baf247w0620hii9sbadc7cqkzf2mcp-flex-2.6.4/lib -L/nix/store/xdj75qn68sq2sba1w3dbmhi7xkzqhaw7-libxml2-2.15.3/lib -L/nix/store/xdj75qn68sq2sba1w3dbmhi7xkzqhaw7-libxml2-2.15.3/lib -L/nix/store/83888ahq5wnfc2bd6rs2hnckbhgjwwwy-libxslt-1.1.45/lib -L/nix/store/83888ahq5wnfc2bd6rs2hnckbhgjwwwy-libxslt-1.1.45/lib -L/nix/store/1p2gjq4x396yj65rig8fyzhrdza0psd6-openssl-3.6.3/lib -L/nix/store/1p2gjq4x396yj65rig8fyzhrdza0psd6-openssl-3.6.3/lib -L/nix/store/ys77wd39wlgzrwqz9gfw1c45bc1mmklh-sqlite-3.53.1/lib -L/nix/store/ys77wd39wlgzrwqz9gfw1c45bc1mmklh-sqlite-3.53.1/lib -L/nix/store/b2swxfi8srrbsafvh9iyyhd26mz9giwf-zlib-1.3.2/lib -L/nix/store/b2swxfi8srrbsafvh9iyyhd26mz9giwf-zlib-1.3.2/lib -L/nix/store/d6fbn1dgh5kq7sl8ydqp2kghj0gx63hb-bzip2-1.0.8/lib -L/nix/store/d6fbn1dgh5kq7sl8ydqp2kghj0gx63hb-bzip2-1.0.8/lib -L/nix/store/ysap8hrzgxnrk1dbhp7sijk244hvlq3h-brotli-1.2.0-lib/lib -L/nix/store/ysap8hrzgxnrk1dbhp7sijk244hvlq3h-brotli-1.2.0-lib/lib -L/nix/store/p2qkymfwxislcs4dfsw1hl8pia59q8pz-libpng-apng-1.6.58/lib -L/nix/store/p2qkymfwxislcs4dfsw1hl8pia59q8pz-libpng-apng-1.6.58/lib -L/nix/store/09gac8c1amws12ysg2d8lbhd6ya0rwwa-freetype-2.14.3/lib -L/nix/store/09gac8c1amws12ysg2d8lbhd6ya0rwwa-freetype-2.14.3/lib -L/nix/store/v1ichmdzxbjfxq484gq5im2b8j9p3i9k-graphite2-1.3.15/lib -L/nix/store/v1ichmdzxbjfxq484gq5im2b8j9p3i9k-graphite2-1.3.15/lib -L/nix/store/sqnii8dl55xsjyyp11z8yj8kn4m98arv-harfbuzz-13.2.1/lib -L/nix/store/sqnii8dl55xsjyyp11z8yj8kn4m98arv-harfbuzz-13.2.1/lib -L/nix/store/x3fjniif504vhp099s91jl733kidr32f-icu4c-76.1/lib -L/nix/store/x3fjniif504vhp099s91jl733kidr32f-icu4c-76.1/lib -L/nix/store/2my7dfwg31bziws1ck2sqrwbj05nbdn1-libjpeg-turbo-3.1.4.1/lib -L/nix/store/2my7dfwg31bziws1ck2sqrwbj05nbdn1-libjpeg-turbo-3.1.4.1/lib -L/nix/store/n2r7cb0l9w9wx02k2hpwgzzp5vmb216a-pcre2-10.46/lib -L/nix/store/n2r7cb0l9w9wx02k2hpwgzzp5vmb216a-pcre2-10.46/lib -L/nix/store/93vg59k99hwa17z57vphd5ik6fiwmsh8-dbus-1.16.2-lib/lib -L/nix/store/93vg59k99hwa17z57vphd5ik6fiwmsh8-dbus-1.16.2-lib/lib -L/nix/store/rkfkkdgwz8y31hk76i4b9s59h5raya9n-libffi-3.5.2/lib -L/nix/store/rkfkkdgwz8y31hk76i4b9s59h5raya9n-libffi-3.5.2/lib -L/nix/store/dymb441kkml42b8405pg0xixl99298gl-gettext-1.0/lib -L/nix/store/dymb441kkml42b8405pg0xixl99298gl-gettext-1.0/lib -L/nix/store/vx2aqxs99ii6pkzndddnbrsqbc4jwpb6-glib-2.88.1/lib -L/nix/store/vx2aqxs99ii6pkzndddnbrsqbc4jwpb6-glib-2.88.1/lib -L/nix/store/s5n27jdfikq95618hl8x1mz9rnb9hsl8-systemd-minimal-libs-261/lib -L/nix/store/s5n27jdfikq95618hl8x1mz9rnb9hsl8-systemd-minimal-libs-261/lib -L/nix/store/j85hqiiwgldwzhzydp5cx36wh3dxqnjg-expat-2.8.2/lib -L/nix/store/j85hqiiwgldwzhzydp5cx36wh3dxqnjg-expat-2.8.2/lib -L/nix/store/g71zvvjz6h8rf7cz8z8v7j8ijw25s6km-fontconfig-2.18.1-lib/lib -L/nix/store/g71zvvjz6h8rf7cz8z8v7j8ijw25s6km-fontconfig-2.18.1-lib/lib -L/nix/store/i7j9cxklwxjm54qx1y2s172bz4irqfbh-libdrm-2.4.134/lib -L/nix/store/i7j9cxklwxjm54qx1y2s172bz4irqfbh-libdrm-2.4.134/lib -L/nix/store/arpk7prynk6iqwbh0204k878nv1ypyg2-libx11-1.8.13/lib -L/nix/store/arpk7prynk6iqwbh0204k878nv1ypyg2-libx11-1.8.13/lib -L/nix/store/saa2pa0w6alzxg9bzvfvvw7fjny51i1x-libxfixes-6.0.2/lib -L/nix/store/saa2pa0w6alzxg9bzvfvvw7fjny51i1x-libxfixes-6.0.2/lib -L/nix/store/msfrj5vvllf79hnkqki8gb1j9w6xzi78-libxcomposite-0.4.7/lib -L/nix/store/msfrj5vvllf79hnkqki8gb1j9w6xzi78-libxcomposite-0.4.7/lib -L/nix/store/4shkpw9q0f12z737zjvh89246zszkiq8-libxau-1.0.12/lib -L/nix/store/4shkpw9q0f12z737zjvh89246zszkiq8-libxau-1.0.12/lib -L/nix/store/3lhr3884dxnfks82vzbpsg60yfq64d5p-libxext-1.3.7/lib -L/nix/store/3lhr3884dxnfks82vzbpsg60yfq64d5p-libxext-1.3.7/lib -L/nix/store/xfpyv9rxq0bx44kpgd1hh3a02z3rn734-libxi-1.8.3/lib -L/nix/store/xfpyv9rxq0bx44kpgd1hh3a02z3rn734-libxi-1.8.3/lib -L/nix/store/2d66s80gf82kkyy6kdh5x3qkmazwjzb4-libxrender-0.9.12/lib -L/nix/store/2d66s80gf82kkyy6kdh5x3qkmazwjzb4-libxrender-0.9.12/lib -L/nix/store/zyvz6mkqf6iihqr5yfvmfr2inafxdlq4-libxcb-1.17.0/lib -L/nix/store/zyvz6mkqf6iihqr5yfvmfr2inafxdlq4-libxcb-1.17.0/lib -L/nix/store/xg73b708qsrdvb82vdwvir097p9w7vr3-libxkbcommon-1.13.2/lib -L/nix/store/xg73b708qsrdvb82vdwvir097p9w7vr3-libxkbcommon-1.13.2/lib -L/nix/store/6qlqk7a8w96xk2mlmpv62ap0a4ngfykm-libxcb-util-0.4.1/lib -L/nix/store/6qlqk7a8w96xk2mlmpv62ap0a4ngfykm-libxcb-util-0.4.1/lib -L/nix/store/rx35ariba4ys5ag2i425wanhap01y87x-libxcb-image-0.4.1/lib -L/nix/store/rx35ariba4ys5ag2i425wanhap01y87x-libxcb-image-0.4.1/lib -L/nix/store/3aplawghkywd394wwam4h0in8y80hw4p-libxcb-keysyms-0.4.1/lib -L/nix/store/3aplawghkywd394wwam4h0in8y80hw4p-libxcb-keysyms-0.4.1/lib -L/nix/store/nq2696n10z28vjcj92jpdjiyybdywy7n-libxcb-render-util-0.3.10/lib -L/nix/store/nq2696n10z28vjcj92jpdjiyybdywy7n-libxcb-render-util-0.3.10/lib -L/nix/store/zbsrnkr626v86a4z2mlslk5zpzggv3qi-libxcb-wm-0.4.2/lib -L/nix/store/zbsrnkr626v86a4z2mlslk5zpzggv3qi-libxcb-wm-0.4.2/lib -L/nix/store/adas3ix7v8zry5i1nqagc2j76y0ka7rx-libglvnd-1.7.0/lib -L/nix/store/adas3ix7v8zry5i1nqagc2j76y0ka7rx-libglvnd-1.7.0/lib -L/nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib -L/nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib -L/nix/store/5gb8kkjbl408ifhlk99kmnx13ra41120-qtsvg-5.15.19/lib -L/nix/store/5gb8kkjbl408ifhlk99kmnx13ra41120-qtsvg-5.15.19/lib -L/nix/store/16rb6lwc5w8dqbdzplyqy6p2chqg9p3s-qtdeclarative-5.15.19/lib -L/nix/store/16rb6lwc5w8dqbdzplyqy6p2chqg9p3s-qtdeclarative-5.15.19/lib -L/nix/store/6cqijh7apck0h7b889zfd59jpsa11mj7-qtwayland-5.15.19/lib -L/nix/store/6cqijh7apck0h7b889zfd59jpsa11mj7-qtwayland-5.15.19/lib -L/nix/store/n8rkxsazccpbqka5w51d4a850nl4fvc0-at-spi2-core-2.60.4/lib -L/nix/store/n8rkxsazccpbqka5w51d4a850nl4fvc0-at-spi2-core-2.60.4/lib -L/nix/store/6cb7wx69cn0wislifq716mgm4dl9gq82-pixman-0.46.4/lib -L/nix/store/6cb7wx69cn0wislifq716mgm4dl9gq82-pixman-0.46.4/lib -L/nix/store/ndsghg0fsahw01qjgyazcvhgxgywp9nl-cairo-1.18.4/lib -L/nix/store/ndsghg0fsahw01qjgyazcvhgxgywp9nl-cairo-1.18.4/lib -L/nix/store/sy2s2bx8cc155mblr31hcbcc2k8nh1pl-fribidi-1.0.16/lib -L/nix/store/sy2s2bx8cc155mblr31hcbcc2k8nh1pl-fribidi-1.0.16/lib -L/nix/store/qv6q79r6jwpzi6qm178ifdckavbpq9dq-zstd-1.5.7/lib -L/nix/store/qv6q79r6jwpzi6qm178ifdckavbpq9dq-zstd-1.5.7/lib -L/nix/store/zgpjwny2lj1xzvb48ssx9g7g5p8bngvf-libdeflate-1.25/lib -L/nix/store/zgpjwny2lj1xzvb48ssx9g7g5p8bngvf-libdeflate-1.25/lib -L/nix/store/q7fhx54vz7hs8yr9jph2q8qq8pbg9crz-xz-5.8.3/lib -L/nix/store/q7fhx54vz7hs8yr9jph2q8qq8pbg9crz-xz-5.8.3/lib -L/nix/store/0n517hiwwwja7dmaz536f6rdanfs0gdc-libwebp-1.6.0/lib -L/nix/store/0n517hiwwwja7dmaz536f6rdanfs0gdc-libwebp-1.6.0/lib -L/nix/store/jh4w8x8djc9hgiln92kp91b0pk71n5h9-lerc-4.1.0/lib -L/nix/store/jh4w8x8djc9hgiln92kp91b0pk71n5h9-lerc-4.1.0/lib -L/nix/store/bviwi9lin0hv2dnqhcc6d63cc91sgn2c-libtiff-4.7.1/lib -L/nix/store/bviwi9lin0hv2dnqhcc6d63cc91sgn2c-libtiff-4.7.1/lib -L/nix/store/qjhvmcbysvdvvrxc26bgz0b28jhikqs5-gdk-pixbuf-2.44.6/lib -L/nix/store/qjhvmcbysvdvvrxc26bgz0b28jhikqs5-gdk-pixbuf-2.44.6/lib -L/nix/store/wms4868xa78il56lmd87shiyahdvv39m-libice-1.1.2/lib -L/nix/store/wms4868xa78il56lmd87shiyahdvv39m-libice-1.1.2/lib -L/nix/store/z0a0jv900jhh66bp051zqcj10qqyyf8c-libsm-1.2.6/lib -L/nix/store/z0a0jv900jhh66bp051zqcj10qqyyf8c-libsm-1.2.6/lib -L/nix/store/ja3h2cmxcdwg03fbiycrabi1mksdz2g8-libxcursor-1.2.3/lib -L/nix/store/ja3h2cmxcdwg03fbiycrabi1mksdz2g8-libxcursor-1.2.3/lib -L/nix/store/pi7z4dpcgzm29hc6rak5dha7757paypf-libxdamage-1.1.7/lib -L/nix/store/pi7z4dpcgzm29hc6rak5dha7757paypf-libxdamage-1.1.7/lib -L/nix/store/cm72xvi6241dx43xs1cx5l8wzwhpjrb4-libxrandr-1.5.5/lib -L/nix/store/cm72xvi6241dx43xs1cx5l8wzwhpjrb4-libxrandr-1.5.5/lib -L/nix/store/63cfg8v0qaaqfhxc0nm1kldc0ddlv6a9-libxft-2.3.9/lib -L/nix/store/63cfg8v0qaaqfhxc0nm1kldc0ddlv6a9-libxft-2.3.9/lib -L/nix/store/5x3899zr68zkavkq8lcl539ny9mzr1ml-pango-1.57.1/lib -L/nix/store/5x3899zr68zkavkq8lcl539ny9mzr1ml-pango-1.57.1/lib -L/nix/store/b4r5xlxclsvy3z6fvvwf74vln5l1hw4y-wayland-1.25.0/lib -L/nix/store/b4r5xlxclsvy3z6fvvwf74vln5l1hw4y-wayland-1.25.0/lib -L/nix/store/1fdpddjd2qswwmdib3w4l21q6ldl58xj-libxinerama-1.1.6/lib -L/nix/store/1fdpddjd2qswwmdib3w4l21q6ldl58xj-libxinerama-1.1.6/lib -L/nix/store/sy8ark85hgjhhcr1ycgarf5w7ajw8jcc-gmp-with-cxx-6.3.0/lib -L/nix/store/sy8ark85hgjhhcr1ycgarf5w7ajw8jcc-gmp-with-cxx-6.3.0/lib -L/nix/store/xkq37i5382d249a74s1bdsh5hk4kp5yf-cups-2.4.19-lib/lib -L/nix/store/xkq37i5382d249a74s1bdsh5hk4kp5yf-cups-2.4.19-lib/lib -L/nix/store/2s390ny0h0mk176dmqhy7x41rw6crlb0-gtk+3-3.24.52/lib -L/nix/store/2s390ny0h0mk176dmqhy7x41rw6crlb0-gtk+3-3.24.52/lib -L/nix/store/asams9pxmvyf0b1z604rckjlcwsqfjsz-librsvg-2.62.3/lib -L/nix/store/asams9pxmvyf0b1z604rckjlcwsqfjsz-librsvg-2.62.3/lib -L/nix/store/0ahrygiswkzmac7c3h7vlmhrzh72065z-ghostscript-with-X-10.07.1/lib -L/nix/store/0ahrygiswkzmac7c3h7vlmhrzh72065z-ghostscript-with-X-10.07.1/lib -L/nix/store/5l0r36qjyy1lnrfvkc6gvs8qb0dx6vmb-dconf-0.49.0-lib/lib -L/nix/store/5l0r36qjyy1lnrfvkc6gvs8qb0dx6vmb-dconf-0.49.0-lib/lib -L/nix/store/pjpi8kgl9advvnln4zv7b5fsd1273l28-catch2-3.15.0/lib -L/nix/store/pjpi8kgl9advvnln4zv7b5fsd1273l28-catch2-3.15.0/lib -L/nix/store/f0s7d3l50sggslnnwqv1xkjd2df0q7cl-clipper2-2.0.1/lib -L/nix/store/f0s7d3l50sggslnnwqv1xkjd2df0q7cl-clipper2-2.0.1/lib -L/nix/store/kzas1vl7damy8a7nwqp01k57p6kdhdi5-glm-1.0.3/lib -L/nix/store/kzas1vl7damy8a7nwqp01k57p6kdhdi5-glm-1.0.3/lib -L/nix/store/p09pr5fl4k0sanz576pj6w3pzzqs326x-onetbb-2022.3.0/lib -L/nix/store/p09pr5fl4k0sanz576pj6w3pzzqs326x-onetbb-2022.3.0/lib -L/nix/store/cnwiwy9551ml65v5l1bacc2kqixa4zlk-mimalloc-3.3.2/lib -L/nix/store/cnwiwy9551ml65v5l1bacc2kqixa4zlk-mimalloc-3.3.2/lib -L/nix/store/p1yr3wxw0qn3yly7fyaqj7n2yf3kdbyr-boost-1.89.0/lib -L/nix/store/p1yr3wxw0qn3yly7fyaqj7n2yf3kdbyr-boost-1.89.0/lib -L/nix/store/zmda0frhv13206zhxkdsq195bigimzjh-double-conversion-3.4.0/lib -L/nix/store/zmda0frhv13206zhxkdsq195bigimzjh-double-conversion-3.4.0/lib -L/nix/store/bg6h451nbbsz2mzp54wzbyjrl06v54yj-opencsg-1.8.2/lib -L/nix/store/bg6h451nbbsz2mzp54wzbyjrl06v54yj-opencsg-1.8.2/lib -L/nix/store/xiw2v37lj1v1p7r0q4k1272glm21wfz4-hidapi-0.15.0/lib -L/nix/store/xiw2v37lj1v1p7r0q4k1272glm21wfz4-hidapi-0.15.0/lib -L/nix/store/5law2qmj6jwjnlk0asjrdaw1lmhv8y7h-libzip-1.11.4/lib -L/nix/store/5law2qmj6jwjnlk0asjrdaw1lmhv8y7h-libzip-1.11.4/lib -L/nix/store/00gv8p1mf8pnxb1clrr9pqh92v794zrk-lib3mf-2.5.0/lib -L/nix/store/00gv8p1mf8pnxb1clrr9pqh92v794zrk-lib3mf-2.5.0/lib -L/nix/store/ffxmjx36q580y2607xvgsvhyld6h7r3r-libspnav-1.2/lib -L/nix/store/ffxmjx36q580y2607xvgsvhyld6h7r3r-libspnav-1.2/lib -L/nix/store/irbx6rh36hj4pwsfxfrb2vyxfr9h67wp-manifold-3.5.2/lib -L/nix/store/irbx6rh36hj4pwsfxfrb2vyxfr9h67wp-manifold-3.5.2/lib -L/nix/store/bdvnvbidl34l6pvng6587m6axbzwz9hi-mpfr-4.2.2/lib -L/nix/store/bdvnvbidl34l6pvng6587m6axbzwz9hi-mpfr-4.2.2/lib -L/nix/store/3wcknbh4zd7jnlyywgbvp3cy91k8ckx1-qscintilla-qt5-2.14.1/lib -L/nix/store/3wcknbh4zd7jnlyywgbvp3cy91k8ckx1-qscintilla-qt5-2.14.1/lib -L/nix/store/cfpbzj19r1x92yhv3n9lghmvia95m3bi-qtmultimedia-5.15.19/lib -L/nix/store/cfpbzj19r1x92yhv3n9lghmvia95m3bi-qtmultimedia-5.15.19/lib -L/nix/store/fgbrpz911jb9pxw0ys4cp5cv2rr7yh6p-libxdmcp-1.1.5/lib -L/nix/store/fgbrpz911jb9pxw0ys4cp5cv2rr7yh6p-libxdmcp-1.1.5/lib -L/nix/store/441b6bi8vw66km9rg07inj2nfmlnxpq1-glu-9.0.3/lib -L/nix/store/441b6bi8vw66km9rg07inj2nfmlnxpq1-glu-9.0.3/lib -L/nix/store/jyqidd4sdxwhlmc8bvr8qdsw6igd4a4n-python3-3.14.6-env/lib -L/nix/store/jyqidd4sdxwhlmc8bvr8qdsw6igd4a4n-python3-3.14.6-env/lib -L/nix/store/cnlr9nvdkjmrzz6pwv73lf8p8p72mwdl-bison-3.8.2/lib -L/nix/store/cnlr9nvdkjmrzz6pwv73lf8p8p72mwdl-bison-3.8.2/lib -L/nix/store/y3baf247w0620hii9sbadc7cqkzf2mcp-flex-2.6.4/lib -L/nix/store/y3baf247w0620hii9sbadc7cqkzf2mcp-flex-2.6.4/lib -L/nix/store/xdj75qn68sq2sba1w3dbmhi7xkzqhaw7-libxml2-2.15.3/lib -L/nix/store/xdj75qn68sq2sba1w3dbmhi7xkzqhaw7-libxml2-2.15.3/lib -L/nix/store/83888ahq5wnfc2bd6rs2hnckbhgjwwwy-libxslt-1.1.45/lib -L/nix/store/83888ahq5wnfc2bd6rs2hnckbhgjwwwy-libxslt-1.1.45/lib -L/nix/store/1p2gjq4x396yj65rig8fyzhrdza0psd6-openssl-3.6.3/lib -L/nix/store/1p2gjq4x396yj65rig8fyzhrdza0psd6-openssl-3.6.3/lib -L/nix/store/ys77wd39wlgzrwqz9gfw1c45bc1mmklh-sqlite-3.53.1/lib -L/nix/store/ys77wd39wlgzrwqz9gfw1c45bc1mmklh-sqlite-3.53.1/lib -L/nix/store/b2swxfi8srrbsafvh9iyyhd26mz9giwf-zlib-1.3.2/lib -L/nix/store/b2swxfi8srrbsafvh9iyyhd26mz9giwf-zlib-1.3.2/lib -L/nix/store/d6fbn1dgh5kq7sl8ydqp2kghj0gx63hb-bzip2-1.0.8/lib -L/nix/store/d6fbn1dgh5kq7sl8ydqp2kghj0gx63hb-bzip2-1.0.8/lib -L/nix/store/ysap8hrzgxnrk1dbhp7sijk244hvlq3h-brotli-1.2.0-lib/lib -L/nix/store/ysap8hrzgxnrk1dbhp7sijk244hvlq3h-brotli-1.2.0-lib/lib -L/nix/store/p2qkymfwxislcs4dfsw1hl8pia59q8pz-libpng-apng-1.6.58/lib -L/nix/store/p2qkymfwxislcs4dfsw1hl8pia59q8pz-libpng-apng-1.6.58/lib -L/nix/store/09gac8c1amws12ysg2d8lbhd6ya0rwwa-freetype-2.14.3/lib -L/nix/store/09gac8c1amws12ysg2d8lbhd6ya0rwwa-freetype-2.14.3/lib -L/nix/store/v1ichmdzxbjfxq484gq5im2b8j9p3i9k-graphite2-1.3.15/lib -L/nix/store/v1ichmdzxbjfxq484gq5im2b8j9p3i9k-graphite2-1.3.15/lib -L/nix/store/sqnii8dl55xsjyyp11z8yj8kn4m98arv-harfbuzz-13.2.1/lib -L/nix/store/sqnii8dl55xsjyyp11z8yj8kn4m98arv-harfbuzz-13.2.1/lib -L/nix/store/x3fjniif504vhp099s91jl733kidr32f-icu4c-76.1/lib -L/nix/store/x3fjniif504vhp099s91jl733kidr32f-icu4c-76.1/lib -L/nix/store/2my7dfwg31bziws1ck2sqrwbj05nbdn1-libjpeg-turbo-3.1.4.1/lib -L/nix/store/2my7dfwg31bziws1ck2sqrwbj05nbdn1-libjpeg-turbo-3.1.4.1/lib -L/nix/store/n2r7cb0l9w9wx02k2hpwgzzp5vmb216a-pcre2-10.46/lib -L/nix/store/n2r7cb0l9w9wx02k2hpwgzzp5vmb216a-pcre2-10.46/lib -L/nix/store/93vg59k99hwa17z57vphd5ik6fiwmsh8-dbus-1.16.2-lib/lib -L/nix/store/93vg59k99hwa17z57vphd5ik6fiwmsh8-dbus-1.16.2-lib/lib -L/nix/store/rkfkkdgwz8y31hk76i4b9s59h5raya9n-libffi-3.5.2/lib -L/nix/store/rkfkkdgwz8y31hk76i4b9s59h5raya9n-libffi-3.5.2/lib -L/nix/store/dymb441kkml42b8405pg0xixl99298gl-gettext-1.0/lib -L/nix/store/dymb441kkml42b8405pg0xixl99298gl-gettext-1.0/lib -L/nix/store/vx2aqxs99ii6pkzndddnbrsqbc4jwpb6-glib-2.88.1/lib -L/nix/store/vx2aqxs99ii6pkzndddnbrsqbc4jwpb6-glib-2.88.1/lib -L/nix/store/s5n27jdfikq95618hl8x1mz9rnb9hsl8-systemd-minimal-libs-261/lib -L/nix/store/s5n27jdfikq95618hl8x1mz9rnb9hsl8-systemd-minimal-libs-261/lib -L/nix/store/j85hqiiwgldwzhzydp5cx36wh3dxqnjg-expat-2.8.2/lib -L/nix/store/j85hqiiwgldwzhzydp5cx36wh3dxqnjg-expat-2.8.2/lib -L/nix/store/g71zvvjz6h8rf7cz8z8v7j8ijw25s6km-fontconfig-2.18.1-lib/lib -L/nix/store/g71zvvjz6h8rf7cz8z8v7j8ijw25s6km-fontconfig-2.18.1-lib/lib -L/nix/store/i7j9cxklwxjm54qx1y2s172bz4irqfbh-libdrm-2.4.134/lib -L/nix/store/i7j9cxklwxjm54qx1y2s172bz4irqfbh-libdrm-2.4.134/lib -L/nix/store/arpk7prynk6iqwbh0204k878nv1ypyg2-libx11-1.8.13/lib -L/nix/store/arpk7prynk6iqwbh0204k878nv1ypyg2-libx11-1.8.13/lib -L/nix/store/saa2pa0w6alzxg9bzvfvvw7fjny51i1x-libxfixes-6.0.2/lib -L/nix/store/saa2pa0w6alzxg9bzvfvvw7fjny51i1x-libxfixes-6.0.2/lib -L/nix/store/msfrj5vvllf79hnkqki8gb1j9w6xzi78-libxcomposite-0.4.7/lib -L/nix/store/msfrj5vvllf79hnkqki8gb1j9w6xzi78-libxcomposite-0.4.7/lib -L/nix/store/4shkpw9q0f12z737zjvh89246zszkiq8-libxau-1.0.12/lib -L/nix/store/4shkpw9q0f12z737zjvh89246zszkiq8-libxau-1.0.12/lib -L/nix/store/3lhr3884dxnfks82vzbpsg60yfq64d5p-libxext-1.3.7/lib -L/nix/store/3lhr3884dxnfks82vzbpsg60yfq64d5p-libxext-1.3.7/lib -L/nix/store/xfpyv9rxq0bx44kpgd1hh3a02z3rn734-libxi-1.8.3/lib -L/nix/store/xfpyv9rxq0bx44kpgd1hh3a02z3rn734-libxi-1.8.3/lib -L/nix/store/2d66s80gf82kkyy6kdh5x3qkmazwjzb4-libxrender-0.9.12/lib -L/nix/store/2d66s80gf82kkyy6kdh5x3qkmazwjzb4-libxrender-0.9.12/lib -L/nix/store/zyvz6mkqf6iihqr5yfvmfr2inafxdlq4-libxcb-1.17.0/lib -L/nix/store/zyvz6mkqf6iihqr5yfvmfr2inafxdlq4-libxcb-1.17.0/lib -L/nix/store/xg73b708qsrdvb82vdwvir097p9w7vr3-libxkbcommon-1.13.2/lib -L/nix/store/xg73b708qsrdvb82vdwvir097p9w7vr3-libxkbcommon-1.13.2/lib -L/nix/store/6qlqk7a8w96xk2mlmpv62ap0a4ngfykm-libxcb-util-0.4.1/lib -L/nix/store/6qlqk7a8w96xk2mlmpv62ap0a4ngfykm-libxcb-util-0.4.1/lib -L/nix/store/rx35ariba4ys5ag2i425wanhap01y87x-libxcb-image-0.4.1/lib -L/nix/store/rx35ariba4ys5ag2i425wanhap01y87x-libxcb-image-0.4.1/lib -L/nix/store/3aplawghkywd394wwam4h0in8y80hw4p-libxcb-keysyms-0.4.1/lib -L/nix/store/3aplawghkywd394wwam4h0in8y80hw4p-libxcb-keysyms-0.4.1/lib -L/nix/store/nq2696n10z28vjcj92jpdjiyybdywy7n-libxcb-render-util-0.3.10/lib -L/nix/store/nq2696n10z28vjcj92jpdjiyybdywy7n-libxcb-render-util-0.3.10/lib -L/nix/store/zbsrnkr626v86a4z2mlslk5zpzggv3qi-libxcb-wm-0.4.2/lib -L/nix/store/zbsrnkr626v86a4z2mlslk5zpzggv3qi-libxcb-wm-0.4.2/lib -L/nix/store/adas3ix7v8zry5i1nqagc2j76y0ka7rx-libglvnd-1.7.0/lib -L/nix/store/adas3ix7v8zry5i1nqagc2j76y0ka7rx-libglvnd-1.7.0/lib -L/nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib -L/nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib -L/nix/store/5gb8kkjbl408ifhlk99kmnx13ra41120-qtsvg-5.15.19/lib -L/nix/store/5gb8kkjbl408ifhlk99kmnx13ra41120-qtsvg-5.15.19/lib -L/nix/store/16rb6lwc5w8dqbdzplyqy6p2chqg9p3s-qtdeclarative-5.15.19/lib -L/nix/store/16rb6lwc5w8dqbdzplyqy6p2chqg9p3s-qtdeclarative-5.15.19/lib -L/nix/store/6cqijh7apck0h7b889zfd59jpsa11mj7-qtwayland-5.15.19/lib -L/nix/store/6cqijh7apck0h7b889zfd59jpsa11mj7-qtwayland-5.15.19/lib -L/nix/store/n8rkxsazccpbqka5w51d4a850nl4fvc0-at-spi2-core-2.60.4/lib -L/nix/store/n8rkxsazccpbqka5w51d4a850nl4fvc0-at-spi2-core-2.60.4/lib -L/nix/store/6cb7wx69cn0wislifq716mgm4dl9gq82-pixman-0.46.4/lib -L/nix/store/6cb7wx69cn0wislifq716mgm4dl9gq82-pixman-0.46.4/lib -L/nix/store/ndsghg0fsahw01qjgyazcvhgxgywp9nl-cairo-1.18.4/lib -L/nix/store/ndsghg0fsahw01qjgyazcvhgxgywp9nl-cairo-1.18.4/lib -L/nix/store/sy2s2bx8cc155mblr31hcbcc2k8nh1pl-fribidi-1.0.16/lib -L/nix/store/sy2s2bx8cc155mblr31hcbcc2k8nh1pl-fribidi-1.0.16/lib -L/nix/store/qv6q79r6jwpzi6qm178ifdckavbpq9dq-zstd-1.5.7/lib -L/nix/store/qv6q79r6jwpzi6qm178ifdckavbpq9dq-zstd-1.5.7/lib -L/nix/store/zgpjwny2lj1xzvb48ssx9g7g5p8bngvf-libdeflate-1.25/lib -L/nix/store/zgpjwny2lj1xzvb48ssx9g7g5p8bngvf-libdeflate-1.25/lib -L/nix/store/q7fhx54vz7hs8yr9jph2q8qq8pbg9crz-xz-5.8.3/lib -L/nix/store/q7fhx54vz7hs8yr9jph2q8qq8pbg9crz-xz-5.8.3/lib -L/nix/store/0n517hiwwwja7dmaz536f6rdanfs0gdc-libwebp-1.6.0/lib -L/nix/store/0n517hiwwwja7dmaz536f6rdanfs0gdc-libwebp-1.6.0/lib -L/nix/store/jh4w8x8djc9hgiln92kp91b0pk71n5h9-lerc-4.1.0/lib -L/nix/store/jh4w8x8djc9hgiln92kp91b0pk71n5h9-lerc-4.1.0/lib -L/nix/store/bviwi9lin0hv2dnqhcc6d63cc91sgn2c-libtiff-4.7.1/lib -L/nix/store/bviwi9lin0hv2dnqhcc6d63cc91sgn2c-libtiff-4.7.1/lib -L/nix/store/qjhvmcbysvdvvrxc26bgz0b28jhikqs5-gdk-pixbuf-2.44.6/lib -L/nix/store/qjhvmcbysvdvvrxc26bgz0b28jhikqs5-gdk-pixbuf-2.44.6/lib -L/nix/store/wms4868xa78il56lmd87shiyahdvv39m-libice-1.1.2/lib -L/nix/store/wms4868xa78il56lmd87shiyahdvv39m-libice-1.1.2/lib -L/nix/store/z0a0jv900jhh66bp051zqcj10qqyyf8c-libsm-1.2.6/lib -L/nix/store/z0a0jv900jhh66bp051zqcj10qqyyf8c-libsm-1.2.6/lib -L/nix/store/ja3h2cmxcdwg03fbiycrabi1mksdz2g8-libxcursor-1.2.3/lib -L/nix/store/ja3h2cmxcdwg03fbiycrabi1mksdz2g8-libxcursor-1.2.3/lib -L/nix/store/pi7z4dpcgzm29hc6rak5dha7757paypf-libxdamage-1.1.7/lib -L/nix/store/pi7z4dpcgzm29hc6rak5dha7757paypf-libxdamage-1.1.7/lib -L/nix/store/cm72xvi6241dx43xs1cx5l8wzwhpjrb4-libxrandr-1.5.5/lib -L/nix/store/cm72xvi6241dx43xs1cx5l8wzwhpjrb4-libxrandr-1.5.5/lib -L/nix/store/63cfg8v0qaaqfhxc0nm1kldc0ddlv6a9-libxft-2.3.9/lib -L/nix/store/63cfg8v0qaaqfhxc0nm1kldc0ddlv6a9-libxft-2.3.9/lib -L/nix/store/5x3899zr68zkavkq8lcl539ny9mzr1ml-pango-1.57.1/lib -L/nix/store/5x3899zr68zkavkq8lcl539ny9mzr1ml-pango-1.57.1/lib -L/nix/store/b4r5xlxclsvy3z6fvvwf74vln5l1hw4y-wayland-1.25.0/lib -L/nix/store/b4r5xlxclsvy3z6fvvwf74vln5l1hw4y-wayland-1.25.0/lib -L/nix/store/1fdpddjd2qswwmdib3w4l21q6ldl58xj-libxinerama-1.1.6/lib -L/nix/store/1fdpddjd2qswwmdib3w4l21q6ldl58xj-libxinerama-1.1.6/lib -L/nix/store/sy8ark85hgjhhcr1ycgarf5w7ajw8jcc-gmp-with-cxx-6.3.0/lib -L/nix/store/sy8ark85hgjhhcr1ycgarf5w7ajw8jcc-gmp-with-cxx-6.3.0/lib -L/nix/store/xkq37i5382d249a74s1bdsh5hk4kp5yf-cups-2.4.19-lib/lib -L/nix/store/xkq37i5382d249a74s1bdsh5hk4kp5yf-cups-2.4.19-lib/lib -L/nix/store/2s390ny0h0mk176dmqhy7x41rw6crlb0-gtk+3-3.24.52/lib -L/nix/store/2s390ny0h0mk176dmqhy7x41rw6crlb0-gtk+3-3.24.52/lib -L/nix/store/asams9pxmvyf0b1z604rckjlcwsqfjsz-librsvg-2.62.3/lib -L/nix/store/asams9pxmvyf0b1z604rckjlcwsqfjsz-librsvg-2.62.3/lib -L/nix/store/0ahrygiswkzmac7c3h7vlmhrzh72065z-ghostscript-with-X-10.07.1/lib -L/nix/store/0ahrygiswkzmac7c3h7vlmhrzh72065z-ghostscript-with-X-10.07.1/lib -L/nix/store/5l0r36qjyy1lnrfvkc6gvs8qb0dx6vmb-dconf-0.49.0-lib/lib -L/nix/store/5l0r36qjyy1lnrfvkc6gvs8qb0dx6vmb-dconf-0.49.0-lib/lib -L/nix/store/pjpi8kgl9advvnln4zv7b5fsd1273l28-catch2-3.15.0/lib -L/nix/store/pjpi8kgl9advvnln4zv7b5fsd1273l28-catch2-3.15.0/lib -L/nix/store/f0s7d3l50sggslnnwqv1xkjd2df0q7cl-clipper2-2.0.1/lib -L/nix/store/f0s7d3l50sggslnnwqv1xkjd2df0q7cl-clipper2-2.0.1/lib -L/nix/store/kzas1vl7damy8a7nwqp01k57p6kdhdi5-glm-1.0.3/lib -L/nix/store/kzas1vl7damy8a7nwqp01k57p6kdhdi5-glm-1.0.3/lib -L/nix/store/p09pr5fl4k0sanz576pj6w3pzzqs326x-onetbb-2022.3.0/lib -L/nix/store/p09pr5fl4k0sanz576pj6w3pzzqs326x-onetbb-2022.3.0/lib -L/nix/store/cnwiwy9551ml65v5l1bacc2kqixa4zlk-mimalloc-3.3.2/lib -L/nix/store/cnwiwy9551ml65v5l1bacc2kqixa4zlk-mimalloc-3.3.2/lib -L/nix/store/p1yr3wxw0qn3yly7fyaqj7n2yf3kdbyr-boost-1.89.0/lib -L/nix/store/p1yr3wxw0qn3yly7fyaqj7n2yf3kdbyr-boost-1.89.0/lib -L/nix/store/zmda0frhv13206zhxkdsq195bigimzjh-double-conversion-3.4.0/lib -L/nix/store/zmda0frhv13206zhxkdsq195bigimzjh-double-conversion-3.4.0/lib -L/nix/store/bg6h451nbbsz2mzp54wzbyjrl06v54yj-opencsg-1.8.2/lib -L/nix/store/bg6h451nbbsz2mzp54wzbyjrl06v54yj-opencsg-1.8.2/lib -L/nix/store/xiw2v37lj1v1p7r0q4k1272glm21wfz4-hidapi-0.15.0/lib -L/nix/store/xiw2v37lj1v1p7r0q4k1272glm21wfz4-hidapi-0.15.0/lib -L/nix/store/5law2qmj6jwjnlk0asjrdaw1lmhv8y7h-libzip-1.11.4/lib -L/nix/store/5law2qmj6jwjnlk0asjrdaw1lmhv8y7h-libzip-1.11.4/lib -L/nix/store/00gv8p1mf8pnxb1clrr9pqh92v794zrk-lib3mf-2.5.0/lib -L/nix/store/00gv8p1mf8pnxb1clrr9pqh92v794zrk-lib3mf-2.5.0/lib -L/nix/store/ffxmjx36q580y2607xvgsvhyld6h7r3r-libspnav-1.2/lib -L/nix/store/ffxmjx36q580y2607xvgsvhyld6h7r3r-libspnav-1.2/lib -L/nix/store/irbx6rh36hj4pwsfxfrb2vyxfr9h67wp-manifold-3.5.2/lib -L/nix/store/irbx6rh36hj4pwsfxfrb2vyxfr9h67wp-manifold-3.5.2/lib -L/nix/store/bdvnvbidl34l6pvng6587m6axbzwz9hi-mpfr-4.2.2/lib -L/nix/store/bdvnvbidl34l6pvng6587m6axbzwz9hi-mpfr-4.2.2/lib -L/nix/store/3wcknbh4zd7jnlyywgbvp3cy91k8ckx1-qscintilla-qt5-2.14.1/lib -L/nix/store/3wcknbh4zd7jnlyywgbvp3cy91k8ckx1-qscintilla-qt5-2.14.1/lib -L/nix/store/cfpbzj19r1x92yhv3n9lghmvia95m3bi-qtmultimedia-5.15.19/lib -L/nix/store/cfpbzj19r1x92yhv3n9lghmvia95m3bi-qtmultimedia-5.15.19/lib -L/nix/store/fgbrpz911jb9pxw0ys4cp5cv2rr7yh6p-libxdmcp-1.1.5/lib -L/nix/store/fgbrpz911jb9pxw0ys4cp5cv2rr7yh6p-libxdmcp-1.1.5/lib -L/nix/store/441b6bi8vw66km9rg07inj2nfmlnxpq1-glu-9.0.3/lib -L/nix/store/441b6bi8vw66km9rg07inj2nfmlnxpq1-glu-9.0.3/lib -L/nix/store/ias8xacs1h3jy7xgwi2awvim61k2ji6c-glibc-2.42-67/lib -L/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0 -L/nix/store/8lahnh9pn3lrrnhax5nk7ibvjcbjmnkm-gcc-15.2.0-lib/lib -L/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0//lib -L/nix/store/wlj7fzgbchbxhd6hplwm2dwl15gizcn5-gcc-15.2.0-libgcc/lib -L/nix/store/972k9fgbydiyaxz2fi7wyx65s7gkf27n-clang-21.1.8-lib/lib -L/nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0 -plugin-opt=mcpu=x86-64 -plugin-opt=O3 -plugin-opt=thinlto -plugin-opt=-enable-tlsdesc -dynamic-linker=/nix/store/ias8xacs1h3jy7xgwi2awvim61k2ji6c-glibc-2.42-67/lib/ld-linux-x86-64.so.2 --dependency-file=CMakeFiles/OpenSCADExe.dir/link.d CMakeFiles/OpenSCADExe.dir/src/main_wrapper.cc.o libopenscadinternal.a libsvg.a /nix/store/cnwiwy9551ml65v5l1bacc2kqixa4zlk-mimalloc-3.3.2/lib/libmimalloc.so.3.3 /nix/store/p1yr3wxw0qn3yly7fyaqj7n2yf3kdbyr-boost-1.89.0/lib/libboost_regex.so.1.89.0 /nix/store/p1yr3wxw0qn3yly7fyaqj7n2yf3kdbyr-boost-1.89.0/lib/libboost_program_options.so.1.89.0 /nix/store/sqnii8dl55xsjyyp11z8yj8kn4m98arv-harfbuzz-13.2.1/lib/libharfbuzz.so /nix/store/g71zvvjz6h8rf7cz8z8v7j8ijw25s6km-fontconfig-2.18.1-lib/lib/libfontconfig.so /nix/store/vx2aqxs99ii6pkzndddnbrsqbc4jwpb6-glib-2.88.1/lib/libglib-2.0.so /nix/store/zmda0frhv13206zhxkdsq195bigimzjh-double-conversion-3.4.0/lib/libdouble-conversion.so /nix/store/bg6h451nbbsz2mzp54wzbyjrl06v54yj-opencsg-1.8.2/lib/libopencsg.so /nix/store/adas3ix7v8zry5i1nqagc2j76y0ka7rx-libglvnd-1.7.0/lib/libOpenGL.so /nix/store/adas3ix7v8zry5i1nqagc2j76y0ka7rx-libglvnd-1.7.0/lib/libGLX.so /nix/store/441b6bi8vw66km9rg07inj2nfmlnxpq1-glu-9.0.3/lib/libGLU.so /nix/store/sy8ark85hgjhhcr1ycgarf5w7ajw8jcc-gmp-with-cxx-6.3.0/lib/libgmpxx.so /nix/store/bdvnvbidl34l6pvng6587m6axbzwz9hi-mpfr-4.2.2/lib/libmpfr.so /nix/store/sy8ark85hgjhhcr1ycgarf5w7ajw8jcc-gmp-with-cxx-6.3.0/lib/libgmp.so /nix/store/00gv8p1mf8pnxb1clrr9pqh92v794zrk-lib3mf-2.5.0/lib/lib3mf.so -ldl /nix/store/5law2qmj6jwjnlk0asjrdaw1lmhv8y7h-libzip-1.11.4/lib/libzip.so /nix/store/xiw2v37lj1v1p7r0q4k1272glm21wfz4-hidapi-0.15.0/lib/libhidapi-libusb.so /nix/store/ffxmjx36q580y2607xvgsvhyld6h7r3r-libspnav-1.2/lib/libspnav.so -lcairo /nix/store/09gac8c1amws12ysg2d8lbhd6ya0rwwa-freetype-2.14.3/lib/libfreetype.so -ldl /nix/store/5law2qmj6jwjnlk0asjrdaw1lmhv8y7h-libzip-1.11.4/lib/libzip.so /nix/store/xiw2v37lj1v1p7r0q4k1272glm21wfz4-hidapi-0.15.0/lib/libhidapi-libusb.so /nix/store/ffxmjx36q580y2607xvgsvhyld6h7r3r-libspnav-1.2/lib/libspnav.so -lcairo /nix/store/09gac8c1amws12ysg2d8lbhd6ya0rwwa-freetype-2.14.3/lib/libfreetype.so /nix/store/adas3ix7v8zry5i1nqagc2j76y0ka7rx-libglvnd-1.7.0/lib/libEGL.so /nix/store/adas3ix7v8zry5i1nqagc2j76y0ka7rx-libglvnd-1.7.0/lib/libOpenGL.so /nix/store/arpk7prynk6iqwbh0204k878nv1ypyg2-libx11-1.8.13/lib/libX11.so /nix/store/irbx6rh36hj4pwsfxfrb2vyxfr9h67wp-manifold-3.5.2/lib/libmanifold.so.3.5.2 /nix/store/p09pr5fl4k0sanz576pj6w3pzzqs326x-onetbb-2022.3.0/lib/libtbb.so.12.17 /nix/store/cfpbzj19r1x92yhv3n9lghmvia95m3bi-qtmultimedia-5.15.19/lib/libQt5Multimedia.so.5.15.19 /nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib/libQt5OpenGL.so.5.15.19 /nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib/libQt5Concurrent.so.5.15.19 /nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib/libQt5Network.so.5.15.19 /nix/store/5gb8kkjbl408ifhlk99kmnx13ra41120-qtsvg-5.15.19/lib/libQt5Svg.so.5.15.19 /nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib/libQt5Widgets.so.5.15.19 /nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib/libQt5Gui.so.5.15.19 /nix/store/3wcknbh4zd7jnlyywgbvp3cy91k8ckx1-qscintilla-qt5-2.14.1/lib/libqscintilla2.so /nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib/libQt5DBus.so.5.15.19 /nix/store/wdcja72bjq2frwcqip8in06c0ki4a8aa-qtbase-5.15.19/lib/libQt5Core.so.5.15.19 /nix/store/xdj75qn68sq2sba1w3dbmhi7xkzqhaw7-libxml2-2.15.3/lib/libxml2.so /nix/store/f0s7d3l50sggslnnwqv1xkjd2df0q7cl-clipper2-2.0.1/lib/libClipper2.so.2.0.1 -lm -rpath /nix/store/qawiy8h76k186pfqa9vcy6i96mfw7k6k-openscad-unstable-2021.01-unstable-2026-02-25/lib -lstdc++ -lm -lgcc_s -lgcc -lc -lgcc_s -lgcc /nix/store/0axpqqmj1rcanmm2i8vzpd8xxwkmq2jf-gcc-15.2.0/lib/gcc/x86_64-unknown-linux-gnu/15.2.0/crtendS.o /nix/store/ias8xacs1h3jy7xgwi2awvim61k2ji6c-glibc-2.42-67/lib/crtn.o
ld.lld: error: openscad.lto.libopenscadinternal.a(openscad.cc.o at 31755504).o:(.debug_gdb_scripts): string is not null terminated
ld.lld: error: openscad.lto.libopenscadinternal.a(manifold-applyops.cc.o at 8714672).o:(.debug_gdb_scripts): string is not null terminated
ld.lld: error: openscad.lto.libopenscadinternal.a(roof_ss.cc.o at 57499456).o:(.debug_gdb_scripts): string is not null terminated
clang++: error: linker command failed with exit code 1 (use -v to see invocation)
ninja: build stopped: subcommand failed.
```
