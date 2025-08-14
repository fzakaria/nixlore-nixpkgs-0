From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_radicle-node:_1.2.1_=E2=86=92_1.3.0?=
Date: Thu, 14 Aug 2025 23:45:20 +0000
Message-ID: <433065.c3190216383@nixpkgs.nixlore.dev>
In-Reply-To: <433065@nixpkgs.nixlore.dev>
References: <433065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433065#issuecomment-3190216383
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433065 -a nixosTests.radicle`
Commit: [`1197976ba64a0bc0734471445fc22a1ab2d53def`](https://github.com/NixOS/nixpkgs/commit/1197976ba64a0bc0734471445fc22a1ab2d53def) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1197976ba64a0bc0734471445fc22a1ab2d53def..pull/433065/head))
Merge: [`1dc8c28af96d2b08374a0b8d710956e0f9486bc9`](https://github.com/NixOS/nixpkgs/commit/1dc8c28af96d2b08374a0b8d710956e0f9486bc9)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16979005715

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433065-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zjmhx623jbcvln09bc0hi4zbhsy9pj9s-vm-test-run-radicle \
  /nix/store/13jd1c9fpn0qjsy108j37idlpwxj9jzs-radicle-node-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433065-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/vaa9lbgbd1sj2znb7kkdj57nx5plja7q-radicle-node-1.3.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-433065-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/kzgzmi6d0flkxw6qa4imzsakf5gniwlq-radicle-node-1.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 test built:

- nixosTests.radicle

  :white_check_mark: 1 package built:

- radicle-node

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- radicle-node

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- radicle-node

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- radicle-node

  :grey_question: 1 package not supported by the current system:

- nixosTests.radicle
