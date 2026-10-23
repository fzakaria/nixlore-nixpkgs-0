From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-statici18n: 2.7.1 -> 2.8.0
Date: Fri, 23 Oct 2026 02:01:55 +0000
Message-ID: <559764.c6355598207@nixpkgs.nixlore.dev>
In-Reply-To: <559764@nixpkgs.nixlore.dev>
References: <559764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559764#issuecomment-6355598207
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559764`
Commit: [`009c807b65f6bad4591072bb4ad8cb90bcaa5c6c`](https://github.com/NixOS/nixpkgs/commit/009c807b65f6bad4591072bb4ad8cb90bcaa5c6c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/009c807b65f6bad4591072bb4ad8cb90bcaa5c6c..pull/559764/head))
Merge: [`9251cc7658caed9e38f3e57f8715626d72439503`](https://github.com/NixOS/nixpkgs/commit/9251cc7658caed9e38f3e57f8715626d72439503)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39886312108/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lf1h6jl2i117irlml0s4q6f8yb4ynhw1-python3.14-django-statici18n-2.8.0 \
  /nix/store/2nx5n9zr2790h493axdnpah4xlzxfci4-python3.13-django-statici18n-2.8.0 \
  /nix/store/r0pkndzxii53llgf17887c2nvwicgfal-pretix-2026.8.0 \
  /nix/store/snq4wpl0rj0biv07ikyncax9m3rvz75p-python3.13-django-statici18n-2.8.0-dist \
  /nix/store/bx40xs17kcw2lddz2fd0q1yddgikd0zz-python3.14-django-statici18n-2.8.0-dist \
  /nix/store/z8f0vba8rbbvsykiarhvvzm9hxhwn83n-pretix-2026.8.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2plnbwv892h9ix0689zlqnxf46n94ak7-python3.13-django-statici18n-2.8.0-dist \
  /nix/store/k6aq6q51qa41l9wkbcg2qj1bfhj9wvfx-python3.14-django-statici18n-2.8.0 \
  /nix/store/mzwkm2la5np3i5453k13c7v1nf4zsxsi-python3.14-django-statici18n-2.8.0-dist \
  /nix/store/4hfs5iq8ipnmjlz5k8z5941f24zmh5cx-pretix-2026.8.0-dist \
  /nix/store/lxmj8qwn21plqmbzjx666k82l7jspnlk-pretix-2026.8.0 \
  /nix/store/iqkczj5jy48b6nhhdk7ln4nvy3l5wryk-python3.13-django-statici18n-2.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dxrpl76klpb4hfb30c81xr6wlppz9svp-python3.13-django-statici18n-2.8.0 \
  /nix/store/vh1chhwfs8m91jbz9ik0zrb94cb1bgh1-python3.14-django-statici18n-2.8.0 \
  /nix/store/i50490sxsm32257qlch42bw0nwg9591g-python3.14-django-statici18n-2.8.0-dist \
  /nix/store/kw920ipn03rckv1xkdj0gxgyk2129w39-python3.13-django-statici18n-2.8.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.django-statici18n
- python313Packages.django-statici18n
- pretix

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python314Packages.django-statici18n
- python313Packages.django-statici18n
- pretix

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.django-statici18n
- python314Packages.django-statici18n
