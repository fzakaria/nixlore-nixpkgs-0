From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos-rebuild: remove
Date: Mon, 01 Dec 2025 20:19:53 +0000
Message-ID: <466809.c3598672329@nixpkgs.nixlore.dev>
In-Reply-To: <466809@nixpkgs.nixlore.dev>
References: <466809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466809#issuecomment-3598672329
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466809`
Commit: [`ed6326ff041faa1ca35f05a52a717aada424ffd3`](https://github.com/NixOS/nixpkgs/commit/ed6326ff041faa1ca35f05a52a717aada424ffd3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ed6326ff041faa1ca35f05a52a717aada424ffd3..pull/466809/head))
Merge: [`ac52f4cbca8c8ab58a40929a762cfffa68f6615c`](https://github.com/NixOS/nixpkgs/commit/ac52f4cbca8c8ab58a40929a762cfffa68f6615c)

Logs: https://github.com/thiagokokada/nixpkgs-review-gha/actions/runs/19835846695

---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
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
