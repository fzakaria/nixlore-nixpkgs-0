From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] intel-llvm: unstable-2025-11-14 -> 7.0.0
Date: Tue, 04 Aug 2026 00:05:11 +0000
Message-ID: <546860.c5173041401@nixpkgs.nixlore.dev>
In-Reply-To: <546860@nixpkgs.nixlore.dev>
References: <546860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546860#issuecomment-5173041401
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those build failures were just my PC OOM-killing builds :sweat_smile:

> ## `nixpkgs-review` result
>
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
>
> Command: `nixpkgs-review pr 546860 --additional-package pkgsCuda.intel-llvm.tests.onedpl --additional-package pkgsRocm.intel-llvm.tests.onedpl --additional-package intel-llvm.tests.sycl-compile-native_cpu --additional-package intel-llvm --additional-package pkgsRocm.intel-llvm.tests.sycl-compile-spir64 --additional-package pkgsCuda.intel-llvm.tests.sycl-compile-native_cpu --additional-package intel-llvm.tests.sycl-compile-spir64 --additional-package pkgsRocm.intel-llvm.tests.sycl-compile-native_cpu --additional-package pkgsRocm.intel-llvm.tests.sycl-compile-amdgcn-amd-amdhsa --additional-package pkgsCuda.intel-llvm.tests.sycl-compile-spir64 --additional-package pkgsCuda.intel-llvm.tests.sycl-compile-nvptx64-nvidia-cuda --additional-package pkgsRocm.intel-llvm --additional-package intel-llvm.tests.onedpl --additional-package pkgsCuda.intel-llvm`
> Commit: `acf78390b21c94a3ffa59615dfb48af2de20aacd`
>
> ---
> ### `x86_64-linux`
>
>   :x: 10 packages failed to build:
>
>
- intel-llvm
>
- onedpl (intel-llvm.tests.onedpl)
>
- intel-llvm.tests.sycl-compile-native_cpu
>
- intel-llvm.tests.sycl-compile-spir64
>
- intelLlvmStdenv
>
- pkgsRocm.intel-llvm
>
- pkgsRocm.intel-llvm.tests.onedpl
>
- pkgsRocm.intel-llvm.tests.sycl-compile-amdgcn-amd-amdhsa
>
- pkgsRocm.intel-llvm.tests.sycl-compile-native_cpu
>
- pkgsRocm.intel-llvm.tests.sycl-compile-spir64
>
>
>
>   :white_check_mark: 5 packages built:
>
>
- pkgsCuda.intel-llvm
>
- pkgsCuda.intel-llvm.tests.onedpl
>
- pkgsCuda.intel-llvm.tests.sycl-compile-native_cpu
>
- pkgsCuda.intel-llvm.tests.sycl-compile-nvptx64-nvidia-cuda
>
- pkgsCuda.intel-llvm.tests.sycl-compile-spir64
>
>
>
>
