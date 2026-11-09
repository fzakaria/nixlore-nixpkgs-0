From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] radicle-httpd: 0.30.0 -> 0.31.0, enable structuredAttrs; radicle-explorer: 0-unstable-2026-10-29 -> 0-unstable-2026-11-09
Date: Mon, 09 Nov 2026 13:54:23 +0000
Message-ID: <585468.c6741774427@nixpkgs.nixlore.dev>
In-Reply-To: <585468@nixpkgs.nixlore.dev>
References: <585468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585468#issuecomment-6741774427
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`4164f19`](https://github.com/Defelo/nixpkgs-review-gha/commit/4164f19c8eda754657862f3788664852acfe7404))

Command: `nixpkgs-review pr 585468 --tests`
Commit: [`6fd67413dff595e6ed978e45c70aae75ea3d0634`](https://github.com/NixOS/nixpkgs/commit/6fd67413dff595e6ed978e45c70aae75ea3d0634) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6fd67413dff595e6ed978e45c70aae75ea3d0634..pull/585468/head))
Merge: [`f81f806feb3c15515449965c7a53bae2581b999b`](https://github.com/NixOS/nixpkgs/commit/f81f806feb3c15515449965c7a53bae2581b999b)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/42627801558/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/abxjrv91ma6ng6gy0akz8hpl5b3vs1wq-vm-test-run-radicle \
  /nix/store/gqi57s2l22sjdzl6sjis6qfz473c5nnb-radicle-httpd-0.31.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/7nkbqljppdivzyamvixbqrnchz3c22y1-radicle-httpd-0.31.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/y8nwmwrci3kzl5hfaijwsm89hlnbs927-radicle-httpd-0.31.0
```
---
### `x86_64-linux`
:white_check_mark: 1 test built:

- radicle-httpd.tests.radicle
:white_check_mark: 1 package built:

- radicle-httpd

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- radicle-httpd
:grey_question: 1 package not supported on this runner:

- radicle-httpd.tests.radicle

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- radicle-httpd
:grey_question: 1 package not supported on this runner:

- radicle-httpd.tests.radicle
