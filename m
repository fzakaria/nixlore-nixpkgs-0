From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibtool: 1.2.0 -> 1.2.1
Date: Sat, 22 Aug 2026 15:00:30 +0000
Message-ID: <555407.c5381042492@nixpkgs.nixlore.dev>
In-Reply-To: <555407@nixpkgs.nixlore.dev>
References: <555407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555407#issuecomment-5381042492
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`3e99927`](https://github.com/Defelo/nixpkgs-review-gha/commit/3e999274c00361af1c97924d1451b9daf75a7350))

Command: `nixpkgs-review pr 555407`
Commit: [`a5f2c00558eba570d6a3f320db6f08078a871ced`](https://github.com/NixOS/nixpkgs/commit/a5f2c00558eba570d6a3f320db6f08078a871ced) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a5f2c00558eba570d6a3f320db6f08078a871ced..pull/555407/head))
Merge: [`47501d5569b1e0c8bab8688071c90bb8d0073961`](https://github.com/NixOS/nixpkgs/commit/47501d5569b1e0c8bab8688071c90bb8d0073961)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/32579372619/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/9zkaymjw342sfcrdigm4dxy2gh56a4i3-python3.13-apprise-1.13.0 \
  /nix/store/d2pwvmrnavx1padnpbj9naimsmgcikpd-mealie-3.22.0-dist \
  /nix/store/ph0kk0cbyfszb58shj40fcw033pv6y2m-itsycal-0.15.12 \
  /nix/store/58mddh97dcl299022zhw0644vs2azgmv-pinchflat-2025.9.26 \
  /nix/store/n3cpnbd8an955b1ngk3c92dy7i4m3ihw-python3.13-pync-2.0.3 \
  /nix/store/vwgz8jymmfzyzj2bvgr09n6jnm0wds3f-terminal-notifier-2.0.0 \
  /nix/store/ssrp0j3rv5nnj9gvsnhb4hazp5x4ijwk-profanity-0.18.2 \
  /nix/store/xc58saac1m14m43rmazqaskn88g1nd3h-borgmatic-2.1.7-dist \
  /nix/store/3gm24c4bkh0qzjvvdpp8s12yi32kcnq2-python3.14-apprise-1.13.0-dist \
  /nix/store/mrya140mj84dy5m5xjjzz34rybzk94nc-python3.14-apprise-1.13.0 \
  /nix/store/wyim7c6n8hkkqlyhicyhismg71fggnak-shelfmark-1.3.9 \
  /nix/store/09ykdy79qrjafnqryprzgqczmvg419kh-prometheus-borgmatic-exporter-0.5.0-dist \
  /nix/store/a6pfnpvdd9sls7kcns541ixkn66zag9p-python3.14-apprise-1.13.0 \
  /nix/store/krji4g2i78yd4xw9cf97ld59lj8klbkk-nemorosa-0.5.0-dist \
  /nix/store/xciqaf1flhx1z33i2dx1r201s7ah9f7h-python3.13-prefect-3.8.3-dist \
  /nix/store/635n90xdll9hwjg6bpzkqz9fkna3cnkb-python3.13-apprise-1.13.0-dist \
  /nix/store/bypfdrg7p0if41alc1wzprs1p8zq5zs5-mealie-3.22.0 \
  /nix/store/any600klpdirmql4112nwdvxwpkfgbi0-changedetection-io-0.53.6 \
  /nix/store/9kxy87d06fi2479pf01vr4c804rr1593-borgmatic-2.1.7 \
  /nix/store/v65faymdm3ykqa58wmx47d86r88gx0n5-python3.14-prefect-3.8.3-dist \
  /nix/store/2kscblgdrysyps0xmvkl2vn3gnad4vr1-python3.14-prefect-3.8.3-dist \
  /nix/store/p213cki83a8k4kcr90i1yj4qsran80yd-ibtool-1.2.1-dist \
  /nix/store/zikc7vzf28wpi6b8nqf6b01fznsbyp2w-python3.14-pync-2.0.3 \
  /nix/store/f0nfbbyjh9hsll3rvk7ifpdy073p1b15-python3.14-prefect-3.8.3 \
  /nix/store/gssmh918l8gzaw2pkilrzs63gc4xz5np-python3.14-apprise-1.13.0-dist \
  /nix/store/b5lxyiixc2nqj79vi32vj95d79436bwd-python3.14-prefect-3.8.3 \
  /nix/store/i6k3y373ijgyjp346zrifzkmmxp4p28b-rectangle-0.98 \
  /nix/store/hxg9aw8z4nhr9h1xyl9csczy5hhh1ca0-python3.14-pync-2.0.3-dist \
  /nix/store/8fk0pf6xz17dh8dkrxk6qn48np7lhkhp-changedetection-io-0.53.6-dist \
  /nix/store/5r096203i5jdfx9y9nzjpwzzba20lkzp-python3.13-pync-2.0.3-dist \
  /nix/store/m46yncff9yhs440x2947mr5qr87x1qvn-moonraker-0.10.0 \
  /nix/store/p64bswc1q39ndyh86ndxxgh4flj6shfs-healthchecks-4.3 \
  /nix/store/16x7x5yfk83sf0f726vcgl5fa9659fvv-ibtool-1.2.1 \
  /nix/store/fpryy4wlbd00avbhn34ajihhz27l7qr4-python3.13-prefect-3.8.3 \
  /nix/store/4zn1dqrxa27234via0v033b11k1g6x1y-prometheus-borgmatic-exporter-0.5.0 \
  /nix/store/q38b85974gmgz2b04mvgf4lasyz3risk-transmission-4.1.3 \
  /nix/store/b52m3y2y70xqbzzfk197kfd1dc514i8q-nemorosa-0.5.0
```
---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- unifi-protect-backup
:white_check_mark: 23 packages built:

- apprise
- borgmatic
- changedetection-io
- healthchecks
- ibtool
- itsycal
- mealie
- moonraker
- nemorosa
- pinchflat
- prefect
- profanity
- prometheus-borgmatic-exporter
- python313Packages.apprise
- python313Packages.prefect
- python313Packages.pync
- python314Packages.apprise
- python314Packages.prefect
- python314Packages.pync
- rectangle
- shelfmark
- terminal-notifier
- transmission_4-mac
