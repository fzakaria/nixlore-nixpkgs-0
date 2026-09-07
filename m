From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rocmPackages.sysrootCompiler: use __structuredAttrs instead of passAsFile
Date: Mon, 07 Sep 2026 03:46:45 +0000
Message-ID: <556584.c5564741703@nixpkgs.nixlore.dev>
In-Reply-To: <556584@nixpkgs.nixlore.dev>
References: <556584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556584#issuecomment-5564741703
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 556584`
Commit: `7c6e4152f6824a7225604356a7b1d959a61123d9`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- opensplatWithRocm
- python313Packages.torchWithRocm
- python314Packages.torchWithRocm

  :white_check_mark: 69 packages built:

- adaptivecpp
- adaptivecppWithCuda
- adaptivecppWithRocm
- llama-cpp-rocm
- magma (magma-hip)
- ollama-rocm
- python313Packages.amd-aiter
- python314Packages.amd-aiter
- rocmPackages.aotriton
- rocmPackages.aqlprofile
- rocmPackages.ck4inductor
- rocmPackages.clang (rocmPackages.llvm.clang, rocmPackages.llvm.rocm-toolchain, rocmPackages.rocm-toolchain)
- rocmPackages.clr
- rocmPackages.composable_kernel
- rocmPackages.half
- rocmPackages.hip-common
- rocmPackages.hipblas
- rocmPackages.hipblas-common
- rocmPackages.hipblaslt
- rocmPackages.hipcc
- rocmPackages.hipcub
- rocmPackages.hipfft
- rocmPackages.hipfort
- rocmPackages.hipify
- rocmPackages.hiprand
- rocmPackages.hiprt
- rocmPackages.hipsolver
- rocmPackages.hipsparse
- rocmPackages.hipsparselt
- rocmPackages.hsakmt (rocmPackages.rocm-runtime)
- rocmPackages.stdenv (rocmPackages.rocmClangStdenv)
- rocmPackages.migraphx
- rocmPackages.miopen (rocmPackages.miopen-hip)
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip)
- rocmPackages.mivisionx-cpu
- rocmPackages.mpi (rocmPackages.openmpi)
- rocmPackages.mscclpp
- rocmPackages.rccl
- rocmPackages.rdc
- rocmPackages.rocalution
- rocmPackages.rocblas
- rocmPackages.rocdbgapi
- rocmPackages.rocfft
- rocmPackages.rocgdb
- rocmPackages.rocm-bandwidth-test
- rocmPackages.rocm-comgr
- rocmPackages.rocm-device-libs
- rocmPackages.rocm-tests
- rocmPackages.rocminfo
- rocmPackages.rocmlir (rocmPackages.rocmlir-rock)
- rocmPackages.rocprim
- rocmPackages.rocprof-compute-viewer
- rocmPackages.rocprof-trace-decoder
- rocmPackages.rocprofiler
- rocmPackages.rocprofiler-register
- rocmPackages.rocprofiler-sdk
- rocmPackages.rocr-debug-agent
- rocmPackages.rocrand
- rocmPackages.rocshmem
- rocmPackages.rocsolver
- rocmPackages.rocsparse
- rocmPackages.rocthrust
- rocmPackages.roctracer
- rocmPackages.rocwmma
- rocmPackages.rpp (rocmPackages.rpp-hip)
- rocmPackages.rpp-cpu
- rocmPackages.tensile
- stable-diffusion-cpp-rocm
- zluda

---

python313Packages.torchWithRocm
<pre>

Optional package hipsparselt not found
hipblaslt is using scale pointer outer vec
ROCm is enabled.
CMake Warning at aten/src/ATen/CMakeLists.txt:235 (message):
  Building CK for multiple archs can increase build time considerably!

          Consider setting PYTORCH_ROCM_ARCH env var value as the gfx arch you need to build for

-- USE_ROCM_CK_SDPA is set; building PyTorch with CK SDPA enabled
-- Generating CK kernel instances...
bash: /build/pytorch/aten/src/ATen/native/transformers/hip/flash_attn/ck/add_make_kernel_pt.sh: /bin/bash: bad interpreter: No such file or directory
CMake Error at aten/src/ATen/native/transformers/hip/flash_attn/ck/CMakeLists.txt:85 (message):
  CK Tile FMHA FAILED to change make_kernel to make_kernel_pt for the fwd
  pass

-- Configuring incomplete, errors occurred!</pre>
