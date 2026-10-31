From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.execnb: 0.3.2 -> 0.3.4
Date: Sat, 31 Oct 2026 07:49:43 +0000
Message-ID: <508957.c6540806118@nixpkgs.nixlore.dev>
In-Reply-To: <508957@nixpkgs.nixlore.dev>
References: <508957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508957#issuecomment-6540806118
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 508957`
Commit: [`f17bdd8c5869881fa00791c83865ed02f5133ac8`](https://github.com/NixOS/nixpkgs/commit/f17bdd8c5869881fa00791c83865ed02f5133ac8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f17bdd8c5869881fa00791c83865ed02f5133ac8..pull/508957/head))
Merge: [`8203fa19f0e860dd75e9a11dc09752bc25b278a4`](https://github.com/NixOS/nixpkgs/commit/8203fa19f0e860dd75e9a11dc09752bc25b278a4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41180759814/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jw7kndds1wiwqlqmzswp99px6vxvpgb0-python3.13-nbdev-3.3.12 \
  /nix/store/6kr3bnfrr26mnykfwqhx932lhapsy4rw-python3.13-execnb-0.3.3 \
  /nix/store/s0bf32jxqhscn83sw55j8nir59gz0ik7-python3.13-nbdev-3.3.12-dist \
  /nix/store/c3bd89vn1fy595m94qkck0rjihm5x4y7-python3.14-execnb-0.3.3-dist \
  /nix/store/f2zzz8g0m36sj0vgv968b6zya3d1w9s0-python3.14-nbdev-3.3.12-dist \
  /nix/store/z7j224jrz6gj0q8cc73kkvhb58ynv8ds-python3.14-nbdev-3.3.12 \
  /nix/store/x7jdqrs5swxpwmvss6qdpl728k2hzcrj-python3.13-execnb-0.3.3-dist \
  /nix/store/bz75l831yckffn8wyflkxc0ywxl3wh4q-python3.14-execnb-0.3.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/slqy4zffawxsfqjzyq5z9szr5ihiwrbb-python3.14-execnb-0.3.3 \
  /nix/store/5nrh5nczxnkivbh7a4b30kg4jrdd38h4-python3.14-nbdev-3.3.12-dist \
  /nix/store/08y1z13ymiv1w78b1s6549f5k5dshy39-python3.14-nbdev-3.3.12 \
  /nix/store/h3njwfdp9p952amdvhqk9jw9jpilxa33-python3.13-nbdev-3.3.12-dist \
  /nix/store/hdl1lws04kck9dfrnxzh4grrk3a3p7lv-python3.13-execnb-0.3.3-dist \
  /nix/store/7ixmz5pgfgx26bbb10v4p0ddllz09782-python3.13-execnb-0.3.3 \
  /nix/store/48vhzkgk8pnggdv4m2887ps4f53mjy4k-python3.14-execnb-0.3.3-dist \
  /nix/store/v7cp3n77n5bljrcklf0sp8fmjnp4kwrf-python3.13-nbdev-3.3.12
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0l96j1g4s0g7a63qj3y7zakkgbnnh0jk-python3.13-execnb-0.3.3-dist \
  /nix/store/x14c1hjh75y4fx201p32sfansg0hlra2-python3.14-nbdev-3.3.12-dist \
  /nix/store/nafchy3r0j4znazwz89kd27bzz9r51pn-python3.14-nbdev-3.3.12 \
  /nix/store/x6vp3k62ad7ksfwj6ac7ky112xd8zacw-python3.14-execnb-0.3.3-dist \
  /nix/store/v3ypsf30ribiwq4km37z2nhc1529w3yl-python3.13-nbdev-3.3.12-dist \
  /nix/store/01525dkqwhqag6jjj9iycipqzyzf1wkr-python3.14-execnb-0.3.3 \
  /nix/store/3rx3k72q6kksi3kw3r6zbmygw89cdycl-python3.13-nbdev-3.3.12 \
  /nix/store/98brmjipicsdpchq5d8sd1k2chmywgks-python3.13-execnb-0.3.3
```
---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.execnb
- python313Packages.execnb
- python314Packages.nbdev
- python313Packages.nbdev

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python314Packages.execnb
- python313Packages.execnb
- python314Packages.nbdev
- python313Packages.nbdev

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 4 packages built:

- python313Packages.execnb
- python313Packages.nbdev
- python314Packages.execnb
- python314Packages.nbdev
