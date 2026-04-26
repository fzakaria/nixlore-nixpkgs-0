From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] writeTextFile: pass destination and make it overridable; restructure with `stdenvNoCC.mkDerivation`
Date: Sun, 26 Apr 2026 13:55:09 +0000
Message-ID: <458888.c4322181791@nixpkgs.nixlore.dev>
In-Reply-To: <458888@nixpkgs.nixlore.dev>
References: <458888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458888#issuecomment-4322181791
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458888 --package-regex tests\.trivial-builders.write*`
Commit: [`2670ee064002906af2cfdc2ef6e16a0c50a6cf64`](https://github.com/NixOS/nixpkgs/commit/2670ee064002906af2cfdc2ef6e16a0c50a6cf64) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2670ee064002906af2cfdc2ef6e16a0c50a6cf64..pull/458888/head))
Merge: [`7fe01b98ff7c83fca8e6477acc0d9deb9d417092`](https://github.com/NixOS/nixpkgs/commit/7fe01b98ff7c83fca8e6477acc0d9deb9d417092)

Logs: https://github.com/ShamrockLee/nixpkgs-review-gha/actions/runs/24953530715

---
### `x86_64-linux`

  :white_check_mark: 9 packages built:

- tests.trivial-builders.writeCBin
- tests.trivial-builders.writeClosure-union
- tests.trivial-builders.writeScriptBin
- tests.trivial-builders.writeShellApplication
- tests.trivial-builders.writeShellScript
- tests.trivial-builders.writeShellScriptBin
- tests.trivial-builders.writeStringReferencesToFile
- tests.trivial-builders.writeTextFile.different-exe-name
- tests.trivial-builders.writeTextFile.weird-name

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tests.trivial-builders.writeShellApplication

  :white_check_mark: 8 packages built:

- tests.trivial-builders.writeCBin
- tests.trivial-builders.writeClosure-union
- tests.trivial-builders.writeScriptBin
- tests.trivial-builders.writeShellScript
- tests.trivial-builders.writeShellScriptBin
- tests.trivial-builders.writeStringReferencesToFile
- tests.trivial-builders.writeTextFile.different-exe-name
- tests.trivial-builders.writeTextFile.weird-name

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 9 packages failed to build:

- tests.trivial-builders.writeCBin
- tests.trivial-builders.writeClosure-union
- tests.trivial-builders.writeScriptBin
- tests.trivial-builders.writeShellApplication
- tests.trivial-builders.writeShellScript
- tests.trivial-builders.writeShellScriptBin
- tests.trivial-builders.writeStringReferencesToFile
- tests.trivial-builders.writeTextFile.different-exe-name
- tests.trivial-builders.writeTextFile.weird-name

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 9 packages failed to build:

- tests.trivial-builders.writeCBin
- tests.trivial-builders.writeClosure-union
- tests.trivial-builders.writeScriptBin
- tests.trivial-builders.writeShellApplication
- tests.trivial-builders.writeShellScript
- tests.trivial-builders.writeShellScriptBin
- tests.trivial-builders.writeStringReferencesToFile
- tests.trivial-builders.writeTextFile.different-exe-name
- tests.trivial-builders.writeTextFile.weird-name
