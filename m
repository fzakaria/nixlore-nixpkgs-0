From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] age: 1.3.1 -> 1.3.2
Date: Mon, 31 Aug 2026 16:57:33 +0000
Message-ID: <558469.c5481625383@nixpkgs.nixlore.dev>
In-Reply-To: <558469@nixpkgs.nixlore.dev>
References: <558469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558469#issuecomment-5481625383
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a1e5b62`](https://github.com/Defelo/nixpkgs-review-gha/commit/a1e5b62a95c39b1ba833852cb3cc9aa25542e7d3))

Command: `nixpkgs-review pr 558469`
Commit: [`77074cdc13660dc1a0b498c6d1e6feabe727bc98`](https://github.com/NixOS/nixpkgs/commit/77074cdc13660dc1a0b498c6d1e6feabe727bc98) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/77074cdc13660dc1a0b498c6d1e6feabe727bc98..pull/558469/head))
Merge: [`1031f72ab466044c1513dd812920f13e130ed784`](https://github.com/NixOS/nixpkgs/commit/1031f72ab466044c1513dd812920f13e130ed784)

Triggered by @Defelo (41747605)
Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/33415832240/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/zw5q4s25djs7nrs2zgvsm8xs1hbpd5qv-passage-1.7.4a2 \
  /nix/store/dqlkpknln2cs4j966klydcks18vixlnk-age-1.3.2 \
  /nix/store/64qqd12xhq11ra5g5cczpig6yb4bs7dr-age-plugin-tpm-1.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/w4i78macrinpvqmjp0ni99sr4ficgc3d-age-plugin-tpm-1.0.1 \
  /nix/store/2pbm6dh8zs6v3brivycd09aw2n6ivr35-passage-1.7.4a2 \
  /nix/store/rfyqhl6gmkrvlxs23apvi695grgf73mw-age-1.3.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.defelo.de/nixpkgs' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs:xeaAWa3crK09hMmFiygBeRmLq3hUjUShgaAwYVUEtw0=
  ' \
  /nix/store/g9vlwhcqzb9pv7wyas2rvcaybckawizp-age-1.3.2 \
  /nix/store/041j5r97hzk6v4klv6mci6bljcjn88k3-age-plugin-tpm-1.0.1 \
  /nix/store/nna98b6f2c5czdk65wrjq5wkwfmf7ila-passage-1.7.4a2
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- age
- age-plugin-tpm
- passage

---
### `aarch64-linux`
:white_check_mark: 3 packages built:

- age
- age-plugin-tpm
- passage

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 3 packages built:

- age
- age-plugin-tpm
- passage
