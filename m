From: "caniko" <caniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prowlarr: add local PostgreSQL provisioning
Date: Fri, 25 Sep 2026 08:40:16 +0000
Message-ID: <542950.c5829499506@nixpkgs.nixlore.dev>
In-Reply-To: <542950@nixpkgs.nixlore.dev>
References: <542950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542950#issuecomment-5829499506
X-GitHub-Login: caniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 542950 --additional-package nixosTests.prowlarr`
Commit: [`c916f86014d254da9054f590b7a58322ca685bcb`](https://github.com/NixOS/nixpkgs/commit/c916f86014d254da9054f590b7a58322ca685bcb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c916f86014d254da9054f590b7a58322ca685bcb..pull/542950/head))
Merge: [`e64b49d44405b1d6e490ba509d2e40775b0c9336`](https://github.com/NixOS/nixpkgs/commit/e64b49d44405b1d6e490ba509d2e40775b0c9336)

Logs: https://github.com/caniko/nixpkgs-review-gha/actions/runs/36113747233

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-542950-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.candee.baby/nixpkgs-review-gha' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs-review-gha:0fg7mYWpk0A2L627XE3tdW56J8dvZ2Y/+ATNjkcMfIE=
  ' \
  /nix/store/kbi1pqv5d0640kfymrn5y69j29b8jrcr-vm-test-run-prowlarr
```
---
### `x86_64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :white_check_mark: 1 test built:

- nixosTests.prowlarr

---
### `aarch64-linux`

  :fast_forward: 2 packages blacklisted:

- nixos-install-tools
- tests.nixos-functions.nixos-test

  :x: 1 package failed to build:

- nixosTests.prowlarr
