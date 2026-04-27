From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hello: enable __structuredAttrs
Date: Mon, 27 Apr 2026 01:02:50 +0000
Message-ID: <513834.c4323508125@nixpkgs.nixlore.dev>
In-Reply-To: <513834@nixpkgs.nixlore.dev>
References: <513834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513834#issuecomment-4323508125
X-GitHub-Login: lisanna-dettwyler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513834`
Commit: `1d3923eb606d15cfcdfe605c08b02e3a796e06e1`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tests.checkpointBuildTools

  :white_check_mark: 21 packages built:

- hello (tests.config.allowPkgsInPermittedInsecurePackages)
- tests.arrayUtilities.getRunpathEntries.hello
- tests.arrayUtilities.getRunpathEntries.staticElfFileFails
- tests.devShellTools.unstructuredDerivationInputEnv
- tests.devShellTools.valueToString
- tests.hardeningFlags-clang.stackClashProtectionExplicitDisabled
- tests.hardeningFlags-clang.stackClashProtectionStdenvUnsupp
- tests.hardeningFlags.stackClashProtectionExplicitDisabled (tests.hardeningFlags-gcc.stackClashProtectionExplicitDisabled)
- tests.hardeningFlags.stackClashProtectionExplicitEnabled (tests.hardeningFlags-gcc.stackClashProtectionExplicitEnabled)
- tests.hardeningFlags.stackClashProtectionStdenvUnsupp (tests.hardeningFlags-gcc.stackClashProtectionStdenvUnsupp)
- tests.pkgs-lib.formats
- tests.pkgs-lib.formats-tests
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.testers.testBuildFailure.helloDoesNotFail
- tests.trivial-builders.concat
- tests.trivial-builders.linkFarm
- tests.trivial-builders.references
- tests.trivial-builders.writeClosure-union
- tests.trivial-builders.writeShellApplication
- tests.trivial-builders.writeStringReferencesToFile
