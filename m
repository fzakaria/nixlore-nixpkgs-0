From: "yzx9" <yzx9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ispc: unbreak on darwin
Date: Wed, 05 Nov 2025 12:50:07 +0000
Message-ID: <458797.c3491041511@nixpkgs.nixlore.dev>
In-Reply-To: <458797@nixpkgs.nixlore.dev>
References: <458797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458797#issuecomment-3491041511
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 458797`
Commit: `699551b88170f4fd0c10ed8b7e957198094a7a48`

---
### `aarch64-darwin`

  :x: 7 packages failed to build:

- f3d
- meshlab
- openusd
- python312Packages.f3d
- python312Packages.pymeshlab (python313Packages.pymeshlab)
- python313Packages.f3d
- rbdoom-3-bfg

  :white_check_mark: 5 packages built:

- embree
- ispc
- openimagedenoise
- python312Packages.openusd
- python313Packages.openusd

---

Error logs: `aarch64-darwin`

meshlab
<pre>patching file src/external/levmar.cmake
patching file src/external/lib3mf.cmake
patching file src/external/libigl.cmake
patching file src/external/nexus.cmake
patching file src/CMakeLists.txt
patching file src/Config.cmake.in
patching file src/common/CMakeLists.txt
patching file src/meshlabplugins/io_base/CMakeLists.txt
applying patch /nix/store/cr374x9wf7qpfvwkjddf8kpjrmjcc2dh-no-plist.patch
can&#x27;t find file to patch at input line 3
Perhaps you used the wrong -p or --strip option?
The text leading up to this was:
--------------------------
|--- src/meshlab/CMakeLists.txt.orig	2025-10-05 23:04:12.786192073 +0200
|+++ src/meshlab/CMakeLists.txt	2025-10-05 23:04:16.379256637 +0200
--------------------------
File to patch:
Skip this patch? [y]
Skipping patch.
1 out of 1 hunk ignored</pre>

rbdoom-3-bfg
<pre>1 warning generated.
[ 14%] Building CXX object idlib/CMakeFiles/idlib.dir/math/Matrix.cpp.o
[ 14%] Building CXX object idlib/CMakeFiles/idlib.dir/math/Ode.cpp.o
[ 14%] Building CXX object idlib/CMakeFiles/idlib.dir/math/Plane.cpp.o
[ 14%] Building CXX object idlib/CMakeFiles/idlib.dir/math/Pluecker.cpp.o
[ 14%] Building CXX object idlib/CMakeFiles/idlib.dir/math/Polynomial.cpp.o
[ 14%] Building CXX object idlib/CMakeFiles/idlib.dir/math/Quat.cpp.o
[ 15%] Building CXX object idlib/CMakeFiles/idlib.dir/math/Rotation.cpp.o
[ 15%] Building CXX object idlib/CMakeFiles/idlib.dir/math/Simd.cpp.o
[ 15%] Building CXX object idlib/CMakeFiles/idlib.dir/math/Simd_Generic.cpp.o
[ 15%] Building CXX object idlib/CMakeFiles/idlib.dir/math/VecX.cpp.o
[ 15%] Building CXX object idlib/CMakeFiles/idlib.dir/math/Simd_SSE.cpp.o
[ 15%] Building CXX object idlib/CMakeFiles/idlib.dir/math/Vector.cpp.o
[ 16%] Building CXX object idlib/CMakeFiles/idlib.dir/sys/sys_assert.cpp.o
[ 16%] Building CXX object idlib/CMakeFiles/idlib.dir/sys/posix/posix_thread.cpp.o
[ 16%] Linking CXX static library libnvrhi_vk.a
[ 16%] Built target nvrhi_vk
[ 16%] Linking CXX static library libidlib.a
[ 16%] Built target idlib
make: *** [Makefile:136: all] Error 2</pre>
