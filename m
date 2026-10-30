From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xsnow: 3.9.7 -> 3.9.9
Date: Fri, 30 Oct 2026 06:07:48 +0000
Message-ID: <579572.c6516226620@nixpkgs.nixlore.dev>
In-Reply-To: <579572@nixpkgs.nixlore.dev>
References: <579572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579572#issuecomment-6516226620
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579572`
Commit: [`94589b7fe1b5feecd8bb5fc6ee1214fe10e354fe`](https://github.com/NixOS/nixpkgs/commit/94589b7fe1b5feecd8bb5fc6ee1214fe10e354fe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/94589b7fe1b5feecd8bb5fc6ee1214fe10e354fe..pull/579572/head))
Merge: [`8ec4d1b1d89961016c90f21e53eabbd73af15c5c`](https://github.com/NixOS/nixpkgs/commit/8ec4d1b1d89961016c90f21e53eabbd73af15c5c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41012027787/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w5azis0xfc7kvpzgm2qn99dbdfvgxx57-xsnow-3.9.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xsnow

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
