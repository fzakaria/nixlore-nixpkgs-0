From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: fix list-generations -p <profile>
Date: Fri, 13 Mar 2026 18:25:45 +0000
Message-ID: <499477.c4057161334@nixpkgs.nixlore.dev>
In-Reply-To: <499477@nixpkgs.nixlore.dev>
References: <499477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499477#issuecomment-4057161334
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 499477`
Commit: [`367f906eefda7f236180f7c6455a4493551be559`](https://github.com/NixOS/nixpkgs/commit/367f906eefda7f236180f7c6455a4493551be559) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/367f906eefda7f236180f7c6455a4493551be559..pull/499477/head))
Merge: [`7233cdb1abf2f0dbfddff8e3ef9bc4412f42fb39`](https://github.com/NixOS/nixpkgs/commit/7233cdb1abf2f0dbfddff8e3ef9bc4412f42fb39)

Logs: https://github.com/thiagokokada/nixpkgs-review-gha/actions/runs/23064480379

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
