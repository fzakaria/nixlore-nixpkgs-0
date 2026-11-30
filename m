From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astyle: 3.6.26 -> 3.6.28
Date: Mon, 30 Nov 2026 09:23:26 +0000
Message-ID: <595418.c7274141598@nixpkgs.nixlore.dev>
In-Reply-To: <595418@nixpkgs.nixlore.dev>
References: <595418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595418#issuecomment-7274141598
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595418`
Commit: [`bad9b8114ff54332940b12a59e1d2eba0dbc81e0`](https://github.com/NixOS/nixpkgs/commit/bad9b8114ff54332940b12a59e1d2eba0dbc81e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bad9b8114ff54332940b12a59e1d2eba0dbc81e0..pull/595418/head))
Merge: [`1ca41dc3e13b1e87147adb1d4556d87c9b7ad334`](https://github.com/NixOS/nixpkgs/commit/1ca41dc3e13b1e87147adb1d4556d87c9b7ad334)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46385179167/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y2vrq3hhn8s60ypqxbyhf6y1xr36nz1q-kdev-php-26.08.3-dev \
  /nix/store/jqxnvjhn5vsl8fia5v1hxb19j2l31arg-kdev-python-26.08.3-devtools \
  /nix/store/01h3yqgasvayv3n96hm3ywws0vc78k3l-kdev-php-26.08.3 \
  /nix/store/gk90pg2s97rgd35rjy11389x3rggpb1f-kdev-python-26.08.3 \
  /nix/store/vdm7sis3vxzijxd42lh43qbj7lfzri8h-astyle-3.6.28 \
  /nix/store/k2aq91j1dmff83d40plqpz5r85d3wvav-kdev-python-26.08.3-dev \
  /nix/store/x2gd12icg757lwgf0cjfxyi30jzh7a8r-kdevelop-26.08.3 \
  /nix/store/09sdqf79ciqkqxq1jh9rfsns9pcz1nll-kdevelop-26.08.3-dev \
  /nix/store/xai359zn186ddi6h8q2gj1cjcccn2bpa-kdev-php-26.08.3-devtools \
  /nix/store/sawqknvqwbqqrrsl52qww3xsamxm4crh-astyle-3.6.28 \
  /nix/store/64w6jckavh5yg2m28z4ajh2qmphkv5di-kdev-python-26.08.3-debug \
  /nix/store/h24nxnyjn44g7x6hqc0p9igc5l09d7w1-kdev-php-26.08.3-debug \
  /nix/store/3hid19081bv0jvqnl1z45ncgsnq4c48p-kdevelop-26.08.3-devtools \
  /nix/store/my4msnzffd3fjmmll9rkzmc037zfykkz-kdevelop-26.08.3-debug
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kisfqqdd8ggf8flwnfzcgahkz0zkx0n4-kdevelop-26.08.3-debug \
  /nix/store/cws11qa02iiar2sbdjb4492ia2c8a0zl-kdevelop-26.08.3-devtools \
  /nix/store/29h98jycl0ajs81jvq7aadcy14909f3a-kdevelop-26.08.3-dev \
  /nix/store/d6xqpw4d6s215ndgk1p4ri3z98m3nihm-kdev-python-26.08.3-devtools \
  /nix/store/qq3jcbrag1jiikv4v2ypm9zilddfn660-kdevelop-26.08.3 \
  /nix/store/19kv20i7w1c5p984wr36vrjvagmdg5za-kdev-python-26.08.3-debug \
  /nix/store/98b9g1ahwpiy6cnrqs0wf2388bz9cpwj-kdev-php-26.08.3 \
  /nix/store/qd9hxvww2lnix6y0qc72wyhg87vnfry5-kdev-php-26.08.3-devtools \
  /nix/store/13ijr266ijlch86f5qxhz2aczzymkn5z-kdev-python-26.08.3-dev \
  /nix/store/yc1m8s02xgjaifhj7p6dlf8cgc87s0vh-kdev-python-26.08.3 \
  /nix/store/2digh6qgdg3jg84fqwpqbq7s9mhpf2h9-kdev-php-26.08.3-debug \
  /nix/store/c7c3fgn5dmw4h0jpgl13640jnzbcjall-astyle-3.6.28 \
  /nix/store/c0ncckdaxk4khdcncywmq6c0whbzwb61-astyle-3.6.28 \
  /nix/store/1xwy6hqz9dmg79925vy59daf37rwyws3-kdev-php-26.08.3-dev
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gjskpchzbchyfnxi4z626pwzw9sc6bas-astyle-3.6.28 \
  /nix/store/mdkan9sqgjs70g1p15lk2436iw66q7kk-astyle-3.6.28
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- astyle
- kdePackages.kdevelop
- libastyle
- kdePackages.kdev-python
- kdePackages.kdev-php

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- astyle
- kdePackages.kdevelop
- libastyle
- kdePackages.kdev-python
- kdePackages.kdev-php

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- astyle
- libastyle
