From: "Misaka13514" <Misaka13514@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba: fix dylib linking on Darwin
Date: Wed, 26 Aug 2026 03:15:13 +0000
Message-ID: <556433.c5420064616@nixpkgs.nixlore.dev>
In-Reply-To: <556433@nixpkgs.nixlore.dev>
References: <556433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556433#issuecomment-5420064616
X-GitHub-Login: Misaka13514
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 556433`
Commit: [`0ee303795c37f24c019a00cb4ad0452fd04dcef7`](https://github.com/NixOS/nixpkgs/commit/0ee303795c37f24c019a00cb4ad0452fd04dcef7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0ee303795c37f24c019a00cb4ad0452fd04dcef7..pull/556433/head))
Merge: [`3212aa32e739bdcd4439e4f7fde1e1dce8286712`](https://github.com/NixOS/nixpkgs/commit/3212aa32e739bdcd4439e4f7fde1e1dce8286712)

Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/32924561010/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/hxrvwq2x1dhml6imixbfaf52b12q24dz-python3.13-pysmbc-1.0.25.1 \
  /nix/store/9l8q99mfcdg10s20by9wl4k0m3lfkspi-python3.14-pysmbc-1.0.25.1 \
  /nix/store/jgg6maklr73dim9nxz2lizwd3ffis53y-enum4linux-ng-1.3.10-dist \
  /nix/store/xfhc9vgb67v31jfcmxr2fpb5b863ljw0-samba-4.23.10-man \
  /nix/store/h4n37rgrhbidgl35rdd5sq8hgps46jma-quickemu-4.9.9 \
  /nix/store/ccv0bnmkzc019bbczhcm71hyywkqpk2n-python3.13-pysmbc-1.0.25.1-dist \
  /nix/store/ypnr9bfw7x71gd9n71n9bz3xyjd5a6jp-samba-4.23.10 \
  /nix/store/yb0zz50mymqy51dilqiwc5cmvh8cfpzm-php-smbclient-1.1.2 \
  /nix/store/cn6q1rszw4hky3vil7qbm0880wj7akzd-php-smbclient-1.1.2 \
  /nix/store/2d0qkppcaxdh3axp38gbg7rz2zsz4m3l-qemu-11.1.0 \
  /nix/store/kdssczhp9rpwpb8nd9x76i4cb8l7sjww-enum4linux-0.9.1 \
  /nix/store/5yifm6jd6xh26aw3d5ybym07bf1jp554-qemu-11.1.0-doc \
  /nix/store/gzl35r9rvbc12syq2kx65s0ccc2gnw7d-legba-0.11.0 \
  /nix/store/zhvw426cpzfb5gzf613vhi0xyca3bzn5-thc-hydra-9.7 \
  /nix/store/m6403h2i5b7cdb0pbamzrk49y8bmck1a-php-smbclient-1.1.2 \
  /nix/store/1v622z6xpfk6qsp4ifjz3faajd52w0m2-php-smbclient-1.1.2 \
  /nix/store/disinx9faw9m9vxyc8f8fcndpgh73j6b-samba-4.23.10-dev \
  /nix/store/424vgqfdxn718aww0y2b6zcakzsijnmm-python3.14-pysmbc-1.0.25.1-dist \
  /nix/store/j9z15cbl3avpysp2nsrmi360r61fgsls-enum4linux-ng-1.3.10
```
---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- sambaFull (samba4Full)
- termscp

  :white_check_mark: 13 packages built:

- enum4linux
- enum4linux-ng
- legba
- php82Extensions.smbclient
- php83Extensions.smbclient
- phpExtensions.smbclient (php84Extensions.smbclient)
- php85Extensions.smbclient
- python313Packages.pysmbc
- python314Packages.pysmbc
- qemu_full
- quickemu
- samba (samba4)
- thc-hydra
