From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: use dynamic linking
Date: Mon, 07 Dec 2026 04:13:19 +0000
Message-ID: <598590.c7471531505@nixpkgs.nixlore.dev>
In-Reply-To: <598590@nixpkgs.nixlore.dev>
References: <598590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598590#issuecomment-7471531505
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598590 --tests --skip-package blender-oneapi`
Commit: `f1b39a1a102958faacbd6fd7ca3ceffe37847549`

---
### `x86_64-linux`

  ✅ 5 tests built:

- intelLlvmStdenv.tests.succeedOnFailure
- intel-llvm.tests.sycl-compile-spir64
- intel-llvm.tests.sycl-compile-spir64-new-offload-driver
- intelLlvmStdenv.tests.inputDerivationRequiredSystemFeatures
- intel-llvm.tests.sycl-compile-native_cpu

  ✅ 5 packages built:

- generic-sycl-components
- oneMath
- onedpl (intel-llvm.tests.onedpl)
- intelLlvmStdenv
- intel-llvm
