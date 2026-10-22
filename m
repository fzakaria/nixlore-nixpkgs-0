From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.casa-formats-io: 0.3.0 -> 0.3.1
Date: Thu, 22 Oct 2026 05:50:37 +0000
Message-ID: <572903.c6333783064@nixpkgs.nixlore.dev>
In-Reply-To: <572903@nixpkgs.nixlore.dev>
References: <572903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572903#issuecomment-6333783064
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572903`
Commit: [`952183c5de1487bfb77acac576ece0d99ce15a0b`](https://github.com/NixOS/nixpkgs/commit/952183c5de1487bfb77acac576ece0d99ce15a0b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/952183c5de1487bfb77acac576ece0d99ce15a0b..pull/572903/head))
Merge: [`9b095ac596b5994d2e9108688bcfeb84ec5d1ae6`](https://github.com/NixOS/nixpkgs/commit/9b095ac596b5994d2e9108688bcfeb84ec5d1ae6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39444970443/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vrsb9n2xqvypa3cnqmqv63hgrc98wmmq-python3.13-spectral-cube-0.7.0 \
  /nix/store/4g8jzlk918zhfcmln4ssx0fi1whd2rgs-python3.14-pvextractor-0.4 \
  /nix/store/y79az7l8h49j2fxz38mp277lc62l5k0h-python3.13-casa-formats-io-0.3.1 \
  /nix/store/fqwsy565hlsqhvxps8ikxsqwyd9k9b3r-python3.14-casa-formats-io-0.3.1 \
  /nix/store/6bwc8zk60y689x60h04hw5wx90ngn6p1-python3.13-pvextractor-0.4 \
  /nix/store/bjfhxx2gbrmb4n6b2bz5gqgx1043iqlx-python3.13-pvextractor-0.4-dist \
  /nix/store/5a321q7ph9kw5s9xz376s3xfxkkmbpm3-python3.14-spectral-cube-0.7.0-dist \
  /nix/store/ir8fghwi944qgxd2hilycq2zck2xnav9-python3.14-spectral-cube-0.7.0 \
  /nix/store/wmlg62ajc2a7af8w8japph5py6mhnk7h-python3.13-spectral-cube-0.7.0-dist \
  /nix/store/31f8jhkjsbwzzfdpsirc1fvlg1a08i48-python3.14-casa-formats-io-0.3.1-dist \
  /nix/store/vmq1189755brp0p0palygilmlga7wpyb-python3.13-casa-formats-io-0.3.1-dist \
  /nix/store/vc4604q77qxmwpw3hi08zhc00qg1907f-python3.14-pvextractor-0.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q058jdph3my2lrcq89qqqzynydl56gxc-python3.14-spectral-cube-0.7.0 \
  /nix/store/9briry7vhkgv6qyinqn07pxdxx0fawaa-python3.14-spectral-cube-0.7.0-dist \
  /nix/store/1y5zq62d641pk8lgz6v87613yn1qbqag-python3.13-pvextractor-0.4 \
  /nix/store/bnn43lq77wyl5i7xr1d3dda0asrf8ikc-python3.13-pvextractor-0.4-dist \
  /nix/store/q99kbqwgqwlz4xrb75wb4pa16024v9as-python3.13-spectral-cube-0.7.0-dist \
  /nix/store/i3g1415if5jifm6sa48nawqb6ri8k5f7-python3.14-pvextractor-0.4-dist \
  /nix/store/1n24xpyffj2i7dri0xanpx0140kgzyv0-python3.13-spectral-cube-0.7.0 \
  /nix/store/y1afaglfd5g08c6ywkpfkkcdzr1gqk9f-python3.13-casa-formats-io-0.3.1 \
  /nix/store/3b1zacd12dfs2ijxchp018km1ai3yfpi-python3.14-casa-formats-io-0.3.1 \
  /nix/store/cm5d0mq93dsbzvrvj895iskzs4dxhyyk-python3.14-pvextractor-0.4 \
  /nix/store/mw4p55ri7gdf6rg4vf2gx2l36iws8x1q-python3.14-casa-formats-io-0.3.1-dist \
  /nix/store/vnnh452807cf9pz8dghb3v94n3fn7dy4-python3.13-casa-formats-io-0.3.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0zqsfsqf5hd8q0yj8pbh15n64hamq4g5-python3.13-casa-formats-io-0.3.1-dist \
  /nix/store/ajh5zrcafcr1g3ph357qpl82crp705g0-python3.13-casa-formats-io-0.3.1 \
  /nix/store/bc88cl5p2fd9vwqnx6xs723l74z2cp3j-python3.14-casa-formats-io-0.3.1 \
  /nix/store/fsphs9a41bh5pll0rsssbxd3l0vp3j5i-python3.14-spectral-cube-0.7.0-dist \
  /nix/store/d2ifcw1f29x21ff0z60vlb3v25km17z8-python3.14-spectral-cube-0.7.0 \
  /nix/store/3ym09bbic9sppg7k8p5i4af065axv36j-python3.13-spectral-cube-0.7.0 \
  /nix/store/w1vjlgqr8s5j9zybwp9wpxwpmhh671n3-python3.13-spectral-cube-0.7.0-dist \
  /nix/store/vb3y7d1m5jlaibdmp8m1p00wgy9wril1-python3.14-casa-formats-io-0.3.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.casa-formats-io
- python314Packages.casa-formats-io
- python313Packages.spectral-cube
- python314Packages.spectral-cube
- python314Packages.pvextractor
- python313Packages.pvextractor

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.casa-formats-io
- python314Packages.casa-formats-io
- python314Packages.pvextractor
- python314Packages.spectral-cube
- python313Packages.spectral-cube
- python313Packages.pvextractor

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python313Packages.pvextractor
- python314Packages.pvextractor

  :white_check_mark: 4 packages built:

- python313Packages.casa-formats-io
- python313Packages.spectral-cube
- python314Packages.casa-formats-io
- python314Packages.spectral-cube
