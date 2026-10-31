From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.snowflake-sqlalchemy: 1.8.2 -> 1.10.2
Date: Sat, 31 Oct 2026 14:49:50 +0000
Message-ID: <469805.c6544942001@nixpkgs.nixlore.dev>
In-Reply-To: <469805@nixpkgs.nixlore.dev>
References: <469805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469805#issuecomment-6544942001
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 469805 --eval local`
Commit: [`e7111a6ecff52b144bb50b1b4070d3042987d816`](https://github.com/NixOS/nixpkgs/commit/e7111a6ecff52b144bb50b1b4070d3042987d816) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e7111a6ecff52b144bb50b1b4070d3042987d816..pull/469805/head))
Merge: [`895ef957e01cd60343e4c98b0c7bfccf40f670f6`](https://github.com/NixOS/nixpkgs/commit/895ef957e01cd60343e4c98b0c7bfccf40f670f6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41210428019/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/51fdvi9awv8fxmvsk1ak95jhqg9fyw2l-python3.13-snowflake-sqlalchemy-1.10.2-dist \
  /nix/store/a7dp6ib8m761sl430wab4v6gp3nfaac8-python3.13-snowflake-sqlalchemy-1.10.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/blz05c4alan7kmgv5f7ab6lri8473cj6-python3.13-snowflake-sqlalchemy-1.10.2-dist \
  /nix/store/8s69mgrv4pmlna7ppngq7f9q3nby4ghw-python3.13-snowflake-sqlalchemy-1.10.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qnb0zqzr7124459cm98y5598y37xdi2y-python3.13-snowflake-sqlalchemy-1.10.2 \
  /nix/store/1xbc4n3jx0mgr1wb3wcagh9mipdhyrxj-python3.13-snowflake-sqlalchemy-1.10.2-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- python314Packages.snowflake-sqlalchemy

  :white_check_mark: 1 package built:

- python313Packages.snowflake-sqlalchemy

---
### `aarch64-linux`

  :x: 1 package failed to build:

- python314Packages.snowflake-sqlalchemy

  :white_check_mark: 1 package built:

- python313Packages.snowflake-sqlalchemy

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- python314Packages.snowflake-sqlalchemy

  :white_check_mark: 1 package built:

- python313Packages.snowflake-sqlalchemy
