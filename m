From: "recutita" <recutita@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: put SYCL headers on the clang++ command line
Date: Wed, 11 Nov 2026 14:39:12 +0000
Message-ID: <583926.c6798751920@nixpkgs.nixlore.dev>
In-Reply-To: <583926@nixpkgs.nixlore.dev>
References: <583926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583926#issuecomment-6798751920
X-GitHub-Login: recutita
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583926 --tests`
Commit: `9045700344b8ff25a5d0d3b78957756670b6fadb`

---
### `x86_64-linux`

  ✅ 8 tests built:

- intel-llvm.tests.sycl-compile-native_cpu
- intel-llvm.tests.sycl-compile-spir64
- intel-llvm.tests.sycl-compile-spir64-new-offload-driver
- intel-llvm.tests.sycl-compile-spir64-without-setup-cflags
- intelLlvmStdenv.tests.inputDerivationRequiredSystemFeatures
- intelLlvmStdenv.tests.succeedOnFailure
- blender-oneapi.tests.render
- blender-oneapi.tests.tester-cudaAvailable

  ✅ 6 packages built:

- intel-llvm
- intelLlvmStdenv
- oneMath
- generic-sycl-components
- onedpl (intel-llvm.tests.onedpl)
- blender-oneapi
