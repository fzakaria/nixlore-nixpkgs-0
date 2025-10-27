From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: tolerate nixpkgs being read-only
Date: Mon, 27 Oct 2025 15:34:41 +0000
Message-ID: <455985.c3451935201@nixpkgs.nixlore.dev>
In-Reply-To: <455985@nixpkgs.nixlore.dev>
References: <455985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455985#issuecomment-3451935201
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 455985`
Commit: [`d48bf98bcf416f5384a9491a66e2d264d028fe11`](https://github.com/NixOS/nixpkgs/commit/d48bf98bcf416f5384a9491a66e2d264d028fe11) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d48bf98bcf416f5384a9491a66e2d264d028fe11..pull/455985/head))
Merge: [`e5e3d1da0cd168cf213a1490c4022022bb3f7a8f`](https://github.com/NixOS/nixpkgs/commit/e5e3d1da0cd168cf213a1490c4022022bb3f7a8f)

Logs: https://github.com/thiagokokada/nixpkgs-review-gha/actions/runs/18840843695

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

  :x: 1 package failed to build:

- nixosTests.simple

  :white_check_mark: 2 packages built:

- nixos-rebuild-ng
- nixos-rebuild-ng.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- nixosTests.simple

  :white_check_mark: 2 packages built:

- nixos-rebuild-ng
- nixos-rebuild-ng.dist
