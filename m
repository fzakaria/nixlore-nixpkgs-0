From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightgbm: 4.6.0 -> 4.7.0
Date: Fri, 18 Sep 2026 13:22:01 +0000
Message-ID: <564546.c5730606231@nixpkgs.nixlore.dev>
In-Reply-To: <564546@nixpkgs.nixlore.dev>
References: <564546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564546#issuecomment-5730606231
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 564546 --extra-nixpkgs-config '{ allowUnfree = true; cudaSupport = true; }'`
Commit: `09708a1fcdbbbb7f63458ebd9621a6d44ff60189`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- lightgbm

  ✅ 2 packages built:

- python314Packages.lightgbm
- python313Packages.lightgbm

---

lightgbm
<pre>-- The CUDA compiler identification is NVIDIA 12.9.86 with host compiler GNU 14.4.0
-- Detecting CUDA compiler ABI info
-- Detecting CUDA compiler ABI info - done
-- Check for working CUDA compiler: /nix/store/bvnq6ml5kavqxpf41xpb2w6ix9d2b5pr-cuda-merged-12.9/bin/nvcc - skipped
-- Detecting CUDA compile features
-- Detecting CUDA compile features - done
-- Found OpenMP_C: -fopenmp (found version &quot;4.5&quot;)
-- Found OpenMP_CXX: -fopenmp (found version &quot;4.5&quot;)
-- Found OpenMP_CUDA: -fopenmp (found version &quot;4.5&quot;)
-- Found OpenMP: TRUE (found version &quot;4.5&quot;)
-- Using nccl library: NCCL_LIBRARY-NOTFOUND
CMake Error at /nix/store/c3bm9h7k398cmg00d4rss6hcxkl2zbl2-cmake-4.4.2/share/cmake-4.4/Modules/FindPackageHandleStandardArgs.cmake:290 (message):
  Could NOT find NCCL (missing: NCCL_INCLUDE_DIR NCCL_LIBRARY)
Call Stack (most recent call first):
  /nix/store/c3bm9h7k398cmg00d4rss6hcxkl2zbl2-cmake-4.4.2/share/cmake-4.4/Modules/FindPackageHandleStandardArgs.cmake:654 (_FPHSA_FAILURE_MESSAGE)
  cmake/modules/FindNCCL.cmake:69 (find_package_handle_standard_args)
  CMakeLists.txt:243 (find_package)

-- Configuring incomplete, errors occurred!</pre>
