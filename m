From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/seerr: add PostgreSQL database support
Date: Fri, 25 Sep 2026 08:37:42 +0000
Message-ID: <527158.c5829468408@nixpkgs.nixlore.dev>
In-Reply-To: <527158@nixpkgs.nixlore.dev>
References: <527158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527158#issuecomment-5829468408
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527158 --additional-package nixosTests.seerr`
Commit: [`745344928f7573bfedcb6e52921f3322b27a62b9`](https://github.com/NixOS/nixpkgs/commit/745344928f7573bfedcb6e52921f3322b27a62b9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/745344928f7573bfedcb6e52921f3322b27a62b9..pull/527158/head))
Merge: [`cf788400cfd690a7a2ac2a9f155b907d9f0ccdd4`](https://github.com/NixOS/nixpkgs/commit/cf788400cfd690a7a2ac2a9f155b907d9f0ccdd4)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/36113596225

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-527158-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/ap8n1rxz4j2l9sxh2vpd9vhb0w41sabz-vm-test-run-seerr
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 test built:

- nixosTests.seerr

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- nixosTests.seerr
