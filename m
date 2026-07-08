From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rio-tiler: 9.3.0 -> 9.4.0
Date: Wed, 08 Jul 2026 14:24:03 +0000
Message-ID: <538542.c4915813594@nixpkgs.nixlore.dev>
In-Reply-To: <538542@nixpkgs.nixlore.dev>
References: <538542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538542#issuecomment-4915813594
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 538542`
Commit: [`ed47b93cb7f325ea07464be9f4b6d047c334975c`](https://github.com/NixOS/nixpkgs/commit/ed47b93cb7f325ea07464be9f4b6d047c334975c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ed47b93cb7f325ea07464be9f4b6d047c334975c..pull/538542/head))
Merge: [`6dce48db6d13c1cf31bde98e2fa0a250f632689d`](https://github.com/NixOS/nixpkgs/commit/6dce48db6d13c1cf31bde98e2fa0a250f632689d)

Logs: https://github.com/imincik/nixpkgs-review-gha/actions/runs/28927531075/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/5cndk2sqgiakkc01a6by5qj8v9r8jjms-python3.13-rio-tiler-9.4.0 \
  /nix/store/8cdchnmcifkf6q9nj6ypjf45zgx7gnpg-python3.13-rio-tiler-9.4.0-dist \
  /nix/store/x57rlc1zlff59zfilmj3mijh5finnkap-python3.14-rio-tiler-9.4.0-dist \
  /nix/store/vll3s2335yslkj5yw22yj7fdyxxhbb99-python3.14-rio-tiler-9.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/fpbzh9va6b08z5yfxah3wd7g0p609i3j-python3.14-rio-tiler-9.4.0-dist \
  /nix/store/r13bi9z4wx8qf5sf4nlzh9khs35lgw2j-python3.14-rio-tiler-9.4.0 \
  /nix/store/rfq1yy19f1q9vqy4h4glf0f4rdp5aq6l-python3.13-rio-tiler-9.4.0 \
  /nix/store/hk43fnbh8jx8r1d4d450z136fr8yf0rm-python3.13-rio-tiler-9.4.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://imincik-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    imincik-nixpkgs-review-gha.cachix.org-1:vbkvABMrxmQ+ObRDwmF2qaLIEhGHdbF4MwXtOPU8Jmk=
  ' \
  /nix/store/cfgvvaarrsyx9l5jnvak0y19lsrbszsv-python3.13-rio-tiler-9.4.0-dist \
  /nix/store/irix74gb991zpzj8y6wjiy2xcc3wv80d-python3.14-rio-tiler-9.4.0-dist \
  /nix/store/6rgr0ir7smd9iyswh4w3xx9whmyzxj7r-python3.14-rio-tiler-9.4.0 \
  /nix/store/5faz1p96w09d8jhs8b0ncs9n6y7sxmbh-python3.13-rio-tiler-9.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.rio-tiler
- python314Packages.rio-tiler

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.rio-tiler
- python314Packages.rio-tiler

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- python313Packages.rio-tiler
- python314Packages.rio-tiler
