From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: put SYCL headers on the clang++ command line
Date: Wed, 11 Nov 2026 13:18:37 +0000
Message-ID: <583926.c6796889793@nixpkgs.nixlore.dev>
In-Reply-To: <583926@nixpkgs.nixlore.dev>
References: <583926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583926#issuecomment-6796889793
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583926 --tests`
Commit: `2259488000139723b3d715f66395508e5f37d2cd`

---
### `x86_64-linux`

  ✅ 8 tests built:

- intelLlvmStdenv.tests.inputDerivationRequiredSystemFeatures
- intelLlvmStdenv.tests.succeedOnFailure
- intel-llvm.tests.sycl-compile-spir64-without-setup-cflags
- intel-llvm.tests.sycl-compile-native_cpu
- intel-llvm.tests.sycl-compile-spir64
- intel-llvm.tests.sycl-compile-spir64-new-offload-driver
- blender-oneapi.tests.render
- blender-oneapi.tests.tester-cudaAvailable

  ✅ 6 packages built:

- intel-llvm
- oneMath
- onedpl (intel-llvm.tests.onedpl)
- intelLlvmStdenv
- generic-sycl-components
- blender-oneapi
