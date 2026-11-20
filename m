From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.django-json-widget: 2.1.1 -> 2.2.0
Date: Fri, 20 Nov 2026 22:22:09 +0000
Message-ID: <590609.c7052038997@nixpkgs.nixlore.dev>
In-Reply-To: <590609@nixpkgs.nixlore.dev>
References: <590609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590609#issuecomment-7052038997
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590609`
Commit: [`1d368e97f631dc76c6979e20f9498ce652805079`](https://github.com/NixOS/nixpkgs/commit/1d368e97f631dc76c6979e20f9498ce652805079) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1d368e97f631dc76c6979e20f9498ce652805079..pull/590609/head))
Merge: [`403a7a2b0a5ab0957f5e153998afc0b0914c8f17`](https://github.com/NixOS/nixpkgs/commit/403a7a2b0a5ab0957f5e153998afc0b0914c8f17)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44826020490/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/a9xs57jrpp505l6nck6cn5iwrn3w2g1n-python3.14-django-json-widget-2.2.0 \
  /nix/store/s0m6g6g5c9z4fw0jxx9swz8l9s0m035z-python3.13-django-json-widget-2.2.0 \
  /nix/store/y1n1c8avk5avvh0yfp9cqaw8nmzf3s5g-python3.14-django-filingcabinet-0.17-unstable-2026-05-07 \
  /nix/store/8kfw3kwvk570xx65schm1539w8hj8myy-python3.13-django-filingcabinet-0.17-unstable-2026-05-07 \
  /nix/store/g8vwmvmcknci6828fszxjpyk9fwdg47y-python3.13-django-json-widget-2.2.0-dist \
  /nix/store/wyhlka8b2ixhqbd96mp26fsgf654z1p2-python3.13-django-filingcabinet-0.17-unstable-2026-05-07-dist \
  /nix/store/rnd9lqira2519drf0qkmlfnylwgy21wb-python3.14-django-json-widget-2.2.0-dist \
  /nix/store/m022zkgq9ccg7wzdphnrzml5vwa98p3x-python3.14-django-filingcabinet-0.17-unstable-2026-05-07-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n6dd1b1h4m2lb1iwbmb138qxpnpl60z0-python3.14-django-json-widget-2.2.0-dist \
  /nix/store/mjgp33mskv9y6a8i59q35nc8sdkciz4d-python3.13-django-filingcabinet-0.17-unstable-2026-05-07 \
  /nix/store/adc8wqpbiqgnalliwq872d1j1qvin43b-python3.14-django-filingcabinet-0.17-unstable-2026-05-07-dist \
  /nix/store/ja02m78qgg0v71mndwv8g7m49rd5kfmb-python3.14-django-json-widget-2.2.0 \
  /nix/store/m97yf861f6yrd97vlga1haqms3sj0b58-python3.13-django-json-widget-2.2.0-dist \
  /nix/store/v1ryg6w9lr3fv3k052ninknhg7s3j3wm-python3.14-django-filingcabinet-0.17-unstable-2026-05-07 \
  /nix/store/j2lf8z8fhs6cnxif7xqzwags089wbj4n-python3.13-django-json-widget-2.2.0 \
  /nix/store/ahxkdzr0kv7m1sqzd2fhsyk5n8x4zdfj-python3.13-django-filingcabinet-0.17-unstable-2026-05-07-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fc3pklai5mr94m0ccvaqmwkcv45qy1il-python3.14-django-json-widget-2.2.0-dist \
  /nix/store/a193mqfn1i62m3a7y7fhzyham0ss9ysv-python3.14-django-json-widget-2.2.0 \
  /nix/store/l0g164w4jm4g0gwnb8i9yr2v22fmzkjs-python3.13-django-filingcabinet-0.17-unstable-2026-05-07 \
  /nix/store/gh6lh97xydiwkw07561py48d1rb4pj2w-python3.13-django-json-widget-2.2.0-dist \
  /nix/store/lmb9gvir908p3hb41w4n0f92b87yds23-python3.14-django-filingcabinet-0.17-unstable-2026-05-07-dist \
  /nix/store/znk9xjak6fiif7bjj9hk6na058hjgav9-python3.13-django-json-widget-2.2.0 \
  /nix/store/63lvgk4f113mdc3l0wyk6z6j2vqgpgyn-python3.14-django-filingcabinet-0.17-unstable-2026-05-07 \
  /nix/store/5irr0m7bkbygvh81csxhz3jg3qjhmd3c-python3.13-django-filingcabinet-0.17-unstable-2026-05-07-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- froide-govplan
- froide

  :white_check_mark: 4 packages built:

- python313Packages.django-filingcabinet
- python313Packages.django-json-widget
- python314Packages.django-json-widget
- python314Packages.django-filingcabinet

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- froide-govplan
- froide

  :white_check_mark: 4 packages built:

- python313Packages.django-filingcabinet
- python313Packages.django-json-widget
- python314Packages.django-filingcabinet
- python314Packages.django-json-widget

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- froide-govplan

  :white_check_mark: 4 packages built:

- python313Packages.django-filingcabinet
- python313Packages.django-json-widget
- python314Packages.django-filingcabinet
- python314Packages.django-json-widget
