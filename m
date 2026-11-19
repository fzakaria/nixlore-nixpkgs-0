From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-scopes: 2.1.0 -> 2.2.0
Date: Thu, 19 Nov 2026 01:07:00 +0000
Message-ID: <589255.c6996486670@nixpkgs.nixlore.dev>
In-Reply-To: <589255@nixpkgs.nixlore.dev>
References: <589255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589255#issuecomment-6996486670
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589255`
Commit: [`e0347143057e7042d9dd0b6d23d81ee456bea38b`](https://github.com/NixOS/nixpkgs/commit/e0347143057e7042d9dd0b6d23d81ee456bea38b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e0347143057e7042d9dd0b6d23d81ee456bea38b..pull/589255/head))
Merge: [`240405e024369b5551ee7512e5b480d6b1bce92e`](https://github.com/NixOS/nixpkgs/commit/240405e024369b5551ee7512e5b480d6b1bce92e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44432196749/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sf96pljhrwhlp81sh7pyqp8l4k7wpgyp-pretalx-2026.2.1-dist \
  /nix/store/vb9v3c4dbdm3if1apkq4ls6l4kjbx7xr-pretalx-2026.2.1 \
  /nix/store/dkrksj9rkwn4fd0589dli8rx0jwcx85b-python3.14-django-scopes-2.2.0 \
  /nix/store/zm4k88hk8ic586fcbfmikas57fldprhj-python3.14-tandoor-recipes-2.7.2 \
  /nix/store/2pwi5fgkh6ws907vndffcsywvdgqppnw-python3.14-django-scopes-2.2.0-dist \
  /nix/store/3gdjg080fjzln9rnwmigsyizgrk3qxyb-pretalx-2026.2.1-static \
  /nix/store/57dc1l3ald840lgwcfhdcf06i92pl1lq-python3.13-django-scopes-2.2.0-dist \
  /nix/store/kj145kgyks8hp10y6ys5xr1mqknznpl4-python3.13-django-scopes-2.2.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5bg076dd9sm0v54ai2vck18pfc2drwnj-python3.14-django-scopes-2.2.0 \
  /nix/store/ihrx1jrc7d1dzpda7fgbs2v3slflm8x0-python3.14-tandoor-recipes-2.7.2 \
  /nix/store/nxvg3180cl26rwbgdf580j8m2j29sn8l-python3.13-django-scopes-2.2.0 \
  /nix/store/i4pbr3brxgn736my79c1myw59vzfdiyf-pretalx-2026.2.1-static \
  /nix/store/50703qbd31ikyk1a1x8azfv4d24b8fkc-pretalx-2026.2.1-dist \
  /nix/store/3100lx259wkr28wsgd0sx8n5nl1z7992-pretalx-2026.2.1 \
  /nix/store/ys7s7miqwgzsmvda90yvgpdcdg6ilhpk-python3.13-django-scopes-2.2.0-dist \
  /nix/store/5wvrh87221l3022v1g5yfd8rpprm2gv5-python3.14-django-scopes-2.2.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9ggg7q34wplnvipy4abvw9brb16ja0n0-python3.13-django-scopes-2.2.0 \
  /nix/store/rgmfq6bd4ljdi41jnwkxpqbz68fagvsq-python3.14-django-scopes-2.2.0 \
  /nix/store/5ghyxgryrqvvj4v8f7j42iypzi9yq4nh-python3.14-tandoor-recipes-2.7.2 \
  /nix/store/99sh7xp91p2qdrh6h50rp3b89yvx4f1i-python3.13-django-scopes-2.2.0-dist \
  /nix/store/fflkq95a599nawb8ps6pyjr72c7n32hd-python3.14-django-scopes-2.2.0-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- pretix

  :white_check_mark: 4 packages built:

- python313Packages.django-scopes
- python314Packages.django-scopes
- pretalx
- tandoor-recipes

---
### `aarch64-linux`

  :x: 1 package failed to build:

- pretix

  :white_check_mark: 4 packages built:

- python313Packages.django-scopes
- python314Packages.django-scopes
- pretalx
- tandoor-recipes

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- python313Packages.django-scopes
- python314Packages.django-scopes
- tandoor-recipes
