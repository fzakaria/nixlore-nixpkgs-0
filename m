From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages.clr: add gfx950 and gfx1103 to gpuTargets
Date: Thu, 30 Apr 2026 16:39:25 +0000
Message-ID: <514731.c4354337778@nixpkgs.nixlore.dev>
In-Reply-To: <514731@nixpkgs.nixlore.dev>
References: <514731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514731#issuecomment-4354337778
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 514731`
Commit: `6358a7ae117e4f8c8bc71da9f569559356a10bb7`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- opensplatWithRocm

  :white_check_mark: 44 packages built:

- llama-cpp-rocm
- llama-cpp-rocm.dev
- magma (magma-hip)
- magma.test (magma-hip.test)
- ollama-rocm
- python313Packages.amd-aiter
- python313Packages.amd-aiter.dist
- python313Packages.torchWithRocm
- python313Packages.torchWithRocm.cxxdev
- python313Packages.torchWithRocm.dev
- python313Packages.torchWithRocm.dist
- python313Packages.torchWithRocm.lib
- python314Packages.amd-aiter
- python314Packages.amd-aiter.dist
- python314Packages.torchWithRocm
- python314Packages.torchWithRocm.cxxdev
- python314Packages.torchWithRocm.dev
- python314Packages.torchWithRocm.dist
- python314Packages.torchWithRocm.lib
- rocmPackages.aotriton
- rocmPackages.aotriton.debug
- rocmPackages.hipblas
- rocmPackages.hipblaslt
- rocmPackages.hipblaslt.benchmark
- rocmPackages.hipfft
- rocmPackages.hipsolver
- rocmPackages.hipsparse
- rocmPackages.migraphx
- rocmPackages.miopen (rocmPackages.miopen-hip)
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip)
- rocmPackages.rccl
- rocmPackages.rocalution
- rocmPackages.rocblas
- rocmPackages.rocblas.benchmark
- rocmPackages.rocblas.test
- rocmPackages.rocfft
- rocmPackages.rocprofiler
- rocmPackages.rocprofiler-sdk
- rocmPackages.rocprofiler-sdk.dev
- rocmPackages.rocsolver
- rocmPackages.rocsparse
- stable-diffusion-cpp-rocm
- stable-diffusion-cpp-rocm.dev
- zluda

---

Error logs: `x86_64-linux`

opensplatWithRocm
<pre>/nix/store/qd70v8g0561vm8m33kmnp79z00cgyi5n-gcc-wrapper-15.2.0/bin/g++ -DCXXOPTS_USE_UNICODE -DGLOG_USE_GLOG_EXPORT -DUSE_C10D_GLOO -DUSE_C10D_NCCL -DUSE_DISTRIBUTED -DUSE_HIP -DUSE_PROF_API=1 -DUSE_RPC -DUSE_TENSORPIPE -D__HIP_PLATFORM_AMD__ -D__HIP_PLATFORM_AMD__=1 -I/build/source/rasterizer -I/opt/rocm/include -isystem /nix/store/qfrzj1pcfg0hj2h7db0bkxv8z0lchq3w-python3.13-torch-2.11.0-dev/include/torch/csrc/api/include -isystem /nix/store/fh3bx47l4wd1qac4j506nbykrlriihcx-hiprand-7.2.2/include/hiprand -isystem /nix/store/871qjg1i7isdsizn555j2bn2lrzj352b-rocrand-7.2.2/include/rocrand -isystem /nix/store/871qjg1i7isdsizn555j2bn2lrzj352b-rocrand-7.2.2/include -isystem /nix/store/n0flbxn0w105xr0d95rj605llxg6812f-opencv-4.13.0/include/opencv4 -O3 -DNDEBUG -std=gnu++17 -DAPP_VERSION=\&quot;1.1.5\&quot; -DAPP_REVISION=\&quot;dev\&quot; -fPIC -D__HIP_PLATFORM_AMD__=1 -DCUDA_HAS_FP16=1 -DUSE_ROCM -D__HIP_NO_HALF_OPERATORS__=1 -D__HIP_NO_HALF_CONVERSIONS__=1 -DTORCH_HIP_VERSION=702 -Wno-shift-count-negative -Wno-shift-count-overflow -DCAFFE2_USE_MIOPEN -DTHRUST_DEVICE_SYSTEM=THRUST_DEVICE_SYSTEM_HIP -DHIPBLAS_V2 -DHIP_ENABLE_WARP_SYNC_BUILTINS -DHIPBLASLT_OUTER_VEC -DUSE_ROCM_CK_GEMM -I/nix/store/fga8simmllr8rlxql3qfb41620yh3n3p-icu4c-76.1-dev/include -MD -MT CMakeFiles/opensplat.dir/model.cpp.o -MF CMakeFiles/opensplat.dir/model.cpp.o.d -o CMakeFiles/opensplat.dir/model.cpp.o -c /build/source/model.cpp
/build/source/model.cpp: In member function &#x27;void Model::afterTrain(int)&#x27;:
/build/source/model.cpp:455:31: error: &#x27;c10::hip::HIPCachingAllocator&#x27; has not been declared
  455 |                     c10::hip::HIPCachingAllocator::emptyCache();
      |                               ^~~~~~~~~~~~~~~~~~~
[9/23] Building CXX object CMakeFiles/opensplat.dir/spherical_harmonics.cpp.o
[10/23] Building CXX object CMakeFiles/opensplat.dir/point_io.cpp.o
[11/23] Building CXX object CMakeFiles/opensplat.dir/kdtree_tensor.cpp.o
[12/23] Building CXX object CMakeFiles/opensplat.dir/colmap.cpp.o
[13/23] Building CXX object CMakeFiles/opensplat.dir/rasterize_gaussians.cpp.o
[14/23] Building CXX object CMakeFiles/gsplat_cpu.dir/rasterizer/gsplat-cpu/gsplat_cpu.cpp.o
[15/23] Building CXX object CMakeFiles/opensplat.dir/input_data.cpp.o
[16/23] Building CXX object CMakeFiles/opensplat.dir/nerfstudio.cpp.o
[17/23] Building CXX object CMakeFiles/opensplat.dir/tensor_math.cpp.o
[18/23] Building CXX object CMakeFiles/opensplat.dir/opensfm.cpp.o
[19/23] Building CXX object CMakeFiles/opensplat.dir/opensplat.cpp.o
[20/23] Building HIP object CMakeFiles/gsplat.dir/rasterizer/gsplat/bindings.cu.o
Job completed: /build/bindings-gfx906-a7b108.o
Job completed: CMakeFiles/gsplat.dir/rasterizer/gsplat/bindings.cu.o
ninja: build stopped: subcommand failed.</pre>
