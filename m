From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hivex: 1.3.24 -> 1.3.26
Date: Wed, 11 Nov 2026 11:09:15 +0000
Message-ID: <586516.c6794214893@nixpkgs.nixlore.dev>
In-Reply-To: <586516@nixpkgs.nixlore.dev>
References: <586516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586516#issuecomment-6794214893
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586516`
Commit: [`fa905828f0e27b0f130e63cb0770cb64710b6354`](https://github.com/NixOS/nixpkgs/commit/fa905828f0e27b0f130e63cb0770cb64710b6354) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fa905828f0e27b0f130e63cb0770cb64710b6354..pull/586516/head))
Merge: [`e6bbc0b87abe8525dc7d460a7e79a947a3248980`](https://github.com/NixOS/nixpkgs/commit/e6bbc0b87abe8525dc7d460a7e79a947a3248980)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43007562531/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w11qpn242fxiyr8c3c6zpd31ghrzr1i8-distrobuilder-3.4.0 \
  /nix/store/ygphq2qxsqa3lb4gvjl7py75vgv2layi-vagrant-2.4.9 \
  /nix/store/8s09jr3c9mh1xwcb94009rmidniyglch-diffoscope-338-man \
  /nix/store/67sa3svj8gznfnmqkxwl21kfndmmcbh7-libguestfs-1.56.2 \
  /nix/store/hkqn1jv9ssj9pzln2ih1amhpdypi0wn1-diffoscope-338 \
  /nix/store/iqj18s8mssmiw94ssq1y0csk6rq4b4wf-libguestfs-1.56.2-guestfsd \
  /nix/store/x8j7dn16y075hvzjhwnk71pfqrkc8j1v-diffoscope-338-dist \
  /nix/store/8473wbaxy3liljw43rhglvg4ja2xksg0-libguestfs-1.56.2 \
  /nix/store/n04f4f0xwkqb0wz6pjkd56p9rhqkf2vd-hivex-1.3.25 \
  /nix/store/5j3naynl5wqzm0i3n55l0wl3q3inb9dh-libguestfs-1.56.2-guestfsd \
  /nix/store/n0van45b0y33yf4il0gjqrvvaxx10gpx-virt-v2v-2.8.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/krg5chs8k1rp67f85ki4p0vw7vxqmy1n-hivex-1.3.25 \
  /nix/store/sbn8ila9i62wh5875kybmbiny3aml8kd-libguestfs-1.56.2-guestfsd \
  /nix/store/7yhcqwb5ssj1iiwwwyqxvb5m38y86jrr-diffoscope-338 \
  /nix/store/fhvb4z4snq8f5bjqjyakgh7masg59df1-diffoscope-338-dist \
  /nix/store/rwndy91dy38vnlhj50fs9viazlz8m6f0-diffoscope-338-man \
  /nix/store/94rizwd37gp79rjlv2wldsfag8cjs5nk-libguestfs-1.56.2 \
  /nix/store/1cwxilpv3yxfjbgyy8bs4wx1skgprj3h-libguestfs-1.56.2 \
  /nix/store/sd12k617m66mdzf86nn2l7nq3avxb434-libguestfs-1.56.2-guestfsd \
  /nix/store/m2ldjqb89c6n5cnn48yrgyk35fd05437-vagrant-2.4.9
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- hivex
- distrobuilder
- libguestfs (python314Packages.guestfs)
- vagrant
- python313Packages.guestfs
- virt-v2v
- diffoscope

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- hivex
- libguestfs (python314Packages.guestfs)
- python313Packages.guestfs
- vagrant
- diffoscope

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- hivex
