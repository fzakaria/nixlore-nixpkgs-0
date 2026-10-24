From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocamlformat-mlx-lib: 0.28.1.2 -> 0.29.0.2
Date: Sat, 24 Oct 2026 21:41:31 +0000
Message-ID: <539366.c6389882726@nixpkgs.nixlore.dev>
In-Reply-To: <539366@nixpkgs.nixlore.dev>
References: <539366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539366#issuecomment-6389882726
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 539366`
Commit: [`2c2848f6a8378f775cc4ff13044bef10edbc4ce7`](https://github.com/NixOS/nixpkgs/commit/2c2848f6a8378f775cc4ff13044bef10edbc4ce7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2c2848f6a8378f775cc4ff13044bef10edbc4ce7..pull/539366/head))
Merge: [`f64218188e9900d7682f51532239cb17f379af7d`](https://github.com/NixOS/nixpkgs/commit/f64218188e9900d7682f51532239cb17f379af7d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40135016360/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cr2q5nidsc5g4i5mc69drazbrf8i99q4-ocaml5.5.1-ocamlformat-mlx-0.29.0.1 \
  /nix/store/5kn0kgfi27cidq4maln74f1fvsyr8ppk-ocaml5.5.1-ocamlformat-mlx-lib-0.29.0.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mnq50ks0jbkivac757m740n1bz31fkn0-ocaml5.5.1-ocamlformat-mlx-0.29.0.1 \
  /nix/store/ajxvp98m179b59wv3drn42w6pnl0bwlk-ocaml5.5.1-ocamlformat-mlx-lib-0.29.0.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yx2y67c4dz88rb9mziq2gyz7li44y95w-ocaml5.5.1-ocamlformat-mlx-lib-0.29.0.1 \
  /nix/store/c6y6ij8wg2cjrjkxibzr61yicmjhaxkx-ocaml5.5.1-ocamlformat-mlx-0.29.0.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ocamlPackages.ocamlformat-mlx-lib (ocamlPackages_latest.ocamlformat-mlx-lib)
- ocamlPackages.ocamlformat-mlx (ocamlPackages_latest.ocamlformat-mlx)

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ocamlPackages.ocamlformat-mlx (ocamlPackages_latest.ocamlformat-mlx)
- ocamlPackages.ocamlformat-mlx-lib (ocamlPackages_latest.ocamlformat-mlx-lib)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- ocamlPackages.ocamlformat-mlx (ocamlPackages_latest.ocamlformat-mlx)
- ocamlPackages.ocamlformat-mlx-lib (ocamlPackages_latest.ocamlformat-mlx-lib)
