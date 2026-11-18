From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-reversion: 6.5.1 -> 6.5.2
Date: Wed, 18 Nov 2026 21:06:13 +0000
Message-ID: <589898.c6991634475@nixpkgs.nixlore.dev>
In-Reply-To: <589898@nixpkgs.nixlore.dev>
References: <589898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589898#issuecomment-6991634475
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589898`
Commit: [`5a8a5b17c9d5ff7cdb79a5cb4c566dabe4ee23bd`](https://github.com/NixOS/nixpkgs/commit/5a8a5b17c9d5ff7cdb79a5cb4c566dabe4ee23bd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5a8a5b17c9d5ff7cdb79a5cb4c566dabe4ee23bd..pull/589898/head))
Merge: [`695dcb1f65f0b40a7d0717975b4dc18a568f76f2`](https://github.com/NixOS/nixpkgs/commit/695dcb1f65f0b40a7d0717975b4dc18a568f76f2)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44382145282/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4nkh5hc3gxigqjw448chd43w5jax03vc-python3.14-django-reversion-6.5.2 \
  /nix/store/qqc7yb3n7k5yi7ji9b8i7g6pbfx72yvs-python3.13-django-reversion-6.5.2-dist \
  /nix/store/zmqdhg6259kq1328ipin5h0ghkvrwpd3-python3.14-django-reversion-6.5.2-dist \
  /nix/store/qjba53v7sf9wn3sb1p4pbjj9qp3pcvi1-python3.13-django-reversion-6.5.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nighmvsd3lmrwdsv0k3w94v745sih87b-python3.14-django-reversion-6.5.2 \
  /nix/store/q29mhdly5lw9cf5cl24cqwslxas0s2av-python3.13-django-reversion-6.5.2-dist \
  /nix/store/rdkvhzhz0jsp06rwid4nid72sg0gm54s-python3.13-django-reversion-6.5.2 \
  /nix/store/6q7xi34q0h87mm2c72lg2iia6apsh3xp-python3.14-django-reversion-6.5.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ag724h119xyr9wxxv2j1cp1vak29qf3g-python3.14-django-reversion-6.5.2-dist \
  /nix/store/0mfm8p1ysph1ly5h450hv39yxxfhycnr-python3.14-django-reversion-6.5.2 \
  /nix/store/926lpwn7d4cqgrj9vz2avn18y15mlkn3-python3.13-django-reversion-6.5.2-dist \
  /nix/store/a4ikncac5xqvgvw3bhaag7922xgv5dhd-python3.13-django-reversion-6.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.django-reversion
- python314Packages.django-reversion

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.django-reversion
- python314Packages.django-reversion

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.django-reversion
- python314Packages.django-reversion
