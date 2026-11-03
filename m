From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncstorage-rs: 0.23.3 -> 0.24.0
Date: Tue, 03 Nov 2026 05:04:16 +0000
Message-ID: <582125.c6595912571@nixpkgs.nixlore.dev>
In-Reply-To: <582125@nixpkgs.nixlore.dev>
References: <582125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582125#issuecomment-6595912571
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582125`
Commit: [`5b4ec2b788dbc17b2d295083e7935212cda82a62`](https://github.com/NixOS/nixpkgs/commit/5b4ec2b788dbc17b2d295083e7935212cda82a62) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5b4ec2b788dbc17b2d295083e7935212cda82a62..pull/582125/head))
Merge: [`ab965486c10d7e4ecc92cb305ff098f62f82b146`](https://github.com/NixOS/nixpkgs/commit/ab965486c10d7e4ecc92cb305ff098f62f82b146)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41579449597/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fzd6rcxm5i8ri7m6n7f9zpqmsgj3z0kh-syncstorage-rs-0.24.0 \
  /nix/store/kx05dlpsldrk7y67xdq782l5352g4g8v-syncstorage-rs-0.24.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n3nyg14cbfy79fvb1vbhqj99lbdbllng-syncstorage-rs-0.24.0 \
  /nix/store/sh9zry6n7rria6g5k5d88j5cy5r3pyiz-syncstorage-rs-0.24.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- syncstorage-rs (syncstorage-rs-mysql)
- syncstorage-rs-pgsql

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- syncstorage-rs (syncstorage-rs-mysql)
- syncstorage-rs-pgsql
