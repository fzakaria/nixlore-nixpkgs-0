From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nb: 7.25.5 -> 7.25.6
Date: Wed, 11 Nov 2026 13:03:08 +0000
Message-ID: <585730.c6796558227@nixpkgs.nixlore.dev>
In-Reply-To: <585730@nixpkgs.nixlore.dev>
References: <585730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585730#issuecomment-6796558227
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585730`
Commit: [`bc8b5ca83659c4cbc307b01613b4ff696962d612`](https://github.com/NixOS/nixpkgs/commit/bc8b5ca83659c4cbc307b01613b4ff696962d612) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bc8b5ca83659c4cbc307b01613b4ff696962d612..pull/585730/head))
Merge: [`c0461650b04919740f8314f40cd2f23822f65357`](https://github.com/NixOS/nixpkgs/commit/c0461650b04919740f8314f40cd2f23822f65357)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43025040892/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5pc0qy45f9mngb88ddr85kap354ffgc8-nb-7.25.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wg3smgjglxga7kp4ckphv59p12k0yqby-nb-7.25.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/141q36m0as5p23g140vjrh22c4ca11l4-nb-7.25.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nb

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nb

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- nb
