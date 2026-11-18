From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-admin-sortable2: 2.3.1 -> 2.4
Date: Wed, 18 Nov 2026 23:52:24 +0000
Message-ID: <589413.c6995137611@nixpkgs.nixlore.dev>
In-Reply-To: <589413@nixpkgs.nixlore.dev>
References: <589413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589413#issuecomment-6995137611
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589413`
Commit: [`992fd9b2cc264fc129d041f5997187a671d16e00`](https://github.com/NixOS/nixpkgs/commit/992fd9b2cc264fc129d041f5997187a671d16e00) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/992fd9b2cc264fc129d041f5997187a671d16e00..pull/589413/head))
Merge: [`dcee253ff91adc1ce8d9fba416510b4c8bb1346f`](https://github.com/NixOS/nixpkgs/commit/dcee253ff91adc1ce8d9fba416510b4c8bb1346f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44414528996/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hmw5irw37sdpfzp9lfp2aqaa0jsd2bdi-python3.13-django-admin-sortable2-2.4 \
  /nix/store/f81p04s474jkx8acd5hr0yx9c2d4ac6w-python3.14-django-admin-sortable2-2.4 \
  /nix/store/dmb8dfd6lg8fs49zfs6gx1f33h8dxjbj-python3.14-django-admin-sortable2-2.4-dist \
  /nix/store/5f9ciimjdwi079nvyg81hdgs7l2dn28g-python3.13-django-admin-sortable2-2.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7vk1f0663rj51kgc9gyqfqc3fd8bds3f-python3.13-django-admin-sortable2-2.4 \
  /nix/store/vvhdmg8m8b4v3xnjsg2gcsgqj0a3cmw7-python3.13-django-admin-sortable2-2.4-dist \
  /nix/store/kgprphvmlkaf4byjm2ilqarw8w4rm4s3-python3.14-django-admin-sortable2-2.4-dist \
  /nix/store/kgdrjyvsvpyf3fjh7cmgfzy10ci54mj8-python3.14-django-admin-sortable2-2.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p14h31xx9svwm3dlgn2hh41zia5ad6ls-python3.14-django-admin-sortable2-2.4-dist \
  /nix/store/qrqjgi3hi2f6vdr95i8f06hj68q23zhl-python3.13-django-admin-sortable2-2.4 \
  /nix/store/b7fmb79j7myr5wrfknp721dwnx2ww938-python3.13-django-admin-sortable2-2.4-dist \
  /nix/store/xc51jawpazkf6cn78f1xpzqygd1qq4hw-python3.14-django-admin-sortable2-2.4
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- froide-govplan

  :white_check_mark: 2 packages built:

- python313Packages.django-admin-sortable2
- python314Packages.django-admin-sortable2

---
### `aarch64-linux`

  :x: 1 package failed to build:

- froide-govplan

  :white_check_mark: 2 packages built:

- python314Packages.django-admin-sortable2
- python313Packages.django-admin-sortable2

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- froide-govplan

  :white_check_mark: 2 packages built:

- python313Packages.django-admin-sortable2
- python314Packages.django-admin-sortable2
