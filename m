From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/51] paperclip: init at 0.3.1, nixos/paperclip: init
Date: Wed, 30 Sep 2026 17:18:21 +0000
Message-ID: <567242.c5916168325@nixpkgs.nixlore.dev>
In-Reply-To: <567242@nixpkgs.nixlore.dev>
References: <567242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567242#issuecomment-5916168325
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 567242 --additional-package nixosTests.paperclip`
Commit: [`57c742003ddd361e90c29f0e1368898414faba52`](https://github.com/NixOS/nixpkgs/commit/57c742003ddd361e90c29f0e1368898414faba52) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/57c742003ddd361e90c29f0e1368898414faba52..pull/567242/head))
Merge: [`c03c41a07847594cbd3c5b7e6f78297093b3ddd3`](https://github.com/NixOS/nixpkgs/commit/c03c41a07847594cbd3c5b7e6f78297093b3ddd3)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/36746412651

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-567242-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/558rzsiy9j4wvjzfbfg3ypv6k18yalcq-vm-test-run-paperclip \
  /nix/store/l13m8dq1229dsznkv35m1vl2fnyc8k6x-paperclip-0.3.1-unstable-2026-09-30
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 test built:

- nixosTests.paperclip

  :white_check_mark: 1 package built:

- paperclip
