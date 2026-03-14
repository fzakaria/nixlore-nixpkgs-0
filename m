From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "nixos-rebuild-ng: use remote journalctl instead of pipe for logs"
Date: Sat, 14 Mar 2026 20:29:21 +0000
Message-ID: <499837.c4061324475@nixpkgs.nixlore.dev>
In-Reply-To: <499837@nixpkgs.nixlore.dev>
References: <499837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499837#issuecomment-4061324475
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499837`
Commit: [`99211afc4b7e20f92eb4f4ef0c54a98885ace1a0`](https://github.com/NixOS/nixpkgs/commit/99211afc4b7e20f92eb4f4ef0c54a98885ace1a0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/99211afc4b7e20f92eb4f4ef0c54a98885ace1a0..pull/499837/head))
Merge: [`2187bee185754cb8200da49bd4e5eb35baf26df5`](https://github.com/NixOS/nixpkgs/commit/2187bee185754cb8200da49bd4e5eb35baf26df5)

Logs: https://github.com/thiagokokada/nixpkgs-review-gha/actions/runs/23095178670

---
### `x86_64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :white_check_mark: 1 test built:

- nixosTests.simple

  :white_check_mark: 7 packages built:

- nixos-rebuild-ng
- nixos-rebuild-ng.dist
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

---
### `aarch64-linux`

  :fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test

  :x: 6 packages failed to build:

- nixosTests.simple
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references

  :white_check_mark: 2 packages built:

- nixos-rebuild-ng
- nixos-rebuild-ng.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- nixos-rebuild-ng
- nixos-rebuild-ng.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- nixos-rebuild-ng
- nixos-rebuild-ng.dist
