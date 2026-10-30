From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] intel-llvm: 7.1.1 -> 7.2.0
Date: Fri, 30 Oct 2026 01:24:07 +0000
Message-ID: <578539.c6512614122@nixpkgs.nixlore.dev>
In-Reply-To: <578539@nixpkgs.nixlore.dev>
References: <578539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578539#issuecomment-6512614122
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578539 --tests`
Commit: `4029bcf933434911d9bf18116b13d260f7a44013`

---
### `x86_64-linux`

  ✅ 7 tests built:

- intel-llvm.tests.sycl-compile-native_cpu
- intel-llvm.tests.sycl-compile-spir64-new-offload-driver
- intelLlvmStdenv.tests.inputDerivationRequiredSystemFeatures
- intelLlvmStdenv.tests.succeedOnFailure
- intel-llvm.tests.sycl-compile-spir64
- blender-oneapi.tests.render
- blender-oneapi.tests.tester-cudaAvailable

  ✅ 6 packages built:

- generic-sycl-components
- onedpl (intel-llvm.tests.onedpl)
- intel-llvm
- intelLlvmStdenv
- oneMath
- blender-oneapi
