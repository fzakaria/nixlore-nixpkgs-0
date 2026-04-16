From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocmPackages: 7.2.1 -> 7.2.2
Date: Thu, 16 Apr 2026 02:27:26 +0000
Message-ID: <510349.c4257006971@nixpkgs.nixlore.dev>
In-Reply-To: <510349@nixpkgs.nixlore.dev>
References: <510349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510349#issuecomment-4257006971
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


=== SUMMARY ===
  68/68 srcs < 3 GiB
  83/83 packages < 3 GiB
  10/12 tests passed
  14/15 impure tests passed

Successes:
  - pkgsRocm.python3Packages.torch == python3Packages.torchWithRocm
  - /nix/store/y5r5lwcgck4v9ry5px1dyn8fp6bc9k5r-source#rocmPackages.aotriton.tests.ld-preload-into-hello
  - /nix/store/y5r5lwcgck4v9ry5px1dyn8fp6bc9k5r-source#rocmPackages.miopen.tests.can-load-models
  - /nix/store/y5r5lwcgck4v9ry5px1dyn8fp6bc9k5r-source#rocmPackages.miopen-hip.tests.can-load-models
  - /nix/store/y5r5lwcgck4v9ry5px1dyn8fp6bc9k5r-source#rocmPackages.rocm-tests.tests.ollama
  - /nix/store/y5r5lwcgck4v9ry5px1dyn8fp6bc9k5r-source#rocmPackages.rocm-tests.tests.rocmPackagesDerivations
  - /nix/store/y5r5lwcgck4v9ry5px1dyn8fp6bc9k5r-source#rocmPackages.rocm-tests.tests.torch
  - /nix/store/y5r5lwcgck4v9ry5px1dyn8fp6bc9k5r-source#rocmPackages.rocmClangStdenv.tests.inputDerivationRequiredSystemFeatures
  - /nix/store/y5r5lwcgck4v9ry5px1dyn8fp6bc9k5r-source#rocmPackages.rocmClangStdenv.tests.succeedOnFailure
  - /nix/store/y5r5lwcgck4v9ry5px1dyn8fp6bc9k5r-source#rocmPackages.stdenv.tests.inputDerivationRequiredSystemFeatures
  - /nix/store/y5r5lwcgck4v9ry5px1dyn8fp6bc9k5r-source#rocmPackages.stdenv.tests.succeedOnFailure
  - /nix/store/y5r5lwcgck4v9ry5px1dyn8fp6bc9k5r-source#rocmPackages.clr.impureTests.generic-arch
  - /nix/store/y5r5lwcgck4v9ry5px1dyn8fp6bc9k5r-source#rocmPackages.clr.impureTests.hiprtc-type-traits
  - /nix/store/y5r5lwcgck4v9ry5px1dyn8fp6bc9k5r-source#rocmPackages.clr.impureTests.isa-compat
  - /nix/store/y5r5lwcgck4v9ry5px1dyn8fp6bc9k5r-source#rocmPackages.clr.impureTests.opencl-cts
  - /nix/store/y5r5lwcgck4v9ry5px1dyn8fp6bc9k5r-source#rocmPackages.clr.impureTests.rocm-smi
  - /nix/store/y5r5lwcgck4v9ry5px1dyn8fp6bc9k5r-source#rocmPackages.migraphx.impureTests.migraphx-driver
  - /nix/store/y5r5lwcgck4v9ry5px1dyn8fp6bc9k5r-source#rocmPackages.miopen.impureTests.bnorm
  - /nix/store/y5r5lwcgck4v9ry5px1dyn8fp6bc9k5r-source#rocmPackages.miopen.impureTests.conv
  - /nix/store/y5r5lwcgck4v9ry5px1dyn8fp6bc9k5r-source#rocmPackages.miopen.impureTests.dropout
  - /nix/store/y5r5lwcgck4v9ry5px1dyn8fp6bc9k5r-source#rocmPackages.miopen.impureTests.pool
  - /nix/store/y5r5lwcgck4v9ry5px1dyn8fp6bc9k5r-source#rocmPackages.miopen-hip.impureTests.bnorm
  - /nix/store/y5r5lwcgck4v9ry5px1dyn8fp6bc9k5r-source#rocmPackages.miopen-hip.impureTests.conv
  - /nix/store/y5r5lwcgck4v9ry5px1dyn8fp6bc9k5r-source#rocmPackages.miopen-hip.impureTests.dropout
  - /nix/store/y5r5lwcgck4v9ry5px1dyn8fp6bc9k5r-source#rocmPackages.miopen-hip.impureTests.pool
  - llama-cpp inference test
  - torch-triton-tests

Warnings: 0
Failures: 3

Failures:
  - Test /nix/store/y5r5lwcgck4v9ry5px1dyn8fp6bc9k5r-source#rocmPackages.hipblas.tests.hipblas-tested failed to build
  - Test /nix/store/y5r5lwcgck4v9ry5px1dyn8fp6bc9k5r-source#rocmPackages.rccl.tests.rccl failed to build
  - Impure test /nix/store/y5r5lwcgck4v9ry5px1dyn8fp6bc9k5r-source#rocmPackages.clr.impureTests.spirv failed to run
