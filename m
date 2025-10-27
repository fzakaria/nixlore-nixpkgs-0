From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] {python3packages.py,}meshlab: 2023.12 -> 2025.07 + use system dependencies , and update dependencies
Date: Mon, 27 Oct 2025 15:16:23 +0000
Message-ID: <445078.c3451822467@nixpkgs.nixlore.dev>
In-Reply-To: <445078@nixpkgs.nixlore.dev>
References: <445078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445078#issuecomment-3451822467
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445078`
Commit: [`69074dcbcc67aedc023d2b65f52f6ae00a4259f0`](https://github.com/NixOS/nixpkgs/commit/69074dcbcc67aedc023d2b65f52f6ae00a4259f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/69074dcbcc67aedc023d2b65f52f6ae00a4259f0..pull/445078/head))
Merge: [`e745632d8f1d4b8ed55af6e3fcf9d88d19d033a2`](https://github.com/NixOS/nixpkgs/commit/e745632d8f1d4b8ed55af6e3fcf9d88d19d033a2)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/18844171965

---
### `x86_64-linux`

  :x: 1 package failed to build:

- openscad-unstable

  :white_check_mark: 20 packages built:

- corto
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- levmar
- lib3mf
- lib3mf.dev
- libigl
- meshlab
- openbrf
- openmvs
- openscad
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- snis-unwrapped
- tinygltf
- vcg
- vclab-nexus
- vclab-nexus.bin
- wings

---

Error logs: `x86_64-linux`

openscad-unstable
<pre>[169/269] Building CXX object CMakeFiles/OpenSCAD.dir/src/io/imageutils-lodepng.cc.o
[170/269] Building CXX object CMakeFiles/OpenSCAD.dir/src/platform/PlatformUtils-posix.cc.o
[171/269] Building CXX object CMakeFiles/OpenSCAD.dir/src/glview/offscreen-old/OffscreenContextEGL.cc.o
[172/269] Building CXX object CMakeFiles/OpenSCAD.dir/src/io/import_3mf_v1.cc.o
FAILED: [code=1] CMakeFiles/OpenSCAD.dir/src/io/import_3mf_v1.cc.o
/nix/store/al7l1c2nwk9c9cicp3l7jfjxi1vilp93-clang-wrapper-21.1.2/bin/clang++ -DBOOST_DLL_USE_STD_FS -DBOOST_PROGRAM_OPTIONS_DYN_LINK -DBOOST_PROGRAM_OPTIONS_NO_LIB -DBOOST_REGEX_DYN_LINK -DBOOST_REGEX_NO_LIB -DBOOST_SYSTEM_DYN_LINK -DBOOST_SYSTEM_NO_LIB -DCGAL_DEBUG -DCGAL_USE_CORE=1 -DCGAL_USE_GMPXX -DCGAL_USE_GMPXX=1 -DCLIPPER2_MAX_DECIMAL_PRECISION=8 -DEIGEN_DONT_ALIGN -DENABLE_CAIRO -DENABLE_CGAL -DENABLE_DBUS -DENABLE_EGL -DENABLE_EXPERIMENTAL -DENABLE_GLX -DENABLE_HIDAPI -DENABLE_JOYSTICK -DENABLE_LIB3MF -DENABLE_LIBZIP -DENABLE_MANIFOLD -DENABLE_OPENCSG -DENABLE_SPNAV -DMI_LINK_SHARED -DOPENSCAD_DAY=4 -DOPENSCAD_MONTH=6 -DOPENSCAD_OS=\&quot;Unix\&quot; -DOPENSCAD_SHORTVERSION=\&quot;2025.06.04\&quot; -DOPENSCAD_SNAPSHOT -DOPENSCAD_VERSION=\&quot;2025.06.04\&quot; -DOPENSCAD_YEAR=2025 -DQT_CONCURRENT_LIB -DQT_CORE_LIB -DQT_DBUS_LIB -DQT_GUI_LIB -DQT_MULTIMEDIA_LIB -DQT_NETWORK_LIB -DQT_NO_DEBUG -DQT_OPENGL_LIB -DQT_SVG_LIB -DQT_WIDGETS_LIB -DSTACKSIZE=8388608 -DUNICODE -DUSE_GLAD -DUSE_MANIFOLD_TRIANGULATOR -DUSE_MIMALLOC -DUSE_QOPENGLWIDGET -D_REENTRANT -D_UNICODE -D_USE_MATH_DEFINES -I/build/source/build -I/build/source -I/build/source/build/OpenSCAD_autogen/include -I/build/source/src -I/build/source/src/ext -I/build/source/src/ext/lexertl/include -I/build/source/src/ext/libtess2/Include -isystem /nix/store/25gsdkl6dq9yh71j6m41b355a7rk4a4l-eigen-3.4.0-unstable-2022-05-19/include/eigen3 -isystem /nix/store/izaxd55idp7vqyxsw8kci0y4d12zbc7h-harfbuzz-12.1.0-dev/include/harfbuzz -isystem /nix/store/ly2cp9lbsbds7qkn04098svwc5m64yvv-glib-2.84.4-dev/include/glib-2.0 -isystem /nix/store/4z66ad4phbjkmkb8h0cyr6pls8q9l84a-glib-2.84.4/lib/glib-2.0/include -isystem /nix/store/104x1y8lq59bnmh71vcvym57grcdzc9b-freetype-2.13.3-dev/include/freetype2 -isystem /nix/store/1fjc9wjx9y47fzkjdjpjwcqcx45q2dyl-libxml2-2.15.0-dev/include/libxml2 -isystem /nix/store/4jqzvap58i2awkcrq47cb6v8vgc1bqwl-hidapi-0.15.0/include/hidapi -isystem /nix/store/qzl1rm9n79k7019r0mm5cxvgy5h28lfi-cairo-1.18.4-dev/include/cairo -isystem /nix/store/lswsxcdmlk1bw6427kw1744w6m8lc3xr-lib3mf-2.4.1-dev/lib/cmake/lib3mf/../../../include/lib3mf/Bindings/Cpp -isystem /nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtCore -isystem /nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/./mkspecs/linux-g++ -isystem /nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtWidgets -isystem /nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtGui -isystem /nix/store/6kw402mss7k50fadlym1ah72j5g2ip8v-qtmultimedia-5.15.17-dev/include/QtMultimedia -isystem /nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtNetwork -isystem /nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtOpenGL -isystem /nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtConcurrent -isystem /nix/store/cmhpc9hqf9ms589b5hplk7wksy9a13zs-qtsvg-5.15.17-dev/include/QtSvg -isystem /nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtDBus -O3 -DNDEBUG -std=c++17 -flto=thin -fPIE -DENABLE_TBB -DMANIFOLD_CROSS_SECTION -DMANIFOLD_PAR=1 -fPIC -MD -MT CMakeFiles/OpenSCAD.dir/src/io/import_3mf_v1.cc.o -MF CMakeFiles/OpenSCAD.dir/src/io/import_3mf_v1.cc.o.d -o CMakeFiles/OpenSCAD.dir/src/io/import_3mf_v1.cc.o -c /build/source/src/io/import_3mf_v1.cc
/build/source/src/io/import_3mf_v1.cc:36:10: fatal error: &#x27;Model/COM/NMR_DLLInterfaces.h&#x27; file not found
   36 | #include &lt;Model/COM/NMR_DLLInterfaces.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
[173/269] Building CXX object CMakeFiles/OpenSCAD.dir/src/io/export_3mf_v1.cc.o
FAILED: [code=1] CMakeFiles/OpenSCAD.dir/src/io/export_3mf_v1.cc.o
/nix/store/al7l1c2nwk9c9cicp3l7jfjxi1vilp93-clang-wrapper-21.1.2/bin/clang++ -DBOOST_DLL_USE_STD_FS -DBOOST_PROGRAM_OPTIONS_DYN_LINK -DBOOST_PROGRAM_OPTIONS_NO_LIB -DBOOST_REGEX_DYN_LINK -DBOOST_REGEX_NO_LIB -DBOOST_SYSTEM_DYN_LINK -DBOOST_SYSTEM_NO_LIB -DCGAL_DEBUG -DCGAL_USE_CORE=1 -DCGAL_USE_GMPXX -DCGAL_USE_GMPXX=1 -DCLIPPER2_MAX_DECIMAL_PRECISION=8 -DEIGEN_DONT_ALIGN -DENABLE_CAIRO -DENABLE_CGAL -DENABLE_DBUS -DENABLE_EGL -DENABLE_EXPERIMENTAL -DENABLE_GLX -DENABLE_HIDAPI -DENABLE_JOYSTICK -DENABLE_LIB3MF -DENABLE_LIBZIP -DENABLE_MANIFOLD -DENABLE_OPENCSG -DENABLE_SPNAV -DMI_LINK_SHARED -DOPENSCAD_DAY=4 -DOPENSCAD_MONTH=6 -DOPENSCAD_OS=\&quot;Unix\&quot; -DOPENSCAD_SHORTVERSION=\&quot;2025.06.04\&quot; -DOPENSCAD_SNAPSHOT -DOPENSCAD_VERSION=\&quot;2025.06.04\&quot; -DOPENSCAD_YEAR=2025 -DQT_CONCURRENT_LIB -DQT_CORE_LIB -DQT_DBUS_LIB -DQT_GUI_LIB -DQT_MULTIMEDIA_LIB -DQT_NETWORK_LIB -DQT_NO_DEBUG -DQT_OPENGL_LIB -DQT_SVG_LIB -DQT_WIDGETS_LIB -DSTACKSIZE=8388608 -DUNICODE -DUSE_GLAD -DUSE_MANIFOLD_TRIANGULATOR -DUSE_MIMALLOC -DUSE_QOPENGLWIDGET -D_REENTRANT -D_UNICODE -D_USE_MATH_DEFINES -I/build/source/build -I/build/source -I/build/source/build/OpenSCAD_autogen/include -I/build/source/src -I/build/source/src/ext -I/build/source/src/ext/lexertl/include -I/build/source/src/ext/libtess2/Include -isystem /nix/store/25gsdkl6dq9yh71j6m41b355a7rk4a4l-eigen-3.4.0-unstable-2022-05-19/include/eigen3 -isystem /nix/store/izaxd55idp7vqyxsw8kci0y4d12zbc7h-harfbuzz-12.1.0-dev/include/harfbuzz -isystem /nix/store/ly2cp9lbsbds7qkn04098svwc5m64yvv-glib-2.84.4-dev/include/glib-2.0 -isystem /nix/store/4z66ad4phbjkmkb8h0cyr6pls8q9l84a-glib-2.84.4/lib/glib-2.0/include -isystem /nix/store/104x1y8lq59bnmh71vcvym57grcdzc9b-freetype-2.13.3-dev/include/freetype2 -isystem /nix/store/1fjc9wjx9y47fzkjdjpjwcqcx45q2dyl-libxml2-2.15.0-dev/include/libxml2 -isystem /nix/store/4jqzvap58i2awkcrq47cb6v8vgc1bqwl-hidapi-0.15.0/include/hidapi -isystem /nix/store/qzl1rm9n79k7019r0mm5cxvgy5h28lfi-cairo-1.18.4-dev/include/cairo -isystem /nix/store/lswsxcdmlk1bw6427kw1744w6m8lc3xr-lib3mf-2.4.1-dev/lib/cmake/lib3mf/../../../include/lib3mf/Bindings/Cpp -isystem /nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtCore -isystem /nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/./mkspecs/linux-g++ -isystem /nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtWidgets -isystem /nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtGui -isystem /nix/store/6kw402mss7k50fadlym1ah72j5g2ip8v-qtmultimedia-5.15.17-dev/include/QtMultimedia -isystem /nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtNetwork -isystem /nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtOpenGL -isystem /nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtConcurrent -isystem /nix/store/cmhpc9hqf9ms589b5hplk7wksy9a13zs-qtsvg-5.15.17-dev/include/QtSvg -isystem /nix/store/sw2wg770fs685yiwbz051bn1bhnlrgfg-qtbase-5.15.17-dev/include/QtDBus -O3 -DNDEBUG -std=c++17 -flto=thin -fPIE -DENABLE_TBB -DMANIFOLD_CROSS_SECTION -DMANIFOLD_PAR=1 -fPIC -MD -MT CMakeFiles/OpenSCAD.dir/src/io/export_3mf_v1.cc.o -MF CMakeFiles/OpenSCAD.dir/src/io/export_3mf_v1.cc.o.d -o CMakeFiles/OpenSCAD.dir/src/io/export_3mf_v1.cc.o -c /build/source/src/io/export_3mf_v1.cc
/build/source/src/io/export_3mf_v1.cc:36:10: fatal error: &#x27;Common/Platform/NMR_WinTypes.h&#x27; file not found
   36 | #include &lt;Common/Platform/NMR_WinTypes.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
[174/269] Building CXX object CMakeFiles/OpenSCAD.dir/src/glview/OffscreenContextEGL.cc.o
[175/269] Building CXX object CMakeFiles/OpenSCAD.dir/src/utils/svg.cc.o
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- openmvs
- openscad-unstable

  :white_check_mark: 19 packages built:

- corto
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- levmar
- lib3mf
- lib3mf.dev
- libigl
- meshlab
- openbrf
- openscad
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- snis-unwrapped
- tinygltf
- vcg
- vclab-nexus
- vclab-nexus.bin
- wings

---

Error logs: `aarch64-linux`

openmvs
<pre>    Start 1: UnitTests
    Start 2: PipelineTest
1/2 Test #1: UnitTests ........................Subprocess aborted***Exception:   0.85 sec
OMP: Error #13: Assertion failure at kmp_affinity.cpp(3209).
OMP: Hint Please submit a bug report with this message, compile and run commands used, and machine configuration info including native compiler and operating system versions. Faster response will be obtained by including all program sources. For information on submitting this issue, please see https://github.com/llvm/llvm-project/issues/.

2/2 Test #2: PipelineTest .....................Subprocess aborted***Exception:   0.86 sec
OMP: Error #13: Assertion failure at kmp_affinity.cpp(3209).
OMP: Hint Please submit a bug report with this message, compile and run commands used, and machine configuration info including native compiler and operating system versions. Faster response will be obtained by including all program sources. For information on submitting this issue, please see https://github.com/llvm/llvm-project/issues/.

0% tests passed, 2 tests failed out of 2

Total Test time (real) =   0.86 sec

The following tests FAILED:
	  1 - UnitTests (Subprocess aborted)
	  2 - PipelineTest (Subprocess aborted)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

openscad-unstable
<pre>[169/269] Building CXX object CMakeFiles/OpenSCAD.dir/src/io/imageutils-lodepng.cc.o
[170/269] Building CXX object CMakeFiles/OpenSCAD.dir/src/platform/PlatformUtils-posix.cc.o
[171/269] Building CXX object CMakeFiles/OpenSCAD.dir/src/glview/offscreen-old/OffscreenContextEGL.cc.o
[172/269] Building CXX object CMakeFiles/OpenSCAD.dir/src/io/import_3mf_v1.cc.o
FAILED: [code=1] CMakeFiles/OpenSCAD.dir/src/io/import_3mf_v1.cc.o
/nix/store/9vygb66ix1yzlk9c7fa5lb0zlvf556by-clang-wrapper-21.1.2/bin/clang++ -DBOOST_DLL_USE_STD_FS -DBOOST_PROGRAM_OPTIONS_DYN_LINK -DBOOST_PROGRAM_OPTIONS_NO_LIB -DBOOST_REGEX_DYN_LINK -DBOOST_REGEX_NO_LIB -DBOOST_SYSTEM_DYN_LINK -DBOOST_SYSTEM_NO_LIB -DCGAL_DEBUG -DCGAL_USE_CORE=1 -DCGAL_USE_GMPXX -DCGAL_USE_GMPXX=1 -DCLIPPER2_MAX_DECIMAL_PRECISION=8 -DEIGEN_DONT_ALIGN -DENABLE_CAIRO -DENABLE_CGAL -DENABLE_DBUS -DENABLE_EGL -DENABLE_EXPERIMENTAL -DENABLE_GLX -DENABLE_HIDAPI -DENABLE_JOYSTICK -DENABLE_LIB3MF -DENABLE_LIBZIP -DENABLE_MANIFOLD -DENABLE_OPENCSG -DENABLE_SPNAV -DMI_LINK_SHARED -DOPENSCAD_DAY=4 -DOPENSCAD_MONTH=6 -DOPENSCAD_OS=\&quot;Unix\&quot; -DOPENSCAD_SHORTVERSION=\&quot;2025.06.04\&quot; -DOPENSCAD_SNAPSHOT -DOPENSCAD_VERSION=\&quot;2025.06.04\&quot; -DOPENSCAD_YEAR=2025 -DQT_CONCURRENT_LIB -DQT_CORE_LIB -DQT_DBUS_LIB -DQT_GUI_LIB -DQT_MULTIMEDIA_LIB -DQT_NETWORK_LIB -DQT_NO_DEBUG -DQT_OPENGL_LIB -DQT_SVG_LIB -DQT_WIDGETS_LIB -DSTACKSIZE=8388608 -DUNICODE -DUSE_GLAD -DUSE_MANIFOLD_TRIANGULATOR -DUSE_MIMALLOC -DUSE_QOPENGLWIDGET -D_REENTRANT -D_UNICODE -D_USE_MATH_DEFINES -I/build/source/build -I/build/source -I/build/source/build/OpenSCAD_autogen/include -I/build/source/src -I/build/source/src/ext -I/build/source/src/ext/lexertl/include -I/build/source/src/ext/libtess2/Include -isystem /nix/store/c4d65nac5jsjlksjxyj6946dhafi813d-eigen-3.4.0-unstable-2022-05-19/include/eigen3 -isystem /nix/store/0qdig1lmsn7cv8f9mbjh7pha82v2hlsl-harfbuzz-12.1.0-dev/include/harfbuzz -isystem /nix/store/40aa0k987cnm1wnwd3yzddq0zw91vgri-glib-2.84.4-dev/include/glib-2.0 -isystem /nix/store/76jlh2mg9qs9hpxl7bxsc58pi145i2jf-glib-2.84.4/lib/glib-2.0/include -isystem /nix/store/hl1kgfi4m11pa4an162q9jdyy771j3kb-freetype-2.13.3-dev/include/freetype2 -isystem /nix/store/msmj6i0sa5g8sbwb71wv46sk8y0avv93-libxml2-2.15.0-dev/include/libxml2 -isystem /nix/store/i3wr80s8scyj7mpazjfz0wy2cmy65rm8-hidapi-0.15.0/include/hidapi -isystem /nix/store/y11wfchm4plrs7wxjhw433686bn3qv65-cairo-1.18.4-dev/include/cairo -isystem /nix/store/as8h4ab1rclwvppzkhk7982xrrdfr6k7-lib3mf-2.4.1-dev/lib/cmake/lib3mf/../../../include/lib3mf/Bindings/Cpp -isystem /nix/store/7ffgg54blsdssy4nr19zbnkfh7ran6mv-qtbase-5.15.17-dev/include/QtCore -isystem /nix/store/7ffgg54blsdssy4nr19zbnkfh7ran6mv-qtbase-5.15.17-dev/./mkspecs/linux-g++ -isystem /nix/store/7ffgg54blsdssy4nr19zbnkfh7ran6mv-qtbase-5.15.17-dev/include/QtWidgets -isystem /nix/store/7ffgg54blsdssy4nr19zbnkfh7ran6mv-qtbase-5.15.17-dev/include/QtGui -isystem /nix/store/x1q8qymd5dyrc2zjnpagw23hvkvl6drx-qtmultimedia-5.15.17-dev/include/QtMultimedia -isystem /nix/store/7ffgg54blsdssy4nr19zbnkfh7ran6mv-qtbase-5.15.17-dev/include/QtNetwork -isystem /nix/store/7ffgg54blsdssy4nr19zbnkfh7ran6mv-qtbase-5.15.17-dev/include/QtOpenGL -isystem /nix/store/7ffgg54blsdssy4nr19zbnkfh7ran6mv-qtbase-5.15.17-dev/include/QtConcurrent -isystem /nix/store/9g8cy0784x5n695v2jkg6dy4ydds641r-qtsvg-5.15.17-dev/include/QtSvg -isystem /nix/store/7ffgg54blsdssy4nr19zbnkfh7ran6mv-qtbase-5.15.17-dev/include/QtDBus -O3 -DNDEBUG -std=c++17 -flto=thin -fPIE -DENABLE_TBB -DMANIFOLD_CROSS_SECTION -DMANIFOLD_PAR=1 -fPIC -MD -MT CMakeFiles/OpenSCAD.dir/src/io/import_3mf_v1.cc.o -MF CMakeFiles/OpenSCAD.dir/src/io/import_3mf_v1.cc.o.d -o CMakeFiles/OpenSCAD.dir/src/io/import_3mf_v1.cc.o -c /build/source/src/io/import_3mf_v1.cc
/build/source/src/io/import_3mf_v1.cc:36:10: fatal error: &#x27;Model/COM/NMR_DLLInterfaces.h&#x27; file not found
   36 | #include &lt;Model/COM/NMR_DLLInterfaces.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
[173/269] Building CXX object CMakeFiles/OpenSCAD.dir/src/io/export_3mf_v1.cc.o
FAILED: [code=1] CMakeFiles/OpenSCAD.dir/src/io/export_3mf_v1.cc.o
/nix/store/9vygb66ix1yzlk9c7fa5lb0zlvf556by-clang-wrapper-21.1.2/bin/clang++ -DBOOST_DLL_USE_STD_FS -DBOOST_PROGRAM_OPTIONS_DYN_LINK -DBOOST_PROGRAM_OPTIONS_NO_LIB -DBOOST_REGEX_DYN_LINK -DBOOST_REGEX_NO_LIB -DBOOST_SYSTEM_DYN_LINK -DBOOST_SYSTEM_NO_LIB -DCGAL_DEBUG -DCGAL_USE_CORE=1 -DCGAL_USE_GMPXX -DCGAL_USE_GMPXX=1 -DCLIPPER2_MAX_DECIMAL_PRECISION=8 -DEIGEN_DONT_ALIGN -DENABLE_CAIRO -DENABLE_CGAL -DENABLE_DBUS -DENABLE_EGL -DENABLE_EXPERIMENTAL -DENABLE_GLX -DENABLE_HIDAPI -DENABLE_JOYSTICK -DENABLE_LIB3MF -DENABLE_LIBZIP -DENABLE_MANIFOLD -DENABLE_OPENCSG -DENABLE_SPNAV -DMI_LINK_SHARED -DOPENSCAD_DAY=4 -DOPENSCAD_MONTH=6 -DOPENSCAD_OS=\&quot;Unix\&quot; -DOPENSCAD_SHORTVERSION=\&quot;2025.06.04\&quot; -DOPENSCAD_SNAPSHOT -DOPENSCAD_VERSION=\&quot;2025.06.04\&quot; -DOPENSCAD_YEAR=2025 -DQT_CONCURRENT_LIB -DQT_CORE_LIB -DQT_DBUS_LIB -DQT_GUI_LIB -DQT_MULTIMEDIA_LIB -DQT_NETWORK_LIB -DQT_NO_DEBUG -DQT_OPENGL_LIB -DQT_SVG_LIB -DQT_WIDGETS_LIB -DSTACKSIZE=8388608 -DUNICODE -DUSE_GLAD -DUSE_MANIFOLD_TRIANGULATOR -DUSE_MIMALLOC -DUSE_QOPENGLWIDGET -D_REENTRANT -D_UNICODE -D_USE_MATH_DEFINES -I/build/source/build -I/build/source -I/build/source/build/OpenSCAD_autogen/include -I/build/source/src -I/build/source/src/ext -I/build/source/src/ext/lexertl/include -I/build/source/src/ext/libtess2/Include -isystem /nix/store/c4d65nac5jsjlksjxyj6946dhafi813d-eigen-3.4.0-unstable-2022-05-19/include/eigen3 -isystem /nix/store/0qdig1lmsn7cv8f9mbjh7pha82v2hlsl-harfbuzz-12.1.0-dev/include/harfbuzz -isystem /nix/store/40aa0k987cnm1wnwd3yzddq0zw91vgri-glib-2.84.4-dev/include/glib-2.0 -isystem /nix/store/76jlh2mg9qs9hpxl7bxsc58pi145i2jf-glib-2.84.4/lib/glib-2.0/include -isystem /nix/store/hl1kgfi4m11pa4an162q9jdyy771j3kb-freetype-2.13.3-dev/include/freetype2 -isystem /nix/store/msmj6i0sa5g8sbwb71wv46sk8y0avv93-libxml2-2.15.0-dev/include/libxml2 -isystem /nix/store/i3wr80s8scyj7mpazjfz0wy2cmy65rm8-hidapi-0.15.0/include/hidapi -isystem /nix/store/y11wfchm4plrs7wxjhw433686bn3qv65-cairo-1.18.4-dev/include/cairo -isystem /nix/store/as8h4ab1rclwvppzkhk7982xrrdfr6k7-lib3mf-2.4.1-dev/lib/cmake/lib3mf/../../../include/lib3mf/Bindings/Cpp -isystem /nix/store/7ffgg54blsdssy4nr19zbnkfh7ran6mv-qtbase-5.15.17-dev/include/QtCore -isystem /nix/store/7ffgg54blsdssy4nr19zbnkfh7ran6mv-qtbase-5.15.17-dev/./mkspecs/linux-g++ -isystem /nix/store/7ffgg54blsdssy4nr19zbnkfh7ran6mv-qtbase-5.15.17-dev/include/QtWidgets -isystem /nix/store/7ffgg54blsdssy4nr19zbnkfh7ran6mv-qtbase-5.15.17-dev/include/QtGui -isystem /nix/store/x1q8qymd5dyrc2zjnpagw23hvkvl6drx-qtmultimedia-5.15.17-dev/include/QtMultimedia -isystem /nix/store/7ffgg54blsdssy4nr19zbnkfh7ran6mv-qtbase-5.15.17-dev/include/QtNetwork -isystem /nix/store/7ffgg54blsdssy4nr19zbnkfh7ran6mv-qtbase-5.15.17-dev/include/QtOpenGL -isystem /nix/store/7ffgg54blsdssy4nr19zbnkfh7ran6mv-qtbase-5.15.17-dev/include/QtConcurrent -isystem /nix/store/9g8cy0784x5n695v2jkg6dy4ydds641r-qtsvg-5.15.17-dev/include/QtSvg -isystem /nix/store/7ffgg54blsdssy4nr19zbnkfh7ran6mv-qtbase-5.15.17-dev/include/QtDBus -O3 -DNDEBUG -std=c++17 -flto=thin -fPIE -DENABLE_TBB -DMANIFOLD_CROSS_SECTION -DMANIFOLD_PAR=1 -fPIC -MD -MT CMakeFiles/OpenSCAD.dir/src/io/export_3mf_v1.cc.o -MF CMakeFiles/OpenSCAD.dir/src/io/export_3mf_v1.cc.o.d -o CMakeFiles/OpenSCAD.dir/src/io/export_3mf_v1.cc.o -c /build/source/src/io/export_3mf_v1.cc
/build/source/src/io/export_3mf_v1.cc:36:10: fatal error: &#x27;Common/Platform/NMR_WinTypes.h&#x27; file not found
   36 | #include &lt;Common/Platform/NMR_WinTypes.h&gt;
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
1 error generated.
[174/269] Building CXX object CMakeFiles/OpenSCAD.dir/src/glview/OffscreenContextEGL.cc.o
[175/269] Building CXX object CMakeFiles/OpenSCAD.dir/src/utils/svg.cc.o
ninja: build stopped: subcommand failed.</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- meshlab
- python312Packages.pymeshlab (python313Packages.pymeshlab)

  :white_check_mark: 12 packages built:

- corto
- levmar
- lib3mf
- lib3mf.dev
- libigl
- openmvs
- openscad
- openscad-unstable
- tinygltf
- vcg
- vclab-nexus
- vclab-nexus.bin

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- meshlab
- python312Packages.pymeshlab (python313Packages.pymeshlab)

  :white_check_mark: 12 packages built:

- corto
- levmar
- lib3mf
- lib3mf.dev
- libigl
- openmvs
- openscad
- openscad-unstable
- tinygltf
- vcg
- vclab-nexus
- vclab-nexus.bin
