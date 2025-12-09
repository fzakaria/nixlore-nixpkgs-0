From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] rocmPackages: 6.4.3 -> 7.0.2
Date: Tue, 09 Dec 2025 19:16:42 +0000
Message-ID: <469378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469378
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For #462424

Bumping to 7.0.x first, 7.1.x will be separate.

Upstream patches raised:

- https://github.com/ROCm/rocm-systems/pull/2423
- https://github.com/ROCm/rocm-systems/pull/2424
## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 469378`
Commit: `c393d4f2a452ac047c10e7fceba4e3f646e51fb4`

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 126 packages built:

- adaptivecpp
- adaptivecppWithCuda
- adaptivecppWithRocm
- blender-hip
- btop-rocm
- llama-cpp-rocm
- magma (magma-hip)
- magma-cuda-static
- magma-cuda-static.test
- magma.test (magma-hip.test)
- ollama-rocm
- opensplat
- opensplatWithCuda
- opensplatWithRocm
- python313Packages.torchWithCuda
- python313Packages.torchWithCuda.cxxdev
- python313Packages.torchWithCuda.dev
- python313Packages.torchWithCuda.dist
- python313Packages.torchWithCuda.lib
- python313Packages.torchWithRocm
- python313Packages.torchWithRocm.cxxdev
- python313Packages.torchWithRocm.dev
- python313Packages.torchWithRocm.dist
- python313Packages.torchWithRocm.lib
- python314Packages.torchWithCuda
- python314Packages.torchWithCuda.cxxdev
- python314Packages.torchWithCuda.dev
- python314Packages.torchWithCuda.dist
- python314Packages.torchWithCuda.lib
- python314Packages.torchWithRocm
- python314Packages.torchWithRocm.cxxdev
- python314Packages.torchWithRocm.dev
- python314Packages.torchWithRocm.dist
- python314Packages.torchWithRocm.lib
- rocmPackages.amdsmi
- rocmPackages.aotriton
- rocmPackages.aotriton.debug
- rocmPackages.aqlprofile
- rocmPackages.ck4inductor
- rocmPackages.ck4inductor.dist
- rocmPackages.clang (rocmPackages.llvm.clang, rocmPackages.llvm.rocm-toolchain, rocmPackages.rocm-toolchain)
- rocmPackages.clr
- rocmPackages.clr.debug
- rocmPackages.clr.icd
- rocmPackages.composable_kernel
- rocmPackages.half
- rocmPackages.hip-common
- rocmPackages.hipblas
- rocmPackages.hipblas-common
- rocmPackages.hipblaslt
- rocmPackages.hipblaslt.benchmark
- rocmPackages.hipcc
- rocmPackages.hipcub
- rocmPackages.hipfft
- rocmPackages.hipfort
- rocmPackages.hipify
- rocmPackages.hiprand
- rocmPackages.hiprt
- rocmPackages.hipsolver
- rocmPackages.hipsparse
- rocmPackages.hsakmt (rocmPackages.rocm-runtime)
- rocmPackages.hsakmt.debug (rocmPackages.rocm-runtime.debug)
- rocmPackages.llvm.bintools
- rocmPackages.llvm.clang-unwrapped
- rocmPackages.llvm.clang-unwrapped.debug
- rocmPackages.llvm.clang-unwrapped.dev
- rocmPackages.llvm.clang-unwrapped.lib
- rocmPackages.llvm.clang-unwrapped.python
- rocmPackages.llvm.compiler-rt (rocmPackages.llvm.compiler-rt-libc)
- rocmPackages.llvm.compiler-rt.dev (rocmPackages.llvm.compiler-rt-libc.dev)
- rocmPackages.llvm.libcxx
- rocmPackages.llvm.libcxx.dev
- rocmPackages.llvm.lld
- rocmPackages.llvm.lld.dev
- rocmPackages.llvm.lld.lib
- rocmPackages.llvm.llvm
- rocmPackages.llvm.llvm.dev
- rocmPackages.llvm.llvm.lib
- rocmPackages.llvm.llvm.python
- rocmPackages.openmp (rocmPackages.llvm.openmp)
- rocmPackages.openmp.dev (rocmPackages.llvm.openmp.dev)
- rocmPackages.stdenv (rocmPackages.rocmClangStdenv)
- rocmPackages.migraphx
- rocmPackages.miopen (rocmPackages.miopen-hip)
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip)
- rocmPackages.mivisionx-cpu
- rocmPackages.mpi (rocmPackages.openmpi)
- rocmPackages.mpi.dev (rocmPackages.openmpi.dev)
- rocmPackages.mpi.man (rocmPackages.openmpi.man)
- rocmPackages.mscclpp
- rocmPackages.rccl
- rocmPackages.rdc
- rocmPackages.rdc.doc
- rocmPackages.rocalution
- rocmPackages.rocblas
- rocmPackages.rocblas.benchmark
- rocmPackages.rocblas.test
- rocmPackages.rocdbgapi
- rocmPackages.rocdbgapi.doc
- rocmPackages.rocfft
- rocmPackages.rocgdb
- rocmPackages.rocm-bandwidth-test
- rocmPackages.rocm-cmake
- rocmPackages.rocm-comgr
- rocmPackages.rocm-core
- rocmPackages.rocm-device-libs
- rocmPackages.rocm-smi
- rocmPackages.rocm-tests
- rocmPackages.rocminfo
- rocmPackages.rocmlir (rocmPackages.rocmlir-rock)
- rocmPackages.rocprim
- rocmPackages.rocprofiler
- rocmPackages.rocprofiler-register
- rocmPackages.rocr-debug-agent
- rocmPackages.rocrand
- rocmPackages.rocsolver
- rocmPackages.rocsparse
- rocmPackages.rocthrust
- rocmPackages.roctracer
- rocmPackages.rocwmma
- rocmPackages.rpp (rocmPackages.rpp-hip)
- rocmPackages.rpp-cpu
- rocmPackages.tensile
- rocmPackages.tensile.dist
- stable-diffusion-cpp-rocm
- zluda

Per commit rebuilds:

- 2ecb8730de10 (+0    -0    ~0   ) makeImpureTest: preserve NIXPKGS_ALLOW_UNFREE env var in sudo call
- 209b9e215cee (+0    -0    ~91  ) rocmPackages: 6.4.3 -> 7.0.1
- 08acac06160a (+0    -0    ~89  ) rocmPackages: 7.0.1 -> 7.0.2
- 42390a6e678f (+0    -0    ~1   ) rocmPackages.rdc: fix upstream CMake issues with build types and libcap include
- bed4cc638b72 (+0    -0    ~3   ) rocmPackages.migraphx: fix unicode minus sign breaking CArrays embed
- 50ef4960c7d6 (+0    -0    ~0   ) rocmPackages.clr: add HIP impure tests for generic-arch and isa-compat
- 144aaaf5fd1c (+0    -0    ~0   ) zluda: use finalAttrs
- e8a3c343fedd (+0    -0    ~1   ) zluda: 4-unstable-2025-01-28 -> 6-preview.45
- 5550c52f9f60 (+0    -0    ~3   ) rocmPackages.aotriton: 0.10b -> 0.11.1b
- a19b6609855f (+0    -0    ~1   ) rocmPackages.hiprt: 2.5.a21e075.3 -> 3.0.3.a1525e7
- f5a7a6ae53c2 (+0    -0    ~0   ) blender-hip: manual backport of hiprt 3 support
- 3d8704b9a287 (+1    -0    ~1   ) opensplat: add ROCm support

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [x] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---

Add a :+1: [reaction] to [pull requests you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[pull requests you find important]: https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/469378
base-commit: 6348b5b52e4b9d0f8aa0228853d7c51c8f72a713
