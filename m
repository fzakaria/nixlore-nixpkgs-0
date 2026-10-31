From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.dockerfile: 8.4.4 -> 8.4.6
Date: Sat, 31 Oct 2026 20:17:31 +0000
Message-ID: <575799.c6548620483@nixpkgs.nixlore.dev>
In-Reply-To: <575799@nixpkgs.nixlore.dev>
References: <575799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575799#issuecomment-6548620483
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 575799`
Commit: [`e6bf34e81742710b40766ef6d1abb5665ca5e8de`](https://github.com/NixOS/nixpkgs/commit/e6bf34e81742710b40766ef6d1abb5665ca5e8de) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e6bf34e81742710b40766ef6d1abb5665ca5e8de..pull/575799/head))
Merge: [`d6d5ea2bab1d46ac38f4a01c21965ca26dde204b`](https://github.com/NixOS/nixpkgs/commit/d6d5ea2bab1d46ac38f4a01c21965ca26dde204b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41237888932/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hm8ql0mjbp7qimz8h5c6prkbzw3nk6wy-ocaml5.5.1-dockerfile-8.4.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wm60x1qjmyx5hjq5797jp9a65q9qmh8k-ocaml5.5.1-dockerfile-8.4.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fb3q5813ysrgsi7bsqg0x7khpqm48g5y-ocaml5.5.1-dockerfile-8.4.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ocamlPackages.dockerfile (ocamlPackages_latest.dockerfile)

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ocamlPackages.dockerfile (ocamlPackages_latest.dockerfile)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ocamlPackages.dockerfile (ocamlPackages_latest.dockerfile)
