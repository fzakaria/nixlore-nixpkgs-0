From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_rocmPackages.composable=5Fkernel:_use_jemalloc_?= =?utf-8?q?at_build_time_to_speed_up_build_by_=E2=89=887%?=
Date: Sun, 12 Apr 2026 12:20:01 +0000
Message-ID: <508689.c4231490932@nixpkgs.nixlore.dev>
In-Reply-To: <508689@nixpkgs.nixlore.dev>
References: <508689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508689#issuecomment-4231490932
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 508689`
Commit: `51a23844dd2702658219883a55f299bfeecd344f`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- opensplatWithRocm

  :white_check_mark: 15 packages built:

- python313Packages.torchWithRocm
- python313Packages.torchWithRocm.cxxdev
- python313Packages.torchWithRocm.dev
- python313Packages.torchWithRocm.dist
- python313Packages.torchWithRocm.lib
- python314Packages.torchWithRocm
- python314Packages.torchWithRocm.cxxdev
- python314Packages.torchWithRocm.dev
- python314Packages.torchWithRocm.dist
- python314Packages.torchWithRocm.lib
- rocmPackages.composable_kernel
- rocmPackages.migraphx
- rocmPackages.miopen (rocmPackages.miopen-hip)
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip)
- zluda

---

Error logs: `x86_64-linux`

opensplatWithRocm
<pre>  455 |                     c10::hip::HIPCachingAllocator::emptyCache();
      |                               ^~~~~~~~~~~~~~~~~~~
[6/23] Building CXX object CMakeFiles/opensplat.dir/cv_utils.cpp.o
[7/23] Building CXX object CMakeFiles/opensplat.dir/kdtree_tensor.cpp.o
[8/23] Building CXX object CMakeFiles/opensplat.dir/spherical_harmonics.cpp.o
[9/23] Building CXX object CMakeFiles/opensplat.dir/ssim.cpp.o
[10/23] Building CXX object CMakeFiles/opensplat.dir/rasterize_gaussians.cpp.o
[11/23] Building CXX object CMakeFiles/opensplat.dir/project_gaussians.cpp.o
[12/23] Building CXX object CMakeFiles/gsplat_cpu.dir/rasterizer/gsplat-cpu/gsplat_cpu.cpp.o
[13/23] Building CXX object CMakeFiles/opensplat.dir/colmap.cpp.o
[14/23] Building CXX object CMakeFiles/opensplat.dir/point_io.cpp.o
[15/23] Building CXX object CMakeFiles/opensplat.dir/tensor_math.cpp.o
[16/23] Building CXX object CMakeFiles/opensplat.dir/input_data.cpp.o
[17/23] Building CXX object CMakeFiles/opensplat.dir/nerfstudio.cpp.o
[18/23] Building CXX object CMakeFiles/opensplat.dir/opensfm.cpp.o
[19/23] Building CXX object CMakeFiles/opensplat.dir/opensplat.cpp.o
[20/23] Building HIP object CMakeFiles/gsplat.dir/rasterizer/gsplat/bindings.cu.o
Job completed: /build/bindings-gfx906-907c07.o
Job completed: CMakeFiles/gsplat.dir/rasterizer/gsplat/bindings.cu.o
ninja: build stopped: subcommand failed.</pre>
