From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: use dynamic linking
Date: Mon, 07 Dec 2026 04:09:46 +0000
Message-ID: <598590.c7471471224@nixpkgs.nixlore.dev>
In-Reply-To: <598590@nixpkgs.nixlore.dev>
References: <598590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598590#issuecomment-7471471224
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598590 --pkgs=pkgsRocm --tests --skip-package pkgsRocm.blender-oneapi`
Commit: `f1b39a1a102958faacbd6fd7ca3ceffe37847549`

---
### `x86_64-linux`

  ✅ 6 tests built:

- pkgsRocm.intel-llvm.tests.sycl-compile-spir64
- pkgsRocm.intel-llvm.tests.sycl-compile-spir64-new-offload-driver
- pkgsRocm.intelLlvmStdenv.tests.succeedOnFailure
- pkgsRocm.intelLlvmStdenv.tests.inputDerivationRequiredSystemFeatures
- pkgsRocm.intel-llvm.tests.sycl-compile-native_cpu
- pkgsRocm.intel-llvm.tests.sycl-compile-amdgcn-amd-amdhsa

  ✅ 5 packages built:

- pkgsRocm.intel-llvm
- pkgsRocm.intelLlvmStdenv
- pkgsRocm.generic-sycl-components
- pkgsRocm.onedpl (pkgsRocm.intel-llvm.tests.onedpl)
- pkgsRocm.oneMath
