From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] rocmPackages.rocprofiler-sdk: init at 7.2.1
Date: Tue, 07 Apr 2026 21:02:40 +0000
Message-ID: <506820.c4202188407@nixpkgs.nixlore.dev>
In-Reply-To: <506820@nixpkgs.nixlore.dev>
References: <506820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506820#issuecomment-4202188407
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No newly failing impureTests/tests from this.
```
=== SUMMARY ===
  67/67 srcs < 3 GiB
  82/82 packages < 3 GiB
  10/12 tests passed
  10/11 impure tests passed

Successes:
  - pkgsRocm.python3Packages.torch == python3Packages.torchWithRocm
  - /nix/store/jlnxrsrf8rm6n6d1h03yi7vkyjx5walr-source#rocmPackages.aotriton.tests.ld-preload-into-hello
  - /nix/store/jlnxrsrf8rm6n6d1h03yi7vkyjx5walr-source#rocmPackages.miopen.tests.can-load-models
  - /nix/store/jlnxrsrf8rm6n6d1h03yi7vkyjx5walr-source#rocmPackages.miopen-hip.tests.can-load-models
  - /nix/store/jlnxrsrf8rm6n6d1h03yi7vkyjx5walr-source#rocmPackages.rocm-tests.tests.ollama
  - /nix/store/jlnxrsrf8rm6n6d1h03yi7vkyjx5walr-source#rocmPackages.rocm-tests.tests.rocmPackagesDerivations
  - /nix/store/jlnxrsrf8rm6n6d1h03yi7vkyjx5walr-source#rocmPackages.rocm-tests.tests.torch
  - /nix/store/jlnxrsrf8rm6n6d1h03yi7vkyjx5walr-source#rocmPackages.rocmClangStdenv.tests.inputDerivationRequiredSystemFeatures
  - /nix/store/jlnxrsrf8rm6n6d1h03yi7vkyjx5walr-source#rocmPackages.rocmClangStdenv.tests.succeedOnFailure
  - /nix/store/jlnxrsrf8rm6n6d1h03yi7vkyjx5walr-source#rocmPackages.stdenv.tests.inputDerivationRequiredSystemFeatures
  - /nix/store/jlnxrsrf8rm6n6d1h03yi7vkyjx5walr-source#rocmPackages.stdenv.tests.succeedOnFailure
  - /nix/store/jlnxrsrf8rm6n6d1h03yi7vkyjx5walr-source#rocmPackages.clr.impureTests.generic-arch
  - /nix/store/jlnxrsrf8rm6n6d1h03yi7vkyjx5walr-source#rocmPackages.clr.impureTests.hiprtc-type-traits
  - /nix/store/jlnxrsrf8rm6n6d1h03yi7vkyjx5walr-source#rocmPackages.clr.impureTests.isa-compat
  - /nix/store/jlnxrsrf8rm6n6d1h03yi7vkyjx5walr-source#rocmPackages.clr.impureTests.opencl-cts
  - /nix/store/jlnxrsrf8rm6n6d1h03yi7vkyjx5walr-source#rocmPackages.clr.impureTests.rocm-smi
  - /nix/store/jlnxrsrf8rm6n6d1h03yi7vkyjx5walr-source#rocmPackages.migraphx.impureTests.migraphx-driver
  - /nix/store/jlnxrsrf8rm6n6d1h03yi7vkyjx5walr-source#rocmPackages.miopen.impureTests.conv
  - /nix/store/jlnxrsrf8rm6n6d1h03yi7vkyjx5walr-source#rocmPackages.miopen.impureTests.pool
  - /nix/store/jlnxrsrf8rm6n6d1h03yi7vkyjx5walr-source#rocmPackages.miopen-hip.impureTests.conv
  - /nix/store/jlnxrsrf8rm6n6d1h03yi7vkyjx5walr-source#rocmPackages.miopen-hip.impureTests.pool
  - llama-cpp inference test
  - torch-triton-tests

Warnings: 0
Failures: 3

Failures:
  - Test /nix/store/jlnxrsrf8rm6n6d1h03yi7vkyjx5walr-source#rocmPackages.hipblas.tests.hipblas-tested failed to build
  - Test /nix/store/jlnxrsrf8rm6n6d1h03yi7vkyjx5walr-source#rocmPackages.rccl.tests.rccl failed to build
  - Impure test /nix/store/jlnxrsrf8rm6n6d1h03yi7vkyjx5walr-source#rocmPackages.clr.impureTests.spirv failed to run
```
