From: "corngood-bot" <corngood-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hello: re-enable fortify and patch gnulib to fix compile
Date: Mon, 12 Jan 2026 16:47:21 +0000
Message-ID: <479392.c3739499970@nixpkgs.nixlore.dev>
In-Reply-To: <479392@nixpkgs.nixlore.dev>
References: <479392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479392#issuecomment-3739499970
X-GitHub-Login: corngood-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479392`
Commit: [`de1053724db5708a852af9d04b997102d7839982`](https://github.com/NixOS/nixpkgs/commit/de1053724db5708a852af9d04b997102d7839982) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/de1053724db5708a852af9d04b997102d7839982..pull/479392/head))
Merge: [`62f3cf5bbfc1298bf48804025fecdeebd634193d`](https://github.com/NixOS/nixpkgs/commit/62f3cf5bbfc1298bf48804025fecdeebd634193d)

Logs: https://github.com/corngood/nixpkgs-review-gha/actions/runs/20927003527

---
### `x86_64-linux`

  :white_check_mark: 21 packages built:

- hello (tests.config.allowPkgsInPermittedInsecurePackages)
- tests.arrayUtilities.getRunpathEntries.hello
- tests.arrayUtilities.getRunpathEntries.staticElfFileFails
- tests.checkpointBuildTools
- tests.devShellTools.nixos
- tests.devShellTools.unstructuredDerivationInputEnv
- tests.devShellTools.valueToString
- tests.hardeningFlags-clang.stackClashProtectionStdenvUnsupp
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

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- tests.devShellTools.nixos
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

  :white_check_mark: 16 packages built:

- hello (tests.config.allowPkgsInPermittedInsecurePackages)
- tests.arrayUtilities.getRunpathEntries.hello
- tests.arrayUtilities.getRunpathEntries.staticElfFileFails
- tests.checkpointBuildTools
- tests.devShellTools.unstructuredDerivationInputEnv
- tests.devShellTools.valueToString
- tests.hardeningFlags-clang.pacRetExplicitEnabled
- tests.hardeningFlags.pacRetExplicitEnabled (tests.hardeningFlags-gcc.pacRetExplicitEnabled)
- tests.pkgs-lib.formats
- tests.pkgs-lib.formats-tests
- tests.testers.testBuildFailure.helloDoesNotFail
- tests.trivial-builders.concat
- tests.trivial-builders.linkFarm
- tests.trivial-builders.writeClosure-union
- tests.trivial-builders.writeShellApplication
- tests.trivial-builders.writeStringReferencesToFile

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 12 packages built:

- hello (tests.config.allowPkgsInPermittedInsecurePackages)
- tests.checkpointBuildTools
- tests.devShellTools.unstructuredDerivationInputEnv
- tests.devShellTools.valueToString
- tests.pkgs-lib.formats
- tests.pkgs-lib.formats-tests
- tests.testers.testBuildFailure.helloDoesNotFail
- tests.trivial-builders.concat
- tests.trivial-builders.linkFarm
- tests.trivial-builders.writeClosure-union
- tests.trivial-builders.writeShellApplication
- tests.trivial-builders.writeStringReferencesToFile

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 12 packages built:

- hello (tests.config.allowPkgsInPermittedInsecurePackages)
- tests.checkpointBuildTools
- tests.devShellTools.unstructuredDerivationInputEnv
- tests.devShellTools.valueToString
- tests.pkgs-lib.formats
- tests.pkgs-lib.formats-tests
- tests.testers.testBuildFailure.helloDoesNotFail
- tests.trivial-builders.concat
- tests.trivial-builders.linkFarm
- tests.trivial-builders.writeClosure-union
- tests.trivial-builders.writeShellApplication
- tests.trivial-builders.writeStringReferencesToFile
