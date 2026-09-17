From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] colmap: skip failing test on aarch64
Date: Thu, 17 Sep 2026 11:56:02 +0000
Message-ID: <564144.c5713928037@nixpkgs.nixlore.dev>
In-Reply-To: <564144@nixpkgs.nixlore.dev>
References: <564144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564144#issuecomment-5713928037
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564144`
Commit: `9d20c55c067f130c324bef876dc53100c6256161`

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- colmapWithCuda

  ✅ 1 package built:

- colmap

---
### `aarch64-darwin`

  ✅ 1 package built:

- colmap

---

colmapWithCuda
<pre>[ 54%] Building CUDA object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/kernel_simple_radial_split_fixed_pose_fixed_principal_point_res_jac.cu.o
[ 54%] Building CUDA object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/kernel_simple_radial_split_fixed_pose_fixed_principal_point_res_jac_first.cu.o
[ 54%] Building CUDA object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/kernel_simple_radial_split_fixed_pose_fixed_principal_point_score.cu.o
[ 54%] Building CUDA object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/kernel_simple_radial_split_fixed_principal_point_fixed_point_jtjnjtr_direct.cu.o
[ 54%] Building CUDA object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/kernel_simple_radial_split_fixed_principal_point_fixed_point_res_jac.cu.o
[ 54%] Building CUDA object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/kernel_simple_radial_split_fixed_principal_point_fixed_point_res_jac_first.cu.o
[ 54%] Building CUDA object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/kernel_simple_radial_split_fixed_principal_point_fixed_point_score.cu.o
[ 55%] Building CUDA object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/kernel_simple_radial_split_fixed_principal_point_jtjnjtr_direct.cu.o
[ 55%] Building CUDA object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/kernel_simple_radial_split_fixed_principal_point_res_jac.cu.o
[ 55%] Building CUDA object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/kernel_simple_radial_split_fixed_principal_point_res_jac_first.cu.o
[ 55%] Building CUDA object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/kernel_simple_radial_split_fixed_principal_point_score.cu.o
[ 55%] Building CUDA object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/shared_indices.cu.o
[ 55%] Building CXX object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/solver.cc.o
[ 55%] Building CUDA object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/solver_tools.cu.o
[ 55%] Building CUDA object _deps/caspar-build/CMakeFiles/caspar_lib_core.dir/sort_indices.cu.o
[ 55%] Linking CXX static library libcolmap_poisson_recon.a
[ 55%] Built target colmap_poisson_recon
[ 56%] Linking CXX static library libcaspar_lib_core.a
[ 56%] Built target caspar_lib_core
make: *** [Makefile:146: all] Error 2</pre>
