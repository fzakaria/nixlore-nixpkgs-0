From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: 7.1.0 -> 7.1.1
Date: Tue, 22 Sep 2026 10:02:54 +0000
Message-ID: <565783.c5774597131@nixpkgs.nixlore.dev>
In-Reply-To: <565783@nixpkgs.nixlore.dev>
References: <565783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565783#issuecomment-5774597131
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 565783 --additional-package pkgsRocm.intel-llvm.tests.onedpl --additional-package pkgsCuda.intel-llvm.tests.sycl-compile-native_cpu --additional-package intel-llvm.tests.sycl-compile-spir64 --additional-package intel-llvm --additional-package pkgsRocm.intel-llvm --additional-package pkgsCuda.intel-llvm.tests.sycl-compile-spir64 --additional-package intel-llvm.tests.sycl-compile-native_cpu --additional-package pkgsRocm.intel-llvm.tests.sycl-compile-native_cpu --additional-package pkgsRocm.intel-llvm.tests.sycl-compile-spir64 --additional-package pkgsCuda.intel-llvm.tests.onedpl --additional-package pkgsCuda.intel-llvm --additional-package intel-llvm.tests.onedpl --additional-package pkgsCuda.intel-llvm.tests.sycl-compile-nvptx64-nvidia-cuda --additional-package pkgsRocm.intel-llvm.tests.sycl-compile-amdgcn-amd-amdhsa`
Commit: `c01fafd5bd387e6998c78a9616b6dd5f3d735f3d`

---
### `x86_64-linux`

  ✅ 10 tests built:

- intel-llvm.tests.sycl-compile-spir64
- intel-llvm.tests.sycl-compile-native_cpu
- pkgsCuda.intel-llvm.tests.onedpl
- pkgsCuda.intel-llvm.tests.sycl-compile-nvptx64-nvidia-cuda
- pkgsCuda.intel-llvm.tests.sycl-compile-native_cpu
- pkgsCuda.intel-llvm.tests.sycl-compile-spir64
- pkgsRocm.intel-llvm.tests.sycl-compile-amdgcn-amd-amdhsa
- pkgsRocm.intel-llvm.tests.sycl-compile-spir64
- pkgsRocm.intel-llvm.tests.sycl-compile-native_cpu
- pkgsRocm.intel-llvm.tests.onedpl

  ✅ 7 packages built:

- intel-llvm
- generic-sycl-components
- intelLlvmStdenv
- oneMath
- onedpl (intel-llvm.tests.onedpl)
- pkgsCuda.intel-llvm
- pkgsRocm.intel-llvm
