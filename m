From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.lhpapi: 1.0.11 -> 1.0.12
Date: Wed, 11 Nov 2026 10:31:39 +0000
Message-ID: <586600.c6793461073@nixpkgs.nixlore.dev>
In-Reply-To: <586600@nixpkgs.nixlore.dev>
References: <586600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586600#issuecomment-6793461073
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586600`
Commit: [`e3cb7ebdb0228dd6f023baab1adb683a782671a0`](https://github.com/NixOS/nixpkgs/commit/e3cb7ebdb0228dd6f023baab1adb683a782671a0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e3cb7ebdb0228dd6f023baab1adb683a782671a0..pull/586600/head))
Merge: [`341d6001db5c86a89d2832c865634c66f36a30eb`](https://github.com/NixOS/nixpkgs/commit/341d6001db5c86a89d2832c865634c66f36a30eb)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43003093205/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5bifh5ay5vw1kgqqvrb3jxq9hc8nig0x-python3.14-lhpapi-1.0.12-dist \
  /nix/store/3nbyy9fahg6k8z5lg7ybf5agsryh9n8g-python3.13-lhpapi-1.0.12 \
  /nix/store/1lkq8lm30dx76byjvhq751bzxjx9m1hv-python3.13-lhpapi-1.0.12-dist \
  /nix/store/g0ff5b1wsr9fg1j2syiyqmzihl6iw818-python3.14-lhpapi-1.0.12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a51cvykcw824r8za9vf7bs0xcsk6vc6j-python3.14-lhpapi-1.0.12-dist \
  /nix/store/1ah14x7qyz43ycsi8xghxylijgjwkqrq-python3.13-lhpapi-1.0.12 \
  /nix/store/whdsvgnsg28fvcq3dy94cz683g4blyhw-python3.14-lhpapi-1.0.12 \
  /nix/store/z2m626z34ns3lhfcaiwh82lvvfhvxf2y-python3.13-lhpapi-1.0.12-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cd6l4c5gjvy6ljvdm04xr6aiid08i58w-python3.14-lhpapi-1.0.12-dist \
  /nix/store/zhf1fdk8a7hq7hnhmawf5ycfca13vnfb-python3.13-lhpapi-1.0.12-dist \
  /nix/store/qv2n65f5j9r5v1aaka5s09d0racipvkl-python3.13-lhpapi-1.0.12 \
  /nix/store/a8j73dj308bpq9093y7qmamaf5gags8h-python3.14-lhpapi-1.0.12
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-custom-components.hochwasserportal

  :white_check_mark: 2 packages built:

- python314Packages.lhpapi
- python313Packages.lhpapi

---
### `aarch64-linux`

  :x: 1 package failed to build:

- home-assistant-custom-components.hochwasserportal

  :white_check_mark: 2 packages built:

- python313Packages.lhpapi
- python314Packages.lhpapi

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.lhpapi
- python314Packages.lhpapi
