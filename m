From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pg_graphql: 1.6.2 -> 1.6.3
Date: Thu, 12 Nov 2026 15:27:59 +0000
Message-ID: <586949.c6827860250@nixpkgs.nixlore.dev>
In-Reply-To: <586949@nixpkgs.nixlore.dev>
References: <586949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586949#issuecomment-6827860250
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586949`
Commit: [`3db88d71dd28893745a6feb35777da763ae21d56`](https://github.com/NixOS/nixpkgs/commit/3db88d71dd28893745a6feb35777da763ae21d56) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3db88d71dd28893745a6feb35777da763ae21d56..pull/586949/head))
Merge: [`46f28b171edb44276df2c86da3bd8f03371fc3ad`](https://github.com/NixOS/nixpkgs/commit/46f28b171edb44276df2c86da3bd8f03371fc3ad)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43245768096/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h1071jskbm8w8l5gc338p2jaxf9m2d90-pg_graphql-1.6.3 \
  /nix/store/5a92myjsblq44rrl9rk3m3yxl2644iyr-pg_graphql-1.6.3 \
  /nix/store/2161baki5qdhj0qmc7p1yq1by8iqlb1f-pg_graphql-1.6.3 \
  /nix/store/d1pphrqpriflkvhjx5832czgkyfm6ah9-pg_graphql-1.6.3 \
  /nix/store/6czl88yi67vgpaz1awgj67iq72pgyg0w-pg_graphql-1.6.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3rd64jrmqdl1z1kizqg7ab140jgz187n-pg_graphql-1.6.3 \
  /nix/store/5yajn4q7f32v574m8j1xndcp5mk2xidx-pg_graphql-1.6.3 \
  /nix/store/4k4a7r5p7c92ijcsb5xp9hgnvjnc823s-pg_graphql-1.6.3 \
  /nix/store/l897k5v2i98lv6ib0hqm920bd7sxnkfg-pg_graphql-1.6.3 \
  /nix/store/y2j7g8n87a1f1nsyg5hanzx4wrljb976-pg_graphql-1.6.3
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- postgresql19Packages.pg_graphql

  :white_check_mark: 5 packages built:

- postgresql15Packages.pg_graphql
- postgresql17Packages.pg_graphql
- postgresqlPackages.pg_graphql (postgresql18Packages.pg_graphql)
- postgresql14Packages.pg_graphql
- postgresql16Packages.pg_graphql

---
### `aarch64-linux`

  :x: 1 package failed to build:

- postgresql19Packages.pg_graphql

  :white_check_mark: 5 packages built:

- postgresql16Packages.pg_graphql
- postgresql17Packages.pg_graphql
- postgresqlPackages.pg_graphql (postgresql18Packages.pg_graphql)
- postgresql14Packages.pg_graphql
- postgresql15Packages.pg_graphql
