From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm.unified-runtime: modernize
Date: Sun, 29 Nov 2026 06:32:05 +0000
Message-ID: <594896.c7251912764@nixpkgs.nixlore.dev>
In-Reply-To: <594896@nixpkgs.nixlore.dev>
References: <594896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594896#issuecomment-7251912764
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 594896 --tests --additional-package intel-llvm.unified-runtime --skip-package blender-oneapi`
Commit: `277f935d754103c354bafbc4ce289fd224f95e1b`

---
### `x86_64-linux`

  ✅ 5 tests built:

- intelLlvmStdenv.tests.succeedOnFailure
- intel-llvm.tests.sycl-compile-spir64-new-offload-driver
- intel-llvm.tests.sycl-compile-spir64
- intel-llvm.tests.sycl-compile-native_cpu
- intelLlvmStdenv.tests.inputDerivationRequiredSystemFeatures

  ✅ 6 packages built:

- intel-llvm.unified-runtime
- generic-sycl-components
- oneMath
- onedpl (intel-llvm.tests.onedpl)
- intel-llvm
- intelLlvmStdenv
