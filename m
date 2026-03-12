From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-rebuild-ng: preserve local environment in nix.copy_closure via append_local_env
Date: Thu, 12 Mar 2026 14:38:59 +0000
Message-ID: <495617.c4047282713@nixpkgs.nixlore.dev>
In-Reply-To: <495617@nixpkgs.nixlore.dev>
References: <495617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495617#issuecomment-4047282713
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 495617`
Commit: [`89194a241aacd461243dfdc254b03c7c496d0519`](https://github.com/NixOS/nixpkgs/commit/89194a241aacd461243dfdc254b03c7c496d0519) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/89194a241aacd461243dfdc254b03c7c496d0519..pull/495617/head))
Merge: [`654747f953afacca2da2177854ce1493558ecf10`](https://github.com/NixOS/nixpkgs/commit/654747f953afacca2da2177854ce1493558ecf10)

Logs: https://github.com/thiagokokada/nixpkgs-review-gha/actions/runs/23006399912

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
