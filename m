From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocamlformat-mlx-lib: 0.28.1.2 -> 0.29.0.2
Date: Fri, 06 Nov 2026 09:24:31 +0000
Message-ID: <539366.c6681594472@nixpkgs.nixlore.dev>
In-Reply-To: <539366@nixpkgs.nixlore.dev>
References: <539366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539366#issuecomment-6681594472
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 539366`
Commit: [`178be09bf0072195c433d087b07dff97f40e3c8d`](https://github.com/NixOS/nixpkgs/commit/178be09bf0072195c433d087b07dff97f40e3c8d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/178be09bf0072195c433d087b07dff97f40e3c8d..pull/539366/head))
Merge: [`6afa75fd4f069b14b0654de5446da02e105daa99`](https://github.com/NixOS/nixpkgs/commit/6afa75fd4f069b14b0654de5446da02e105daa99)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42186645596/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rngxqdli2aa01ridz8l0l4vxrmv10qb3-ocaml5.5.1-ocamlformat-mlx-lib-0.29.0.2 \
  /nix/store/mf8g1fj13m6slcmirvl4s578n83bwv7a-ocaml5.5.1-ocamlformat-mlx-0.29.0.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ifkcfcfnrmjj5j1w2bid1qvff6izb1cs-ocaml5.5.1-ocamlformat-mlx-lib-0.29.0.2 \
  /nix/store/wd9gqcmnxh6w7yywbylc6w7v9fqmpai3-ocaml5.5.1-ocamlformat-mlx-0.29.0.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6gx8mdyy81yc73pvskp6jsx8gwqh9vg1-ocaml5.5.1-ocamlformat-mlx-lib-0.29.0.2 \
  /nix/store/n0p46f6chnbprxswznq8vkdqw3nyh6m4-ocaml5.5.1-ocamlformat-mlx-0.29.0.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ocamlPackages.ocamlformat-mlx-lib (ocamlPackages_latest.ocamlformat-mlx-lib)
- ocamlPackages.ocamlformat-mlx (ocamlPackages_latest.ocamlformat-mlx)

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ocamlPackages.ocamlformat-mlx-lib (ocamlPackages_latest.ocamlformat-mlx-lib)
- ocamlPackages.ocamlformat-mlx (ocamlPackages_latest.ocamlformat-mlx)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- ocamlPackages.ocamlformat-mlx (ocamlPackages_latest.ocamlformat-mlx)
- ocamlPackages.ocamlformat-mlx-lib (ocamlPackages_latest.ocamlformat-mlx-lib)
