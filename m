From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langgraph-checkpoint-mongodb: 0.5.0 -> 0.5.1
Date: Fri, 30 Oct 2026 07:38:40 +0000
Message-ID: <580028.c6517525694@nixpkgs.nixlore.dev>
In-Reply-To: <580028@nixpkgs.nixlore.dev>
References: <580028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580028#issuecomment-6517525694
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580028`
Commit: [`a7c9f0b5654f5d69850180d6853573f3036232f0`](https://github.com/NixOS/nixpkgs/commit/a7c9f0b5654f5d69850180d6853573f3036232f0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a7c9f0b5654f5d69850180d6853573f3036232f0..pull/580028/head))
Merge: [`8941649592ede67ce49bdecab5da467a793c83f0`](https://github.com/NixOS/nixpkgs/commit/8941649592ede67ce49bdecab5da467a793c83f0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41020323637/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xpbmdiixbgxmr1s0kxfg3dd92iydka2l-python3.14-langgraph-checkpoint-mongodb-0.5.1 \
  /nix/store/lrg2c1rl1vx96ahrdhgzvd6kah2kj3lj-python3.13-langgraph-checkpoint-mongodb-0.5.1-dist \
  /nix/store/bb9180gm4as5nimr19mn2wv2dqcaqvq4-python3.13-langgraph-checkpoint-mongodb-0.5.1 \
  /nix/store/chgfjkhff1abk9p34krn1gjqclqyipmh-python3.14-langgraph-checkpoint-mongodb-0.5.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jfrr78xbp2x70a57n3n7pmamd68k7rgn-python3.13-langgraph-checkpoint-mongodb-0.5.1-dist \
  /nix/store/i6d55010z42gi9cpvam6q2iy6mzzkhx6-python3.13-langgraph-checkpoint-mongodb-0.5.1 \
  /nix/store/c0c3h4figy5dy0qyz2ph2p4gma613qsc-python3.14-langgraph-checkpoint-mongodb-0.5.1-dist \
  /nix/store/lr7n66111ffych2xwcjbbaa7gv7ckc1z-python3.14-langgraph-checkpoint-mongodb-0.5.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/91wijxjqr9x9bw0500y2hdxlyc69hpwv-python3.14-langgraph-checkpoint-mongodb-0.5.1 \
  /nix/store/1f1irr39cy6jcvk5mdm7s452b463by3m-python3.13-langgraph-checkpoint-mongodb-0.5.1 \
  /nix/store/jmzpdx0f2w4nv8sk3fxgsbz1sqql3bld-python3.14-langgraph-checkpoint-mongodb-0.5.1-dist \
  /nix/store/1skzh53m3w8dmklprl274j5zf01mcl32-python3.13-langgraph-checkpoint-mongodb-0.5.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.langgraph-checkpoint-mongodb
- python314Packages.langgraph-checkpoint-mongodb
