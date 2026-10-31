From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cimg: 3.7.6 -> 4.0.8
Date: Sat, 31 Oct 2026 22:04:23 +0000
Message-ID: <538292.c6549737728@nixpkgs.nixlore.dev>
In-Reply-To: <538292@nixpkgs.nixlore.dev>
References: <538292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538292#issuecomment-6549737728
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 538292`
Commit: [`2bbf3a7fa5101a6eda6fc4e64bbf8861bc43cfe7`](https://github.com/NixOS/nixpkgs/commit/2bbf3a7fa5101a6eda6fc4e64bbf8861bc43cfe7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2bbf3a7fa5101a6eda6fc4e64bbf8861bc43cfe7..pull/538292/head))
Merge: [`052989758f6685e609427eb2d03c7072570980f7`](https://github.com/NixOS/nixpkgs/commit/052989758f6685e609427eb2d03c7072570980f7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41238453403/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jcmlxv04fyz1zx67qfmam52m03s27as5-linuxdeploy-0-unstable-2026-04-12 \
  /nix/store/rnggj76n985kwvxsf1j822yfndaq2vdd-pHash-0.9.6 \
  /nix/store/yzni91k6w695pc5pki0spn1fx2widhhg-cimg-4.0.7-doc \
  /nix/store/48r1d3yr7ac4a4xk2cvk0rv05z2aqvdp-librelane-3.0.14-dist \
  /nix/store/7rvjadlwpiarkdhbal17gp0sxvl82vac-librelane-3.0.14 \
  /nix/store/2bl04x8irr00x75lbm233bj7gqv5cfkq-cimg-4.0.7 \
  /nix/store/dksmmmji7hlxvv8148ggf767nd5szp7v-imgcat-2.6.0 \
  /nix/store/l933mma2zxw77d0f89s8v0d13jxcngq0-linuxdeploy-plugin-qt-0-unstable-2026-03-07 \
  /nix/store/jc2x5xd4x0v08x657smr9avw1la8822w-openroad-26Q3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ba3byc244rsfv82d18x52iirgagclgq9-linuxdeploy-plugin-qt-0-unstable-2026-03-07 \
  /nix/store/wh401465krwkv7xwih04afbxsmb107dw-cimg-4.0.7 \
  /nix/store/09xm6sxaacpsyi1bjqadadvc38asnsjr-librelane-3.0.14-dist \
  /nix/store/yzji2ia8ibx60c25mcxyx4nggb4bxg9a-librelane-3.0.14 \
  /nix/store/zi9a7l5jq4q0f0w8c2116r2wb6b20ksf-cimg-4.0.7-doc \
  /nix/store/zb1bba0g9aia73jgk1raz8izws9qfzc2-imgcat-2.6.0 \
  /nix/store/smckw9y7a3hm0mxq9m0zs3hyxl90n04j-openroad-26Q3 \
  /nix/store/jh23qhgkb2b60yc28viv429lj794h4k7-linuxdeploy-0-unstable-2026-04-12 \
  /nix/store/srkd2m835dk1v1mq10c23n152bq77ghl-pHash-0.9.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dg93nyd7352b3bxpnhagaln0jpjwvyqk-cimg-4.0.7-doc \
  /nix/store/d4l0jwsbqwpy0568x02s3limnsbiwlj0-imgcat-2.6.0 \
  /nix/store/7cik7wfyl2bsacv1mry5qhiq1df0428x-cimg-4.0.7
```
---
### `x86_64-linux`

  :x: 8 packages failed to build:

- gimp-with-plugins
- gimpPlugins.gmic
- gmic
- gmic-qt
- ansel
- darktable
- photoview
- photoprism

  :white_check_mark: 7 packages built:

- cimg
- imgcat
- linuxdeploy
- linuxdeploy-plugin-qt
- openroad
- phash
- librelane

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- ansel
- gimpPlugins.gmic
- gmic
- gmic-qt
- gimp-with-plugins
- darktable
- photoview
- photoprism

  :white_check_mark: 7 packages built:

- cimg
- imgcat
- linuxdeploy
- linuxdeploy-plugin-qt
- openroad
- phash
- librelane

---
### `aarch64-darwin` (sandbox = true)

  :x: 5 packages failed to build:

- darktable
- gmic
- gmic-qt
- openroad
- phash

  :white_check_mark: 2 packages built:

- cimg
- imgcat
