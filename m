From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-node-unstable: 1.9.1 -> 1.10.0-rc.1
Date: Thu, 09 Jul 2026 11:33:39 +0000
Message-ID: <539949.c4924616130@nixpkgs.nixlore.dev>
In-Reply-To: <539949@nixpkgs.nixlore.dev>
References: <539949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539949#issuecomment-4924616130
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`434cc06`](https://github.com/Defelo/nixpkgs-review-gha/commit/434cc06e968970fc5328cf1fe80bc2803cb6f8a2))

Command: `nixpkgs-review pr 539949 -a radicle-node-unstable.tests`
Commit: [`55f5331ddd0d7b7424ccbcf695aa8b066a263365`](https://github.com/NixOS/nixpkgs/commit/55f5331ddd0d7b7424ccbcf695aa8b066a263365) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/55f5331ddd0d7b7424ccbcf695aa8b066a263365..pull/539949/head))
Merge: [`9765722fe253e9f0a56883949e8b895fa9fc581b`](https://github.com/NixOS/nixpkgs/commit/9765722fe253e9f0a56883949e8b895fa9fc581b)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/29013708857/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zidl23dyx17f47nz02i021zsjax5w8d7-radicle-node-basic-test \
  /nix/store/4djysc4ic0k7fxfrnd2m3lghkfk85kvd-vm-test-run-radicle-ci-broker \
  /nix/store/1irhh9nsx9dz99akw590mh845rxgcj54-radicle-node-1.10.0-rc.1 \
  /nix/store/2wy3c6ls9m12r3ngnfkdp2xz6fsbscgr-vm-test-run-radicle
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/498flnbs17yp30kz9pk9mi2nz1hgl2sb-radicle-node-basic-test \
  /nix/store/7znjv5pbp7dncm1mjpywcvxhifxsvc1l-radicle-node-1.10.0-rc.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/rkz9vx7aahin1psjl6yshqvkzxrrky9f-radicle-node-1.10.0-rc.1 \
  /nix/store/l5x33xgnv28lyfqw17898yc05yvpi8sz-radicle-node-basic-test
```
---
### `x86_64-linux`
:white_check_mark: 4 packages built:

- radicle-node-unstable
- radicle-node-unstable.tests.basic
- radicle-node-unstable.tests.ci-broker
- radicle-node-unstable.tests.nixos-run

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- radicle-node-unstable
- radicle-node-unstable.tests.basic
:grey_question: 2 packages not supported on this runner:

- radicle-node-unstable.tests.ci-broker
- radicle-node-unstable.tests.nixos-run

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- radicle-node-unstable
- radicle-node-unstable.tests.basic
:grey_question: 2 packages not supported on this runner:

- radicle-node-unstable.tests.ci-broker
- radicle-node-unstable.tests.nixos-run
