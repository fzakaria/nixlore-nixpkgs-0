From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] intel-llvm: put SYCL headers on the clang++ command line
Date: Wed, 11 Nov 2026 13:18:41 +0000
Message-ID: <583926.c6796891260@nixpkgs.nixlore.dev>
In-Reply-To: <583926@nixpkgs.nixlore.dev>
References: <583926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583926#issuecomment-6796891260
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 583926 --pkgs=pkgsRocm --tests --skip-package pkgsRocm.blender-oneapi`
Commit: `2259488000139723b3d715f66395508e5f37d2cd`

---
### `x86_64-linux`

  ✅ 7 tests built:

- pkgsRocm.intel-llvm.tests.sycl-compile-amdgcn-amd-amdhsa
- pkgsRocm.intel-llvm.tests.sycl-compile-spir64
- pkgsRocm.intel-llvm.tests.sycl-compile-spir64-new-offload-driver
- pkgsRocm.intelLlvmStdenv.tests.inputDerivationRequiredSystemFeatures
- pkgsRocm.intelLlvmStdenv.tests.succeedOnFailure
- pkgsRocm.intel-llvm.tests.sycl-compile-spir64-without-setup-cflags
- pkgsRocm.intel-llvm.tests.sycl-compile-native_cpu

  ✅ 5 packages built:

- pkgsRocm.intel-llvm
- pkgsRocm.intelLlvmStdenv
- pkgsRocm.onedpl (pkgsRocm.intel-llvm.tests.onedpl)
- pkgsRocm.oneMath
- pkgsRocm.generic-sycl-components
