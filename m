From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/radicle{,-ci-broker}: update seed nid
Date: Wed, 05 Nov 2025 14:57:20 +0000
Message-ID: <458840.c3491696457@nixpkgs.nixlore.dev>
In-Reply-To: <458840@nixpkgs.nixlore.dev>
References: <458840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458840#issuecomment-3491696457
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 458840 -p nixosTests.radicle -p nixosTests.radicle-ci-broker`
Commit: [`ab707a84f2ae57d7c572dc38bc6e12b8e0cc5b34`](https://github.com/NixOS/nixpkgs/commit/ab707a84f2ae57d7c572dc38bc6e12b8e0cc5b34) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ab707a84f2ae57d7c572dc38bc6e12b8e0cc5b34..pull/458840/head))
Merge: [`63bddcd4280c11a53a0859720243a2537d6367ed`](https://github.com/NixOS/nixpkgs/commit/63bddcd4280c11a53a0859720243a2537d6367ed)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/19106009085

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-458840-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/y8bs3vqz95hcild63arcmk00pa8n9pnr-vm-test-run-radicle-ci-broker \
  /nix/store/f6bllfxfby8qw300mfsg69bkj24lq3ir-vm-test-run-radicle
```
---
### `x86_64-linux`

  :white_check_mark: 2 tests built:

- nixosTests.radicle
- nixosTests.radicle-ci-broker
