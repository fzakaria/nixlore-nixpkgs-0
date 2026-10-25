From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unihan-database: 17.0.0 -> 18.0.0
Date: Sun, 25 Oct 2026 00:38:24 +0000
Message-ID: <576826.c6391507636@nixpkgs.nixlore.dev>
In-Reply-To: <576826@nixpkgs.nixlore.dev>
References: <576826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576826#issuecomment-6391507636
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576826`
Commit: [`9fb90ad7c3d1084853992de9f804b3a7e7cb6327`](https://github.com/NixOS/nixpkgs/commit/9fb90ad7c3d1084853992de9f804b3a7e7cb6327) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9fb90ad7c3d1084853992de9f804b3a7e7cb6327..pull/576826/head))
Merge: [`2c36baa7cbc8955f7f05efdad928e75fa4c46a6c`](https://github.com/NixOS/nixpkgs/commit/2c36baa7cbc8955f7f05efdad928e75fa4c46a6c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40146836157/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jk13qdnimb8xb9imc6zzvkml00zj28gr-gucharmap-17.0.2 \
  /nix/store/mxsmkmbldhq5qd24xvvgzfjavg1cam2g-bluefish-2.4.2 \
  /nix/store/cyr0sfpw49k35rw8c11yrzgaiqbpp3sv-mate-panel-with-applets-1.28.7 \
  /nix/store/69a63cmxid1xv01hligh0d31al0yh241-mate-panel-with-applets-1.28.7-man \
  /nix/store/z0cz2884ls9ccvsx413s7ghj6sb51jmn-mate-applets-1.28.1-man \
  /nix/store/29wssc0jns7lvmggpl0j8zmdwdzbcm99-gnome-applets-3.58.0 \
  /nix/store/jdx501qmspnrs5y34jpxwmg1carlsmkw-gucharmap-17.0.2-dev \
  /nix/store/2aba5v6a4hy15di3vz1pa6rh188sy6ma-mate-tweak-22.10.0 \
  /nix/store/qr3ysgnrxcpqww037bz1a9rr58mnxpdj-mate-tweak-22.10.0-dist \
  /nix/store/pqfvl1s0haf5rngp94fxk7r4lr6p2y76-unihan-database-18.0.0 \
  /nix/store/5brwvqdxi0fvvfwv3w72h48a6fq392hr-mate-applets-1.28.1 \
  /nix/store/7f9c9q2irgclx7hhjf3ck7mq4x335i5z-gucharmap-17.0.2-devdoc \
  /nix/store/fdlx33cfqnd6qy6i69w3qbgvnw1ibgn1-gucharmap-17.0.2-lib
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w64jrfr31d4b6jkb0pdg83fp4wncfc6c-gucharmap-17.0.2-dev \
  /nix/store/xd8cdxdjiiwzlk6hqpdjq0bdygzqzp58-mate-panel-with-applets-1.28.7 \
  /nix/store/28ljsa6042a9rp72gws0nvrakv2dddzx-gucharmap-17.0.2-devdoc \
  /nix/store/9xs3gs20gyy1qq2jlc7aqbqv62nb1kz4-bluefish-2.4.2 \
  /nix/store/8pdqdi15ypmnjlml8x37c3v6aj8pjk9s-mate-applets-1.28.1-man \
  /nix/store/mqfldvch865r32wm3ca7l7ncl6sjpqdg-gucharmap-17.0.2-lib \
  /nix/store/fbp61hb2gpzphw2y11brb2z7c0lqdwqi-unihan-database-18.0.0 \
  /nix/store/96sgxjqljn3dya6zjd9fzpx1d87f7bjb-mate-applets-1.28.1 \
  /nix/store/iznqg06b2d5hmr5ppbcivkz3kxs7y991-gucharmap-17.0.2 \
  /nix/store/2d01zp2jbpcnizg6n0iy49zcczjh3vg7-mate-tweak-22.10.0 \
  /nix/store/ncs7wq1qrp62ahflnrk8snbw24hlfnmx-gnome-applets-3.58.0 \
  /nix/store/s1zc5gmjd6xl313k6219wgcdshrj3cbz-mate-panel-with-applets-1.28.7-man \
  /nix/store/sjybp7azz7h4x6b16pcrmrnx66al7zqi-mate-tweak-22.10.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i4lb0d3gp5kdiikfgw25q9ipklpgyvb0-unihan-database-18.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- gucharmap
- bluefish
- mate-applets
- mate-tweak
- unihan-database
- mate-panel-with-applets
- gnome-applets

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- gucharmap
- bluefish
- mate-applets
- mate-tweak
- unihan-database
- mate-panel-with-applets
- gnome-applets

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- unihan-database
