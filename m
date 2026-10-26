From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/immich: don't make machine-learning require postgresql
Date: Mon, 26 Oct 2026 10:11:25 +0000
Message-ID: <579091.c6413468458@nixpkgs.nixlore.dev>
In-Reply-To: <579091@nixpkgs.nixlore.dev>
References: <579091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579091#issuecomment-6413468458
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 579091 --additional-package nixosTests.immich`
Commit: [`3be16930327492ad1f000e5daa73a8f369c607fb`](https://github.com/NixOS/nixpkgs/commit/3be16930327492ad1f000e5daa73a8f369c607fb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3be16930327492ad1f000e5daa73a8f369c607fb..pull/579091/head))
Merge: [`0228cb0c67657383cbf52e7950ae8eaaff8f909b`](https://github.com/NixOS/nixpkgs/commit/0228cb0c67657383cbf52e7950ae8eaaff8f909b)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/40273880946

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-579091-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/az7hip9hi220vhj6ih5vkq2idbd3ibps-vm-test-run-immich-nixos
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 test built:

- nixosTests.immich
