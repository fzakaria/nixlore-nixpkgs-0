From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: put SYCL headers on the clang++ command line
Date: Wed, 11 Nov 2026 13:18:44 +0000
Message-ID: <583926.c6796892689@nixpkgs.nixlore.dev>
In-Reply-To: <583926@nixpkgs.nixlore.dev>
References: <583926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583926#issuecomment-6796892689
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583926 --pkgs=pkgsCuda --tests --skip-package pkgsCuda.blender-oneapi`
Commit: `2259488000139723b3d715f66395508e5f37d2cd`

---
### `x86_64-linux`

  ✅ 7 tests built:

- pkgsCuda.intel-llvm.tests.sycl-compile-nvptx64-nvidia-cuda
- pkgsCuda.intelLlvmStdenv.tests.succeedOnFailure
- pkgsCuda.intel-llvm.tests.sycl-compile-spir64-new-offload-driver
- pkgsCuda.intel-llvm.tests.sycl-compile-spir64-without-setup-cflags
- pkgsCuda.intel-llvm.tests.sycl-compile-native_cpu
- pkgsCuda.intelLlvmStdenv.tests.inputDerivationRequiredSystemFeatures
- pkgsCuda.intel-llvm.tests.sycl-compile-spir64

  ✅ 5 packages built:

- pkgsCuda.intel-llvm
- pkgsCuda.intelLlvmStdenv
- pkgsCuda.onedpl (pkgsCuda.intel-llvm.tests.onedpl)
- pkgsCuda.generic-sycl-components
- pkgsCuda.oneMath
