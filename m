From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyx: 0.17 -> 0.18
Date: Sun, 25 Oct 2026 09:55:02 +0000
Message-ID: <577744.c6396194119@nixpkgs.nixlore.dev>
In-Reply-To: <577744@nixpkgs.nixlore.dev>
References: <577744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577744#issuecomment-6396194119
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577744`
Commit: [`7b87465fa1d6f27468a07087877475d21e97b605`](https://github.com/NixOS/nixpkgs/commit/7b87465fa1d6f27468a07087877475d21e97b605) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7b87465fa1d6f27468a07087877475d21e97b605..pull/577744/head))
Merge: [`e1936827fffb7f0b251423e6b47d53d4f986506f`](https://github.com/NixOS/nixpkgs/commit/e1936827fffb7f0b251423e6b47d53d4f986506f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40181691577/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wziwgpvmsy59drirvn3drlkdapifig6h-python3.14-snappy-3.3.2-doc \
  /nix/store/a0y8z03isdzbm0n4pivmkk2igigwx4s1-python3.14-snappy-3.3.2-dist \
  /nix/store/yfm154mgfnjl82yw6lxx2h2k039607kh-python3.13-snappy-3.3.2-dist \
  /nix/store/sk0zaxanclrpdsd6c5qr17f5kp042nhv-python3.13-snappy-3.3.2-doc \
  /nix/store/yjdibyf9rgb0628d51py4nr0g2c93xy1-python3.14-pyx-0.18-dist \
  /nix/store/99ywja62kwjqmjd91zglvmq4z1jjz33k-python3.14-snappy-3.3.2-dist \
  /nix/store/m5jw0w7inmf4gf1msb0z66yl56z9ryd8-python3.13-pyx-0.18-dist \
  /nix/store/mq3yr3893yks7j90c8m8rh3r7ngjic8s-python3.13-snappy-3.3.2 \
  /nix/store/50n21csbs3dvd8lr8cxppmvaj3wycnxz-python3.14-snappy-3.3.2 \
  /nix/store/7czh7ymd25pglarr4j2x6v7bq5i6f0vc-python3.14-snappy-3.3.2 \
  /nix/store/8cmckfc3yb50p4fgmkmkyw7wlfh1f8c0-python3.13-pyx-0.18 \
  /nix/store/1wn7fdprdb74z1m4dpvi45w0f0qxrav7-python3.14-pyx-0.18 \
  /nix/store/mrm0i6p0jwvmq2s78c686qbp6jgg06zr-python3.14-snappy-3.3.2-doc
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/asbb7pyy87cp5rbrrww6f504h5bzgsxp-python3.14-snappy-3.3.2 \
  /nix/store/wpv11kligzcv2n1qap7q19hl50dkd75s-python3.14-snappy-3.3.2-doc \
  /nix/store/xhaav9l0q579phsghk8g8agq12pilxrm-python3.14-snappy-3.3.2 \
  /nix/store/h8i4xrl5fgi9f03ndyd26j67dmk5pj5c-python3.13-snappy-3.3.2-doc \
  /nix/store/gpazys4ncbckb9q63815mwavbfiag9wl-python3.13-snappy-3.3.2-dist \
  /nix/store/bwi345a95phxdz8wxsnfwi04l9vs2gqb-python3.14-pyx-0.18 \
  /nix/store/zddlclxiizky1a7z2cr1h29979n7dr2n-python3.14-pyx-0.18-dist \
  /nix/store/4ifwwar9bz4cgj5p5yfxc6j75nzgjqyc-python3.14-snappy-3.3.2-dist \
  /nix/store/4nxrsmg86c7gkfibycnfmfddyziqgrq3-python3.14-snappy-3.3.2-dist \
  /nix/store/1723ql8jmgvy5qv5gl5bhi6x11j5mxf8-python3.13-pyx-0.18 \
  /nix/store/x5l4cndx40m9m0vd2qsj597xzk5f4rz6-python3.14-snappy-3.3.2-doc \
  /nix/store/5gjpa4j5d4kdsxaf9y8d0l2s5mk0495i-python3.13-snappy-3.3.2 \
  /nix/store/rj9zww1ia089r8r6yyhpwmv5rqdxqg8x-python3.13-pyx-0.18-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mvp7q8b30igkf5krx1555ch2r119qn1i-python3.14-snappy-3.3.2-doc \
  /nix/store/vgpf38aqs0qga90zc3l98sc8fndd5bya-python3.14-snappy-3.3.2-dist \
  /nix/store/xj9qsggr9bplwfaqi7n9s0bwygrb5gk7-python3.14-pyx-0.18 \
  /nix/store/w34np31z6fg1rhrhp4byfxw13bglwvgk-python3.13-pyx-0.18 \
  /nix/store/ijmjapj5mxn7w2gjh5hwb1s5c5mww7ms-python3.14-pyx-0.18-dist \
  /nix/store/lnj29ww3vqcf4hlnmyyc4qs3cg9pfrvx-python3.13-snappy-3.3.2 \
  /nix/store/khihaj7ksgcnfqh4yixwv9fparwgqnxb-python3.14-snappy-3.3.2-doc \
  /nix/store/8544li2q2b2ks9lmkldr12lqnnjqvg8m-python3.14-snappy-3.3.2-dist \
  /nix/store/ck5d30hr6av36pdv2jy6cklvdh1ng192-python3.14-snappy-3.3.2 \
  /nix/store/51mr82vdvzk4hm3hb7bn4x8hnbqpl6wz-python3.13-snappy-3.3.2-doc \
  /nix/store/szsi7dpa6nawxhgjs3294b96i9sh99sf-python3.13-snappy-3.3.2-dist \
  /nix/store/nxi89jbakcsqyrwx97hm20hv2kwc1s64-python3.13-pyx-0.18-dist \
  /nix/store/n30xnx2irqd0sn64s697n7dp3xkxzj9j-python3.14-snappy-3.3.2
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python314Packages.pyx
- python313Packages.pyx
- python314Packages.snappy
- snappy-topology
- python313Packages.snappy

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.pyx
- python314Packages.pyx
- python314Packages.snappy
- snappy-topology
- python313Packages.snappy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 5 packages built:

- python313Packages.pyx
- python313Packages.snappy
- python314Packages.pyx
- python314Packages.snappy
- snappy-topology
