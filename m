From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/radarr: add local PostgreSQL provisioning
Date: Fri, 25 Sep 2026 08:40:35 +0000
Message-ID: <542534.c5829503132@nixpkgs.nixlore.dev>
In-Reply-To: <542534@nixpkgs.nixlore.dev>
References: <542534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542534#issuecomment-5829503132
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 542534 --additional-package nixosTests.radarr`
Commit: [`dad8b4578b6d8cbd63757efd993402d71a93928c`](https://github.com/NixOS/nixpkgs/commit/dad8b4578b6d8cbd63757efd993402d71a93928c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dad8b4578b6d8cbd63757efd993402d71a93928c..pull/542534/head))
Merge: [`656b764893eaa8286d2c4ad51240498a8d8cd70e`](https://github.com/NixOS/nixpkgs/commit/656b764893eaa8286d2c4ad51240498a8d8cd70e)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/36113753417

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-542534-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/fvbjf9vgbg8wqd0kb0mjnvgjid4p4gss-vm-test-run-radarr
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 test built:

- nixosTests.radarr

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- nixosTests.radarr
