From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.flightradarapi: 1.6.3 -> 1.7.1
Date: Fri, 20 Nov 2026 20:26:51 +0000
Message-ID: <590965.c7049837707@nixpkgs.nixlore.dev>
In-Reply-To: <590965@nixpkgs.nixlore.dev>
References: <590965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590965#issuecomment-7049837707
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590965`
Commit: [`4ff1e7a85063f3bfeaf78af7683359aba4b0107f`](https://github.com/NixOS/nixpkgs/commit/4ff1e7a85063f3bfeaf78af7683359aba4b0107f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4ff1e7a85063f3bfeaf78af7683359aba4b0107f..pull/590965/head))
Merge: [`9bb6a3bd9bcd6134035c30f4af5b9c77507e5df9`](https://github.com/NixOS/nixpkgs/commit/9bb6a3bd9bcd6134035c30f4af5b9c77507e5df9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44810565897/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/imq0ybk07yhji9yx7107c29jj08i3rm6-python3.13-flightradarapi-1.7.1-dist \
  /nix/store/9sjhdx0yagszgacybyxigbrq9x54drd0-python3.14-AlexandrErohin-flightradar24-2.6.0 \
  /nix/store/jdslk2fq60v7qmbahjxy9dgsbkdj34ik-python3.13-flightradarapi-1.7.1 \
  /nix/store/l3xmn8jyy93h31vwzfjwc9mn34gvn6xs-python3.14-flightradarapi-1.7.1 \
  /nix/store/xaqm6ii5p36jk0y7n10rqk7bp0hi1jhk-python3.14-flightradarapi-1.7.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4c9sk4jpvznp5gqfs3waj2p1bbialggz-python3.14-flightradarapi-1.7.1-dist \
  /nix/store/r2f7gj86pl0b2g7dhd1khkb8xj2hcqdc-python3.14-AlexandrErohin-flightradar24-2.6.0 \
  /nix/store/dy9pbfrzxpggzbm6g3np8a73c5i0p4xy-python3.13-flightradarapi-1.7.1-dist \
  /nix/store/wr09dgpzgb7gi9ih2xivsi0vsdxr1qgr-python3.13-flightradarapi-1.7.1 \
  /nix/store/mzalywhkpi9hrjna6lqm0qhc0rbmzbs2-python3.14-flightradarapi-1.7.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jwjpz669aay58hbwg4y16swhnm3jd7ky-python3.14-flightradarapi-1.7.1-dist \
  /nix/store/w8m6k026cmn29f3s88rqg18yqyvdj2y5-python3.14-flightradarapi-1.7.1 \
  /nix/store/jflr9053zs9jygghsjjxl96rpv2xi7xi-python3.13-flightradarapi-1.7.1 \
  /nix/store/mg0hrfs0pgigf8s50skbkzl0c2fda1ws-python3.13-flightradarapi-1.7.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.flightradarapi
- python314Packages.flightradarapi
- home-assistant-custom-components.flightradar24

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- python313Packages.flightradarapi
- python314Packages.flightradarapi
- home-assistant-custom-components.flightradar24

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.flightradarapi
- python314Packages.flightradarapi
