From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ingredient-parser-nlp: 2.8.0 -> 2.10.0
Date: Sun, 25 Oct 2026 01:11:27 +0000
Message-ID: <576462.c6391793222@nixpkgs.nixlore.dev>
In-Reply-To: <576462@nixpkgs.nixlore.dev>
References: <576462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576462#issuecomment-6391793222
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576462`
Commit: [`2de28e62253067756129cdf052eed280cf58394d`](https://github.com/NixOS/nixpkgs/commit/2de28e62253067756129cdf052eed280cf58394d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2de28e62253067756129cdf052eed280cf58394d..pull/576462/head))
Merge: [`a70ea273b63979a91f1a8b21171a23ff921b5707`](https://github.com/NixOS/nixpkgs/commit/a70ea273b63979a91f1a8b21171a23ff921b5707)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40148460763/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/06x8zys12hawhnhp43mzadwp9cwdldsa-python3.14-ingredient-parser-nlp-2.9.1 \
  /nix/store/ry5m43jxmjmvhs21i88fnvi1lxgahqqg-python3.13-ingredient-parser-nlp-2.9.1-dist \
  /nix/store/rb673q49mynxdvzw1iiqzhs7x7q7zi56-python3.13-ingredient-parser-nlp-2.9.1 \
  /nix/store/815qs96a2fif4vprn5fvb5mbaw1p67s6-python3.14-ingredient-parser-nlp-2.9.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i7ndmv0mkpiych1bsj9vm07iw6z0s97n-python3.13-ingredient-parser-nlp-2.9.1-dist \
  /nix/store/m32r9x8d3kma5q6zp0wblbnrv37zrvc1-python3.14-ingredient-parser-nlp-2.9.1-dist \
  /nix/store/1v9yxgj288pay2iwdp91qg55pw7zas3r-python3.14-ingredient-parser-nlp-2.9.1 \
  /nix/store/bvj45ca2by794c7bb4q69k5wa0ij0778-python3.13-ingredient-parser-nlp-2.9.1
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- mealie

  :white_check_mark: 2 packages built:

- python314Packages.ingredient-parser-nlp
- python313Packages.ingredient-parser-nlp

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mealie

  :white_check_mark: 2 packages built:

- python314Packages.ingredient-parser-nlp
- python313Packages.ingredient-parser-nlp

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- mealie
- python313Packages.ingredient-parser-nlp
- python314Packages.ingredient-parser-nlp
