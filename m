From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] {python3packages.py,}meshlab: 2023.12 -> 2025.07 + use system dependencies , and update dependencies
Date: Thu, 23 Oct 2025 14:21:40 +0000
Message-ID: <445078.c3437303062@nixpkgs.nixlore.dev>
In-Reply-To: <445078@nixpkgs.nixlore.dev>
References: <445078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445078#issuecomment-3437303062
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445078`
Commit: [`5076e536352ceb823059ea721579ca5b9fe6bae6`](https://github.com/NixOS/nixpkgs/commit/5076e536352ceb823059ea721579ca5b9fe6bae6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5076e536352ceb823059ea721579ca5b9fe6bae6..pull/445078/head))
Merge: [`08242d972c3f433c97d0a4c0a0c949a9091ada9b`](https://github.com/NixOS/nixpkgs/commit/08242d972c3f433c97d0a4c0a0c949a9091ada9b)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/18750302463

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- meshlab
- openscad-unstable
- python312Packages.pymeshlab (python313Packages.pymeshlab)

  :white_check_mark: 18 packages built:

- corto
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- levmar
- lib3mf
- lib3mf.dev
- libigl
- openbrf
- openmvs
- openscad
- snis-unwrapped
- tinygltf
- vcg
- vclab-nexus
- vclab-nexus.bin
- wings

---

Error logs: `x86_64-linux`

meshlab
<pre>[ 40%] Building CXX object src/common_gui/CMakeFiles/meshlab-common-gui.dir/rich_parameter/widgets/int_widget.cpp.o
[ 41%] Building CXX object src/common_gui/CMakeFiles/meshlab-common-gui.dir/rich_parameter/widgets/io_file_widget.cpp.o
[ 41%] Building CXX object src/common_gui/CMakeFiles/meshlab-common-gui.dir/rich_parameter/widgets/line_edit_widget.cpp.o
[ 41%] Building CXX object src/common_gui/CMakeFiles/meshlab-common-gui.dir/rich_parameter/widgets/matrix44_widget.cpp.o
[ 41%] Building CXX object src/common_gui/CMakeFiles/meshlab-common-gui.dir/rich_parameter/widgets/mesh_widget.cpp.o
[ 41%] Building CXX object src/common_gui/CMakeFiles/meshlab-common-gui.dir/rich_parameter/widgets/open_file_widget.cpp.o
[ 41%] Building CXX object src/common_gui/CMakeFiles/meshlab-common-gui.dir/rich_parameter/widgets/percentage_widget.cpp.o
[ 41%] Linking CXX shared module ../../distrib/plugins/libio_base.so
[ 41%] Built target io_base
[ 41%] Building CXX object src/common_gui/CMakeFiles/meshlab-common-gui.dir/rich_parameter/widgets/point3_widget.cpp.o
[ 41%] Building CXX object src/common_gui/CMakeFiles/meshlab-common-gui.dir/rich_parameter/widgets/position_widget.cpp.o
[ 42%] Building CXX object src/common_gui/CMakeFiles/meshlab-common-gui.dir/rich_parameter/widgets/rich_parameter_widget.cpp.o
[ 42%] Building CXX object src/common_gui/CMakeFiles/meshlab-common-gui.dir/rich_parameter/widgets/save_file_widget.cpp.o
[ 42%] Building CXX object src/common_gui/CMakeFiles/meshlab-common-gui.dir/rich_parameter/widgets/shot_widget.cpp.o
[ 42%] Building CXX object src/common_gui/CMakeFiles/meshlab-common-gui.dir/rich_parameter/widgets/string_widget.cpp.o
[ 42%] Building CXX object src/common_gui/CMakeFiles/meshlab-common-gui.dir/rich_parameter/richparameterlistdialog.cpp.o
[ 42%] Building CXX object src/common_gui/CMakeFiles/meshlab-common-gui.dir/rich_parameter/rich_parameter_list_frame.cpp.o
[ 42%] Linking CXX shared library ../distrib/libmeshlab-common-gui.so
[ 42%] Built target meshlab-common-gui
make: *** [Makefile:136: all] Error 2</pre>

openscad-unstable
<pre>  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.

-- Generating done (0.7s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- meshlab
- openmvs
- openscad-unstable
- python312Packages.pymeshlab (python313Packages.pymeshlab)

  :white_check_mark: 17 packages built:

- corto
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- levmar
- lib3mf
- lib3mf.dev
- libigl
- openbrf
- openscad
- snis-unwrapped
- tinygltf
- vcg
- vclab-nexus
- vclab-nexus.bin
- wings

---

Error logs: `aarch64-linux`

meshlab
<pre>[ 40%] Building CXX object src/meshlabplugins/io_base/CMakeFiles/io_base.dir/nix/store/mmh8f10bf3ni2fxjycsklhk3a8yr8hck-vcg-2025.07/include/wrap/ply/plylib.cpp.o
[ 41%] Building CXX object src/common_gui/CMakeFiles/meshlab-common-gui.dir/rich_parameter/widgets/io_file_widget.cpp.o
[ 41%] Building CXX object src/common_gui/CMakeFiles/meshlab-common-gui.dir/rich_parameter/widgets/line_edit_widget.cpp.o
[ 41%] Building CXX object src/common_gui/CMakeFiles/meshlab-common-gui.dir/rich_parameter/widgets/matrix44_widget.cpp.o
[ 41%] Building CXX object src/common_gui/CMakeFiles/meshlab-common-gui.dir/rich_parameter/widgets/mesh_widget.cpp.o
[ 41%] Building CXX object src/common_gui/CMakeFiles/meshlab-common-gui.dir/rich_parameter/widgets/open_file_widget.cpp.o
[ 41%] Building CXX object src/common_gui/CMakeFiles/meshlab-common-gui.dir/rich_parameter/widgets/percentage_widget.cpp.o
[ 41%] Building CXX object src/common_gui/CMakeFiles/meshlab-common-gui.dir/rich_parameter/widgets/point3_widget.cpp.o
[ 41%] Building CXX object src/common_gui/CMakeFiles/meshlab-common-gui.dir/rich_parameter/widgets/position_widget.cpp.o
[ 42%] Building CXX object src/common_gui/CMakeFiles/meshlab-common-gui.dir/rich_parameter/widgets/rich_parameter_widget.cpp.o
[ 42%] Linking CXX shared module ../../distrib/plugins/libio_base.so
[ 42%] Built target io_base
[ 42%] Building CXX object src/common_gui/CMakeFiles/meshlab-common-gui.dir/rich_parameter/widgets/save_file_widget.cpp.o
[ 42%] Building CXX object src/common_gui/CMakeFiles/meshlab-common-gui.dir/rich_parameter/widgets/shot_widget.cpp.o
[ 42%] Building CXX object src/common_gui/CMakeFiles/meshlab-common-gui.dir/rich_parameter/widgets/string_widget.cpp.o
[ 42%] Building CXX object src/common_gui/CMakeFiles/meshlab-common-gui.dir/rich_parameter/richparameterlistdialog.cpp.o
[ 42%] Building CXX object src/common_gui/CMakeFiles/meshlab-common-gui.dir/rich_parameter/rich_parameter_list_frame.cpp.o
[ 42%] Linking CXX shared library ../distrib/libmeshlab-common-gui.so
[ 42%] Built target meshlab-common-gui
make: *** [Makefile:136: all] Error 2</pre>

openmvs
<pre>    Start 1: UnitTests
    Start 2: PipelineTest
1/2 Test #1: UnitTests ........................Subprocess aborted***Exception:   0.55 sec
OMP: Error #13: Assertion failure at kmp_affinity.cpp(3209).
OMP: Hint Please submit a bug report with this message, compile and run commands used, and machine configuration info including native compiler and operating system versions. Faster response will be obtained by including all program sources. For information on submitting this issue, please see https://github.com/llvm/llvm-project/issues/.

2/2 Test #2: PipelineTest .....................Subprocess aborted***Exception:   0.56 sec
OMP: Error #13: Assertion failure at kmp_affinity.cpp(3209).
OMP: Hint Please submit a bug report with this message, compile and run commands used, and machine configuration info including native compiler and operating system versions. Faster response will be obtained by including all program sources. For information on submitting this issue, please see https://github.com/llvm/llvm-project/issues/.

0% tests passed, 2 tests failed out of 2

Total Test time (real) =   0.56 sec

The following tests FAILED:
	  1 - UnitTests (Subprocess aborted)
	  2 - PipelineTest (Subprocess aborted)
Errors while running CTest
make: *** [Makefile:71: test] Error 8</pre>

openscad-unstable
<pre>  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.

-- Generating done (0.2s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 3 packages failed to build:

- meshlab
- openscad-unstable
- python312Packages.pymeshlab (python313Packages.pymeshlab)

  :white_check_mark: 11 packages built:

- corto
- levmar
- lib3mf
- lib3mf.dev
- libigl
- openmvs
- openscad
- tinygltf
- vcg
- vclab-nexus
- vclab-nexus.bin

---

Error logs: `x86_64-darwin`

openscad-unstable
<pre>  in its INTERFACE_INCLUDE_DIRECTORIES.  Possible reasons include:

  * The path was deleted, renamed, or moved to another location.

  * An install or uninstall procedure did not complete successfully.

  * The installation package was faulty and references files it does not
  provide.

-- Generating done (1.3s)
CMake Warning:
  Manually-specified variables were not used by the project:

    CMAKE_EXPORT_NO_PACKAGE_REGISTRY
    CMAKE_POLICY_DEFAULT_CMP0025

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 9 packages failed to build:

- lib3mf
- lib3mf.dev
- meshlab
- openmvs
- openscad
- openscad-unstable
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- vclab-nexus
- vclab-nexus.bin

  :white_check_mark: 5 packages built:

- corto
- levmar
- libigl
- tinygltf
- vcg

---

Error logs: `aarch64-darwin`

lib3mf
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
build flags: -j3
[0/2] Re-checking globbed directories...
[1/378] Building CXX object CMakeFiles/lib3mf.dir/Source/Common/Platform/NMR_ImportStream_Native.cpp.o
[2/378] Building CXX object CMakeFiles/lib3mf.dir/Source/Common/Platform/NMR_ExportStream_Native.cpp.o
[3/378] Building CXX object CMakeFiles/lib3mf.dir/Source/Common/Platform/NMR_Platform.cpp.o
[4/378] Building CXX object CMakeFiles/lib3mf.dir/Libraries/cpp-base64/Source/base64.cpp.o
[5/378] Building CXX object CMakeFiles/lib3mf.dir/Source/Common/Platform/NMR_ExportStream_ZIP.cpp.o
[6/378] Building CXX object CMakeFiles/lib3mf.dir/Source/API/lib3mf.cpp.o
[7/378] Building CXX object CMakeFiles/lib3mf.dir/Source/API/lib3mf_accessright.cpp.o
[8/378] Building CXX object CMakeFiles/lib3mf.dir/Source/API/lib3mf_absnode.cpp.o
[9/378] Building CXX object CMakeFiles/lib3mf.dir/Source/API/lib3mf_additionnode.cpp.o
[10/378] Building CXX object CMakeFiles/lib3mf.dir/Source/API/lib3mf_arccosnode.cpp.o
[11/378] Building CXX object CMakeFiles/lib3mf.dir/Source/API/lib3mf_arcsinnode.cpp.o
[12/378] Building CXX object CMakeFiles/lib3mf.dir/Source/API/lib3mf_arctan2node.cpp.o
[13/378] Building CXX object CMakeFiles/lib3mf.dir/Source/API/lib3mf_arctannode.cpp.o
[14/378] Building CXX object CMakeFiles/lib3mf.dir/Source/API/lib3mf_base.cpp.o
[15/378] Building CXX object CMakeFiles/lib3mf.dir/Source/API/lib3mf_attachment.cpp.o
[16/378] Building CXX object CMakeFiles/lib3mf.dir/Source/API/lib3mf_basematerialgroup.cpp.o
[17/378] Building CXX object CMakeFiles/lib3mf.dir/Source/API/lib3mf_basematerialgroupiterator.cpp.o</pre>
