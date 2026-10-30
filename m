From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.idasen: 0.13.1 -> 0.14.0
Date: Fri, 30 Oct 2026 05:54:15 +0000
Message-ID: <580495.c6516051208@nixpkgs.nixlore.dev>
In-Reply-To: <580495@nixpkgs.nixlore.dev>
References: <580495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580495#issuecomment-6516051208
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580495`
Commit: [`0a8e33998cc7029fd71657b56e4ba88092289664`](https://github.com/NixOS/nixpkgs/commit/0a8e33998cc7029fd71657b56e4ba88092289664) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0a8e33998cc7029fd71657b56e4ba88092289664..pull/580495/head))
Merge: [`ab5815cf3c9e3e88ae14cd2e730d7186ea7f4bcf`](https://github.com/NixOS/nixpkgs/commit/ab5815cf3c9e3e88ae14cd2e730d7186ea7f4bcf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41010302278/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d4j34573lyslmm39ppkjs56rskzacn78-python3.14-idasen-0.14.0 \
  /nix/store/wznn5yhy1143hr5akiyc9d357bpq6rcs-python3.13-idasen-0.14.0-dist \
  /nix/store/dfqgl5n792l2bgqgj6pi5r8gaz0vkk4l-python3.14-idasen-0.14.0 \
  /nix/store/q9qv0byabwhm0d0ang7w1cah1cbs5z1q-python3.14-idasen-0.14.0-dist \
  /nix/store/w5pnk5dj8pqc80v6qgv8lvpvx479fk5b-python3.13-idasen-0.14.0 \
  /nix/store/2w02dp1sd9mjz8zq67i9yysi1ddc2gm6-python3.14-idasen-0.14.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dgn8b1sakydldd8x4dwwal2gfbcsvm7a-python3.13-idasen-0.14.0-dist \
  /nix/store/m1hhm140j4gkmsk0lq0x45msw5dhvxhg-python3.14-idasen-0.14.0-dist \
  /nix/store/zqmnhm7c9152r0zfmkd20cblzgf72bsv-python3.14-idasen-0.14.0 \
  /nix/store/qg782ncr5b3vmj1hj9p1brx36vjvkpkv-python3.14-idasen-0.14.0-dist \
  /nix/store/7j1ayzsrr0dw9d3bwacgjm4w7zz1gpbw-python3.13-idasen-0.14.0 \
  /nix/store/gqvv421hf4ndlxw0rnydmx8b8wx8sl37-python3.14-idasen-0.14.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/52prbz2rnn19s8qg5bg8p7pcp843bn0n-python3.14-idasen-0.14.0 \
  /nix/store/xw4vkvaj0zkqi8cvn9cxrhksz1h2r0i7-python3.14-idasen-0.14.0-dist \
  /nix/store/859vsjd5k0y754c00x2f89znlnyvbjhi-python3.13-idasen-0.14.0 \
  /nix/store/b6jprdxw9ci3b9bapr81j6hy721ij9hg-python3.14-idasen-0.14.0 \
  /nix/store/dcx9gp64wwnii7by8fwsjcj764fr3lk3-python3.13-idasen-0.14.0-dist \
  /nix/store/mw8g045djid23zjwwljjjwk5nv5fx1h9-python3.14-idasen-0.14.0-dist
```
---
### `x86_64-linux`

  :x: 3 packages failed to build:

- python314Packages.idasen-ha
- python313Packages.idasen-ha
- tests.home-assistant-components.idasen_desk

  :white_check_mark: 3 packages built:

- idasen
- python314Packages.idasen
- python313Packages.idasen

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- python314Packages.idasen-ha
- python313Packages.idasen-ha
- tests.home-assistant-components.idasen_desk

  :white_check_mark: 3 packages built:

- idasen
- python314Packages.idasen
- python313Packages.idasen

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.idasen-ha
- python314Packages.idasen-ha

  :white_check_mark: 3 packages built:

- idasen
- python313Packages.idasen
- python314Packages.idasen
