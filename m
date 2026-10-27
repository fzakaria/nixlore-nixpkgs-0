From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-llvm: 7.1.1 -> 7.2.0
Date: Tue, 27 Oct 2026 16:11:50 +0000
Message-ID: <578539.c6447116917@nixpkgs.nixlore.dev>
In-Reply-To: <578539@nixpkgs.nixlore.dev>
References: <578539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578539#issuecomment-6447116917
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578539 --tests`
Commit: `518ca91184a900d8b62473191587a6c7d9e372e8`

---
### `x86_64-linux`

  ✅ 7 tests built:

- intel-llvm.tests.sycl-compile-native_cpu
- intel-llvm.tests.sycl-compile-spir64
- intel-llvm.tests.sycl-compile-spir64-new-offload-driver
- intelLlvmStdenv.tests.inputDerivationRequiredSystemFeatures
- intelLlvmStdenv.tests.succeedOnFailure
- blender-oneapi.tests.tester-cudaAvailable
- blender-oneapi.tests.render

  ✅ 7 packages built:

- intel-llvm
- generic-sycl-components
- intelLlvmStdenv
- oneMath
- onedpl (intel-llvm.tests.onedpl)
- unified-memory-framework
- blender-oneapi
