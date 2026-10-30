From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vega-lite: 6.4.3 -> 6.5.0
Date: Fri, 30 Oct 2026 16:30:23 +0000
Message-ID: <572792.c6527887856@nixpkgs.nixlore.dev>
In-Reply-To: <572792@nixpkgs.nixlore.dev>
References: <572792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572792#issuecomment-6527887856
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 572792`
Commit: [`04416e52d9d9a79fe1a0faec68087404ca440f1d`](https://github.com/NixOS/nixpkgs/commit/04416e52d9d9a79fe1a0faec68087404ca440f1d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/04416e52d9d9a79fe1a0faec68087404ca440f1d..pull/572792/head))
Merge: [`fac3af535762d0294342bd7e85fd758371a072f8`](https://github.com/NixOS/nixpkgs/commit/fac3af535762d0294342bd7e85fd758371a072f8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41084159710/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rgfp6430j2mijk2kpid46llx1ld2mp0a-vega-lite-6.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v68bkjr76y6cprggwhyis975q5fgmi4h-vega-lite-6.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qrrlhjjjnwhaxi38w94266qkhcv5846r-vega-lite-6.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- vega-lite

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- vega-lite

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- vega-lite
