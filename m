From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmeshb: 7.80 -> 8.02
Date: Fri, 30 Oct 2026 15:39:55 +0000
Message-ID: <537834.c6526793588@nixpkgs.nixlore.dev>
In-Reply-To: <537834@nixpkgs.nixlore.dev>
References: <537834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537834#issuecomment-6526793588
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 537834 --eval local`
Commit: [`bbae665efe183342d874516bc4c71ff5ccd7bda2`](https://github.com/NixOS/nixpkgs/commit/bbae665efe183342d874516bc4c71ff5ccd7bda2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bbae665efe183342d874516bc4c71ff5ccd7bda2..pull/537834/head))
Merge: [`aa90f333c877386e7f3cb43940d33640ad819a5e`](https://github.com/NixOS/nixpkgs/commit/aa90f333c877386e7f3cb43940d33640ad819a5e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41081537606/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ran9sgxsg1blvjivbr85v97kf0jmb1ic-libmeshb-8.02
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dwcw1cn6ivx6llfpy8p05j32lna3y2jq-libmeshb-8.02
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- geogram
- brlcad

  :white_check_mark: 1 package built:

- libmeshb

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- geogram
- brlcad

  :white_check_mark: 1 package built:

- libmeshb
