From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecryptfs: drop
Date: Wed, 14 Jan 2026 08:54:01 +0000
Message-ID: <479934.c3748476923@nixpkgs.nixlore.dev>
In-Reply-To: <479934@nixpkgs.nixlore.dev>
References: <479934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479934#issuecomment-3748476923
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479934`
Commit: [`a939c13d898c5b2fae1f2ca88de3a22f176e82a1`](https://github.com/NixOS/nixpkgs/commit/a939c13d898c5b2fae1f2ca88de3a22f176e82a1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a939c13d898c5b2fae1f2ca88de3a22f176e82a1..pull/479934/head))
Merge: [`588d71b26c52a35594c6a88f208bbd9b59b91b8c`](https://github.com/NixOS/nixpkgs/commit/588d71b26c52a35594c6a88f208bbd9b59b91b8c)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/20987653774

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 test built:

- nixosTests.simple

  :white_check_mark: 5 packages built:

- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 6 packages failed to build:

- nixosTests.simple
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- darwin.linux-builder (darwin.linux-builder-x86_64)
- nixosTests.simple

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- darwin.linux-builder
- darwin.linux-builder-x86_64
- nixosTests.simple
