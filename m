From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: 7.0.0 -> 7.0.1
Date: Sat, 22 Aug 2026 13:31:14 +0000
Message-ID: <555358.c5380670283@nixpkgs.nixlore.dev>
In-Reply-To: <555358@nixpkgs.nixlore.dev>
References: <555358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555358#issuecomment-5380670283
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: Failure was an OOM, not actual build failure

> ## `nixpkgs-review` result
>
> Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).
>
> Command: `nixpkgs-review pr 555358 --additional-package pkgsRocm.intel-llvm.tests.onedpl --additional-package pkgsRocm.intel-llvm.tests.sycl-compile-native_cpu --additional-package intel-llvm.tests.onedpl --additional-package pkgsRocm.intel-llvm.tests.sycl-compile-spir64 --additional-package intel-llvm.tests.sycl-compile-spir64 --additional-package pkgsRocm.intel-llvm --additional-package pkgsCuda.intel-llvm --additional-package intel-llvm --additional-package intel-llvm.tests.sycl-compile-native_cpu --additional-package pkgsCuda.intel-llvm.tests.sycl-compile-native_cpu --additional-package pkgsCuda.intel-llvm.tests.sycl-compile-nvptx64-nvidia-cuda --additional-package pkgsCuda.intel-llvm.tests.sycl-compile-spir64 --additional-package pkgsRocm.intel-llvm.tests.sycl-compile-amdgcn-amd-amdhsa --additional-package pkgsCuda.intel-llvm.tests.onedpl`
> Commit: `602266f7a1f714016dd32fd39e993957b28045fe`
>
> ---
> ### `x86_64-linux`
>
>   :x: 5 packages failed to build:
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
>   :white_check_mark: 12 packages built:
>
>
- generic-sycl-components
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
- oneMath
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
>
