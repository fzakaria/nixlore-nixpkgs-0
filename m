From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: use dynamic linking
Date: Mon, 07 Dec 2026 04:09:55 +0000
Message-ID: <598590.c7471473619@nixpkgs.nixlore.dev>
In-Reply-To: <598590@nixpkgs.nixlore.dev>
References: <598590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598590#issuecomment-7471473619
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598590 --pkgs=pkgsCuda --tests --skip-package pkgsCuda.blender-oneapi`
Commit: `f1b39a1a102958faacbd6fd7ca3ceffe37847549`

---
### `x86_64-linux`

  ✅ 6 tests built:

- pkgsCuda.intel-llvm.tests.sycl-compile-native_cpu
- pkgsCuda.intel-llvm.tests.sycl-compile-nvptx64-nvidia-cuda
- pkgsCuda.intelLlvmStdenv.tests.succeedOnFailure
- pkgsCuda.intel-llvm.tests.sycl-compile-spir64-new-offload-driver
- pkgsCuda.intel-llvm.tests.sycl-compile-spir64
- pkgsCuda.intelLlvmStdenv.tests.inputDerivationRequiredSystemFeatures

  ✅ 5 packages built:

- pkgsCuda.intel-llvm
- pkgsCuda.intelLlvmStdenv
- pkgsCuda.onedpl (pkgsCuda.intel-llvm.tests.onedpl)
- pkgsCuda.oneMath
- pkgsCuda.generic-sycl-components
