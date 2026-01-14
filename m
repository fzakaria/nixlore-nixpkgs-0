From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecryptfs: drop
Date: Wed, 14 Jan 2026 06:45:56 +0000
Message-ID: <479934.c3748048447@nixpkgs.nixlore.dev>
In-Reply-To: <479934@nixpkgs.nixlore.dev>
References: <479934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479934#issuecomment-3748048447
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479934`
Commit: [`393e901437caa3cbc7753471b8f5e4c7168f1c7b`](https://github.com/NixOS/nixpkgs/commit/393e901437caa3cbc7753471b8f5e4c7168f1c7b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/393e901437caa3cbc7753471b8f5e4c7168f1c7b..pull/479934/head))
Merge: [`6a038dd39118d2ef1a4d75b240ee7e8543320b50`](https://github.com/NixOS/nixpkgs/commit/6a038dd39118d2ef1a4d75b240ee7e8543320b50)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/20984743938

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
