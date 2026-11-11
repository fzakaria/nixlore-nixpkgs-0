From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.snakemake: 9.27.0 -> 9.27.1
Date: Wed, 11 Nov 2026 11:14:20 +0000
Message-ID: <586332.c6794318462@nixpkgs.nixlore.dev>
In-Reply-To: <586332@nixpkgs.nixlore.dev>
References: <586332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586332#issuecomment-6794318462
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586332`
Commit: [`6e07995d6276ff8bec5c700a59b96a980e512599`](https://github.com/NixOS/nixpkgs/commit/6e07995d6276ff8bec5c700a59b96a980e512599) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6e07995d6276ff8bec5c700a59b96a980e512599..pull/586332/head))
Merge: [`c19a6ec4caabf4bd971146081eadd255391312d9`](https://github.com/NixOS/nixpkgs/commit/c19a6ec4caabf4bd971146081eadd255391312d9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43009243993/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l83n5mpjb1r166q7h2s7l3988ks5l12j-snakemake-9.27.1-dist \
  /nix/store/kpi8inr22f0q0khh7b64ixkg8x0np49i-snakemake-9.27.1 \
  /nix/store/a1frrcr4vibsy514shvqngnarcxnfcv7-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9 \
  /nix/store/vikghmn73zn7rms10z6cjfq4q90rg6r6-snakemake-9.27.1 \
  /nix/store/zchyx4mmp1zdbadwd9ikxscw9nwphsd7-python3.13-snakemake-logger-plugin-rich-0.5.1-dist \
  /nix/store/rqgivvhjb5iwr9m09pxfbx0qg2dshg97-python3.14-snakemake-storage-plugin-xrootd-1.2.0-dist \
  /nix/store/c2zq836avgxfzqazrfsfv6z9ynwiks5d-python3.13-snakemake-logger-plugin-rich-0.5.1 \
  /nix/store/rdnqh963f6ir178w3b12lavgjszvjg8m-python3.14-snakemake-executor-plugin-cluster-generic-1.0.9-dist \
  /nix/store/lbxzcqxvjqjkfgawgzzvbw1x5d014635-python3.13-snakemake-storage-plugin-http-0.3.1-dist \
  /nix/store/5fn9qx91038wgkq1ygabwy43lg08ljzq-python3.14-snakemake-storage-plugin-s3-0.3.6-dist \
  /nix/store/ddqxlbl2s6b0zisb50g3hc6549j7rxz7-python3.14-snakemake-logger-plugin-rich-0.5.1 \
  /nix/store/qdsn69mk4cij8vzsvp5brn662c12hnlf-python3.14-snakemake-executor-plugin-cluster-generic-1.0.9 \
  /nix/store/d24rg5nj2884bzy3iyqf48yapqg3pl9b-snakemake-9.27.1-dist \
  /nix/store/gk8dydwhgnjzqnx9mzrx8i4b628vri5p-python3.13-snakemake-storage-plugin-s3-0.3.6 \
  /nix/store/x528i5s9kyk27m13c6siha23mmwlnwa8-python3.13-snakemake-storage-plugin-s3-0.3.6-dist \
  /nix/store/mjjdbp8bshirdqv2ayja71hsgc6204pl-python3.13-snakemake-storage-plugin-xrootd-1.2.0-dist \
  /nix/store/nqwx85i9qxv2qafcscvwm10rbbzim033-python3.14-snakemake-storage-plugin-http-0.3.1-dist \
  /nix/store/blg269wv35qqcj0wczy133krf92yv02a-python3.14-snakemake-storage-plugin-xrootd-1.2.0 \
  /nix/store/gczzj1l6jafysza4xk62x9wy85rd3c4l-python3.14-snakemake-storage-plugin-fs-1.1.3-dist \
  /nix/store/khyynq1f50fms8hbx82lnhall76r4bsj-snakemake-9.27.1 \
  /nix/store/f6bipn5fwgx52fdxlvh6y3gdqzw6m99a-python3.13-snakemake-storage-plugin-fs-1.1.3-dist \
  /nix/store/iaqw8kj8nsrys8dzpapnpzcj3wprd411-python3.14-snakemake-logger-plugin-rich-0.5.1-dist \
  /nix/store/q1viyv94ainmvq478hrv3ll4kq6xys00-snakemake-9.27.1-dist \
  /nix/store/8dczzkrgzvzwir86hfdw4q6knh8jiw0j-python3.13-snakemake-storage-plugin-xrootd-1.2.0 \
  /nix/store/3wafv47b3f28p58y1xaq9fvkwvwrqpq3-python3.14-snakemake-storage-plugin-http-0.3.1 \
  /nix/store/zx90mbczi85d27q24vqf2bv4164z0isn-python3.13-snakemake-storage-plugin-http-0.3.1 \
  /nix/store/lvnb21yh9kl04aj68vhcr8ck3g17bjq1-python3.14-snakemake-storage-plugin-fs-1.1.3 \
  /nix/store/xbm745lwqwzdmrxpil16c9c8x02wrgwv-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9-dist \
  /nix/store/zdnlfgbw8figs6i4mm9dfdnlfchsycy4-python3.13-snakemake-storage-plugin-fs-1.1.3 \
  /nix/store/rgr46q7l307zyv9m5cadcjz1r8miwh1s-python3.14-snakemake-storage-plugin-s3-0.3.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i8d33hms020ch5hj4w77iv5mlhkrcl06-snakemake-9.27.1 \
  /nix/store/zx5296qi6dqxcvdb692k5bmrdmzjl9hb-python3.13-snakemake-storage-plugin-xrootd-1.2.0-dist \
  /nix/store/pkhk6p7im1nsi36hj1bdijswajl8dxvs-python3.14-snakemake-storage-plugin-xrootd-1.2.0 \
  /nix/store/447ifr5dcw0az2a6qihcl7faa6n07icp-python3.14-snakemake-storage-plugin-xrootd-1.2.0-dist \
  /nix/store/68wgbdbj6sykzvda9fdrxhdfi3b9avgp-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9-dist \
  /nix/store/0qvp395vjbm9dzrwayxdn8pz65c7prkn-python3.13-snakemake-logger-plugin-rich-0.5.1-dist \
  /nix/store/w2hqy107nz9b1iijs7argpr5s0jz6y6a-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9 \
  /nix/store/vxnk8pg2h8jiirr4vj4wx1s4xcihjb5x-python3.13-snakemake-storage-plugin-http-0.3.1-dist \
  /nix/store/5jp5a7y8ga0hzgbr8d4sad5cf7cwlzwf-python3.13-snakemake-storage-plugin-fs-1.1.3 \
  /nix/store/7ndb8mzyhqwzaanxik7nxy5narn7jbc2-snakemake-9.27.1 \
  /nix/store/iw640i5r7b4mp1slljb64gmnfbsi25n8-python3.13-snakemake-logger-plugin-rich-0.5.1 \
  /nix/store/mpadwdcihsxla8a7sbbhljpjk5vhxnmh-python3.14-snakemake-executor-plugin-cluster-generic-1.0.9 \
  /nix/store/i4hknxz5jg22w33mjwv505cb077lcl8d-python3.14-snakemake-logger-plugin-rich-0.5.1-dist \
  /nix/store/rgn3nw7ky0qi7p302qwyxbnc48w99gqz-python3.14-snakemake-executor-plugin-cluster-generic-1.0.9-dist \
  /nix/store/qhlrs79av5r1wd6x2pkfhcppla4xcj9a-python3.13-snakemake-storage-plugin-xrootd-1.2.0 \
  /nix/store/np9fls10v73i5k72rcnyjmwk5lnmdi71-python3.14-snakemake-storage-plugin-http-0.3.1-dist \
  /nix/store/ix0xfcr0x4x9bw9ldqfln7jay52h3hxz-python3.13-snakemake-storage-plugin-s3-0.3.6-dist \
  /nix/store/wl9pcbzjvgdw81vbdkfbznylsc1b9acn-python3.13-snakemake-storage-plugin-s3-0.3.6 \
  /nix/store/584zjp4xbnd4w1f2r8siz5k3jpirbrgh-python3.14-snakemake-storage-plugin-s3-0.3.6 \
  /nix/store/na36sk11p5ihpqkl8jf1g9k58al3sr1z-python3.14-snakemake-storage-plugin-fs-1.1.3-dist \
  /nix/store/pcc1wajpp4b7gm4vahpxwivavpmh98sx-snakemake-9.27.1-dist \
  /nix/store/i98321qmar7iww14h3r193ap3x1va8pc-snakemake-9.27.1-dist \
  /nix/store/pd06b8a1083zqvm725bw3rmzpski2i0b-python3.14-snakemake-storage-plugin-s3-0.3.6-dist \
  /nix/store/0laxrzflplfxmkcag8vcg3rdlddh6q5y-python3.14-snakemake-storage-plugin-http-0.3.1 \
  /nix/store/l7g55815d44bg42jpl6p6gdsv90jzbjh-python3.14-snakemake-logger-plugin-rich-0.5.1 \
  /nix/store/fll06hdads7p14w9wric804cjw4kj8n5-snakemake-9.27.1 \
  /nix/store/7lx4ycgksnkbfywzzx6rsvskqfpamlzy-snakemake-9.27.1-dist \
  /nix/store/yr6ndqqdnddk760n8p0l5y4wv6swlbvd-python3.14-snakemake-storage-plugin-fs-1.1.3 \
  /nix/store/y0ry2ybhng3g6p20jfh9lfxny36j51s4-python3.13-snakemake-storage-plugin-fs-1.1.3-dist \
  /nix/store/kc2w2lpn9f9nsf54mq0xs01ynr7nr1vz-python3.13-snakemake-storage-plugin-http-0.3.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dc66cs7xrmvhs9f82m0808vsnwabr7xr-python3.14-snakemake-storage-plugin-fs-1.1.3 \
  /nix/store/bwsw747rmq84sgbask5rlzd4hipi56f1-python3.14-snakemake-storage-plugin-s3-0.3.6 \
  /nix/store/mvxc42ss2rap3nz4s4gawi6nvxbws2i1-python3.14-snakemake-storage-plugin-fs-1.1.3-dist \
  /nix/store/7y1nf7ifh8glpfqyfyxf6646jz9mihys-python3.13-snakemake-storage-plugin-s3-0.3.6-dist \
  /nix/store/1fxfqic4mq4r4kb0z931q3k2078j3188-snakemake-9.27.1-dist \
  /nix/store/glnwmlzy5r84kl9yimznca596jlf7wl5-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9-dist \
  /nix/store/j44s4shc49rxa2y42wwmqvq7naykld62-python3.13-snakemake-storage-plugin-fs-1.1.3 \
  /nix/store/cdymnf254b6ywxbwjxvj4850k8bjay8d-python3.13-snakemake-storage-plugin-s3-0.3.6 \
  /nix/store/k2kn01lcvd08gnczyh57470kai4yniyw-python3.13-snakemake-storage-plugin-http-0.3.1-dist \
  /nix/store/knqakrhlr1s5vy9m147w9rkj4b8q9ih8-python3.14-snakemake-storage-plugin-http-0.3.1 \
  /nix/store/9xfjh3mix4dgdk36nnn4ipwyd2fgahfr-python3.13-snakemake-logger-plugin-rich-0.5.1-dist \
  /nix/store/gv3d4b6pzw42hyb9c30ahhvpwivb44f9-python3.13-snakemake-executor-plugin-cluster-generic-1.0.9 \
  /nix/store/qh6dsaw7z5c4sh4cxpq4wkhm5pypi7zq-python3.13-snakemake-storage-plugin-fs-1.1.3-dist \
  /nix/store/ad9a6ghvfpl9bzl00875w5aflkbwrfbq-python3.14-snakemake-storage-plugin-s3-0.3.6-dist \
  /nix/store/i0npya5k8c6030dx201pkdh4kpkmila2-python3.13-snakemake-storage-plugin-http-0.3.1 \
  /nix/store/flbw8gl02krab7b4jj9pz338m8dwpqy4-python3.14-snakemake-logger-plugin-rich-0.5.1-dist \
  /nix/store/pfw6v8vvk6b5vcidic8cz70fknvj9dsf-snakemake-9.27.1-dist \
  /nix/store/0bq4pgasbw0xf5g8ccr5q2c37jxrl4lx-python3.14-snakemake-executor-plugin-cluster-generic-1.0.9-dist \
  /nix/store/6jnyigfwjg84kvj2r5p01g0drmfmlb10-snakemake-9.27.1 \
  /nix/store/8csbw1mhkyqpmmkyr1w31c4ykri0hx6w-snakemake-9.27.1-dist \
  /nix/store/sj5019iqkvkd1nrw9p6sxh519ydq3ggm-snakemake-9.27.1 \
  /nix/store/7cydyivq6j8sk80k3hmi3w7c91i6bvnn-python3.14-snakemake-storage-plugin-http-0.3.1-dist \
  /nix/store/gjiaax3fmsmxmqv4k5l3vk71yyvdigi6-python3.13-snakemake-logger-plugin-rich-0.5.1 \
  /nix/store/xwmc6p0fkz4zs7bgcvsgksqcjxrhs1q6-python3.14-snakemake-executor-plugin-cluster-generic-1.0.9 \
  /nix/store/kcm5lmf9pnffv4gcqfynhlfhisc5zcd8-python3.14-snakemake-logger-plugin-rich-0.5.1 \
  /nix/store/5jc9rcygb8wwadd0yfi91i71786mgb2k-snakemake-9.27.1
```
---
### `x86_64-linux`

  :white_check_mark: 15 packages built:

- python313Packages.snakemake
- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.snakemake-executor-plugin-cluster-generic
- python314Packages.snakemake
- python314Packages.snakemake-logger-plugin-rich
- python314Packages.snakemake-storage-plugin-http
- python314Packages.snakemake-storage-plugin-s3
- python314Packages.snakemake-storage-plugin-fs
- snakemake
- python314Packages.snakemake-executor-plugin-cluster-generic
- python314Packages.snakemake-storage-plugin-xrootd

---
### `aarch64-linux`

  :white_check_mark: 15 packages built:

- python313Packages.snakemake
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snakemake-storage-plugin-fs
- python314Packages.snakemake
- python314Packages.snakemake-executor-plugin-cluster-generic
- python314Packages.snakemake-storage-plugin-fs
- python314Packages.snakemake-storage-plugin-s3
- python314Packages.snakemake-storage-plugin-xrootd
- snakemake
- python314Packages.snakemake-logger-plugin-rich
- python314Packages.snakemake-storage-plugin-http

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 13 packages built:

- python313Packages.snakemake
- python313Packages.snakemake-executor-plugin-cluster-generic
- python313Packages.snakemake-logger-plugin-rich
- python313Packages.snakemake-storage-plugin-fs
- python313Packages.snakemake-storage-plugin-http
- python313Packages.snakemake-storage-plugin-s3
- python314Packages.snakemake
- python314Packages.snakemake-executor-plugin-cluster-generic
- python314Packages.snakemake-logger-plugin-rich
- python314Packages.snakemake-storage-plugin-fs
- python314Packages.snakemake-storage-plugin-http
- python314Packages.snakemake-storage-plugin-s3
- snakemake
