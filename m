From: "corngood-bot" <corngood-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hello: fix cygwin build
Date: Fri, 02 Jan 2026 21:58:58 +0000
Message-ID: <476321.c3706293304@nixpkgs.nixlore.dev>
In-Reply-To: <476321@nixpkgs.nixlore.dev>
References: <476321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476321#issuecomment-3706293304
X-GitHub-Login: corngood-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476321`
Commit: [`39947544c7d61330800484892fd6f5e609826ec6`](https://github.com/NixOS/nixpkgs/commit/39947544c7d61330800484892fd6f5e609826ec6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/39947544c7d61330800484892fd6f5e609826ec6..pull/476321/head))
Merge: [`0b87cd00cc8f6739c8b262e6a5d8310903482baa`](https://github.com/NixOS/nixpkgs/commit/0b87cd00cc8f6739c8b262e6a5d8310903482baa)

Logs: https://github.com/corngood/nixpkgs-review-gha/actions/runs/20664178089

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
