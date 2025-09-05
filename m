From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rocmPackages: add gfx1151 to gpuTargets
Date: Fri, 05 Sep 2025 22:22:06 +0000
Message-ID: <440359.c3259917695@nixpkgs.nixlore.dev>
In-Reply-To: <440359@nixpkgs.nixlore.dev>
References: <440359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440359#issuecomment-3259917695
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 440359`
Commit: `f781c49241ca98808eb7d36f0316bc771e562d34`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- python312Packages.torchWithRocm
- python312Packages.torchWithRocm.cxxdev
- python312Packages.torchWithRocm.dev
- python312Packages.torchWithRocm.dist
- python312Packages.torchWithRocm.lib
- python313Packages.torchWithRocm
- python313Packages.torchWithRocm.cxxdev
- python313Packages.torchWithRocm.dev
- python313Packages.torchWithRocm.dist
- python313Packages.torchWithRocm.lib
- rocmPackages.mivisionx (rocmPackages.mivisionx-hip, rocmPackages_6.mivisionx, rocmPackages_6.mivisionx-hip)
- rocmPackages.mivisionx-cpu (rocmPackages_6.mivisionx-cpu)

  :white_check_mark: 23 packages built:

- llama-cpp-rocm
- magma (magma-hip)
- magma.test (magma-hip.test)
- ollama-rocm
- rocmPackages.aotriton (rocmPackages_6.aotriton)
- rocmPackages.hipblas (rocmPackages_6.hipblas)
- rocmPackages.hipfft (rocmPackages_6.hipfft)
- rocmPackages.hipsolver (rocmPackages_6.hipsolver)
- rocmPackages.hipsparse (rocmPackages_6.hipsparse)
- rocmPackages.migraphx (rocmPackages_6.migraphx)
- rocmPackages.miopen (rocmPackages.miopen-hip, rocmPackages_6.miopen, rocmPackages_6.miopen-hip)
- rocmPackages.rccl (rocmPackages_6.rccl)
- rocmPackages.rccl-tests (rocmPackages_6.rccl-tests)
- rocmPackages.rccl-tests.test (rocmPackages_6.rccl-tests.test)
- rocmPackages.rocalution (rocmPackages_6.rocalution)
- rocmPackages.rocblas (rocmPackages_6.rocblas)
- rocmPackages.rocfft (rocmPackages_6.rocfft)
- rocmPackages.rocmPath (rocmPackages_6.rocmPath)
- rocmPackages.rocprofiler (rocmPackages_6.rocprofiler)
- rocmPackages.rocprofiler-register (rocmPackages_6.rocprofiler-register)
- rocmPackages.rocsolver (rocmPackages_6.rocsolver)
- rocmPackages.rocsparse (rocmPackages_6.rocsparse)
- zluda

---

Error logs: `x86_64-linux`

python312Packages.torchWithRocm
<pre>In file included from /nix/store/6xw3mk1ljl70x2dz9nk9n1bffv40fmvz-hipcub-6.3.3/include/hipcub/hipcub.hpp:36:
In file included from /nix/store/6xw3mk1ljl70x2dz9nk9n1bffv40fmvz-hipcub-6.3.3/include/hipcub/backend/rocprim/hipcub.hpp:59:
In file included from /nix/store/6xw3mk1ljl70x2dz9nk9n1bffv40fmvz-hipcub-6.3.3/include/hipcub/backend/rocprim/device/device_reduce.hpp:36:
In file included from /nix/store/6xw3mk1ljl70x2dz9nk9n1bffv40fmvz-hipcub-6.3.3/include/hipcub/backend/rocprim/device/../iterator/arg_index_input_iterator.hpp:35:
/nix/store/6xw3mk1ljl70x2dz9nk9n1bffv40fmvz-hipcub-6.3.3/include/hipcub/backend/rocprim/device/../iterator/iterator_category.hpp:41:11: warning: missing &#x27;typename&#x27; prior to dependent type name std::conditional&lt;AnySystemTag, thrust::any_system_tag, thrust::device_system_tag&gt;::type; implicit &#x27;typename&#x27; is a C++20 extension [-Wc++20-extensions]
   41 |         = std::conditional&lt;AnySystemTag, thrust::any_system_tag, thrust::device_system_tag&gt;::type;
      |           ^
      |           typename
In file included from /build/pytorch/aten/src/ATen/native/hip/SortStable.hip:11:
In file included from /build/pytorch/aten/src/ATen/hip/cub.cuh:28:
In file included from /nix/store/6xw3mk1ljl70x2dz9nk9n1bffv40fmvz-hipcub-6.3.3/include/hipcub/hipcub.hpp:36:
In file included from /nix/store/6xw3mk1ljl70x2dz9nk9n1bffv40fmvz-hipcub-6.3.3/include/hipcub/backend/rocprim/hipcub.hpp:69:
/nix/store/6xw3mk1ljl70x2dz9nk9n1bffv40fmvz-hipcub-6.3.3/include/hipcub/backend/rocprim/grid/grid_barrier.hpp:168:9: warning: ignoring return value of function declared with &#x27;nodiscard&#x27; attribute [-Wunused-result]
  168 |         HostReset();
      |         ^~~~~~~~~
5 warnings generated when compiling for host.
Job completed: /build/pytorch/build/caffe2/CMakeFiles/torch_hip.dir/__/aten/src/ATen/native/hip/./torch_hip_generated_SortStable.hip.o
ninja: build stopped: subcommand failed.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>
