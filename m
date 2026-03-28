From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages: 7.2.0 -> 7.2.1
Date: Sat, 28 Mar 2026 18:16:03 +0000
Message-ID: <504146.c4148554945@nixpkgs.nixlore.dev>
In-Reply-To: <504146@nixpkgs.nixlore.dev>
References: <504146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504146#issuecomment-4148554945
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
  66/66 srcs < 3 GiB
  81/81 packages < 3 GiB
  10/12 tests passed
  10/11 impure tests passed

Successes:
  - pkgsRocm.python3Packages.torch == python3Packages.torchWithRocm
  - /nix/store/9sf2r9avx3k71nxzyhnw5wwv1p24z7mz-source#rocmPackages.aotriton.tests.ld-preload-into-hello
  - /nix/store/9sf2r9avx3k71nxzyhnw5wwv1p24z7mz-source#rocmPackages.miopen.tests.can-load-models
  - /nix/store/9sf2r9avx3k71nxzyhnw5wwv1p24z7mz-source#rocmPackages.miopen-hip.tests.can-load-models
  - /nix/store/9sf2r9avx3k71nxzyhnw5wwv1p24z7mz-source#rocmPackages.rocm-tests.tests.ollama
  - /nix/store/9sf2r9avx3k71nxzyhnw5wwv1p24z7mz-source#rocmPackages.rocm-tests.tests.rocmPackagesDerivations
  - /nix/store/9sf2r9avx3k71nxzyhnw5wwv1p24z7mz-source#rocmPackages.rocm-tests.tests.torch
  - /nix/store/9sf2r9avx3k71nxzyhnw5wwv1p24z7mz-source#rocmPackages.rocmClangStdenv.tests.inputDerivationRequiredSystemFeatures
  - /nix/store/9sf2r9avx3k71nxzyhnw5wwv1p24z7mz-source#rocmPackages.rocmClangStdenv.tests.succeedOnFailure
  - /nix/store/9sf2r9avx3k71nxzyhnw5wwv1p24z7mz-source#rocmPackages.stdenv.tests.inputDerivationRequiredSystemFeatures
  - /nix/store/9sf2r9avx3k71nxzyhnw5wwv1p24z7mz-source#rocmPackages.stdenv.tests.succeedOnFailure
  - /nix/store/9sf2r9avx3k71nxzyhnw5wwv1p24z7mz-source#rocmPackages.clr.impureTests.generic-arch
  - /nix/store/9sf2r9avx3k71nxzyhnw5wwv1p24z7mz-source#rocmPackages.clr.impureTests.hiprtc-type-traits
  - /nix/store/9sf2r9avx3k71nxzyhnw5wwv1p24z7mz-source#rocmPackages.clr.impureTests.isa-compat
  - /nix/store/9sf2r9avx3k71nxzyhnw5wwv1p24z7mz-source#rocmPackages.clr.impureTests.opencl-cts
  - /nix/store/9sf2r9avx3k71nxzyhnw5wwv1p24z7mz-source#rocmPackages.clr.impureTests.rocm-smi
  - /nix/store/9sf2r9avx3k71nxzyhnw5wwv1p24z7mz-source#rocmPackages.migraphx.impureTests.migraphx-driver
  - /nix/store/9sf2r9avx3k71nxzyhnw5wwv1p24z7mz-source#rocmPackages.miopen.impureTests.conv
  - /nix/store/9sf2r9avx3k71nxzyhnw5wwv1p24z7mz-source#rocmPackages.miopen.impureTests.pool
  - /nix/store/9sf2r9avx3k71nxzyhnw5wwv1p24z7mz-source#rocmPackages.miopen-hip.impureTests.conv
  - /nix/store/9sf2r9avx3k71nxzyhnw5wwv1p24z7mz-source#rocmPackages.miopen-hip.impureTests.pool
  - llama-cpp inference test
  - torch-triton-tests

Warnings: 0
Failures: 3

Failures:
  - Test /nix/store/9sf2r9avx3k71nxzyhnw5wwv1p24z7mz-source#rocmPackages.hipblas.tests.hipblas-tested failed to build
  - Test /nix/store/9sf2r9avx3k71nxzyhnw5wwv1p24z7mz-source#rocmPackages.rccl.tests.rccl failed to build
  - Impure test /nix/store/9sf2r9avx3k71nxzyhnw5wwv1p24z7mz-source#rocmPackages.clr.impureTests.spirv failed to run                                                                                                                   
```
Failures aren't new against 7.2.x, so not blocking.
