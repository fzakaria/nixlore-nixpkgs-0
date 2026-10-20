From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uhi: 1.2.0 -> 1.2.1
Date: Tue, 20 Oct 2026 11:07:46 +0000
Message-ID: <573829.c6289480241@nixpkgs.nixlore.dev>
In-Reply-To: <573829@nixpkgs.nixlore.dev>
References: <573829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573829#issuecomment-6289480241
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 573829`
Commit: [`817a74ac4a43dda8650b243a8727caec5634a672`](https://github.com/NixOS/nixpkgs/commit/817a74ac4a43dda8650b243a8727caec5634a672) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/817a74ac4a43dda8650b243a8727caec5634a672..pull/573829/head))
Merge: [`b3699054b9095d2550368ec993e2197e145b5ded`](https://github.com/NixOS/nixpkgs/commit/b3699054b9095d2550368ec993e2197e145b5ded)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39409212852/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gx00qwpck0rqv6x8ilk313mw366rcc0k-python3.14-coffea-2026.9.0 \
  /nix/store/963j964klfsv4g7cai65avbw0qfafpli-python3.14-coffea-2026.9.0-dist \
  /nix/store/h2bdgisar29y1nl936zwkylrxp2xp8i6-python3.13-coffea-2026.9.0-dist \
  /nix/store/v7bb2i1zxn4gapi9ckqcsjlf3qac28mf-python3.13-hepdata_lib-0.21.0-dist \
  /nix/store/kqp3jlcrihm096pqskvwxp8mrx20vah1-python3.14-mplhep-1.3.3-dist \
  /nix/store/f3lwagch8m9m8wd03iydn5s6kpway030-python3.13-coffea-2026.9.0 \
  /nix/store/qx723zi5f22pbi86h370g8f8wyk8v7g8-python3.13-hist-2.12.0-dist \
  /nix/store/fzjqmx6r9sk00mbvcskhalp8182fgabi-python3.13-mplhep-1.3.3 \
  /nix/store/58ydrfp5lszkg0638xc75and2c3mv0l1-python3.14-mplhep-1.3.3 \
  /nix/store/877qy6x223s2n4fxdwgw5rl0q87dzh6r-python3.14-hist-2.12.0-dist \
  /nix/store/qhsgviilzn2a0syjbv9y16dp0m4p87g9-python3.14-hepdata_lib-0.21.0-dist \
  /nix/store/h1r6g0rag2cp3r70jx1w8zygda0yja8v-python3.14-uhi-1.2.1-dist \
  /nix/store/3pz8kahjlrvr26vip26nb0v187vd509q-python3.14-uhi-1.2.1 \
  /nix/store/cpnl76vpz0p2b039j2rx9lbls124gjf3-python3.14-hepdata_lib-0.21.0 \
  /nix/store/5dnjxpcyz4j4cc04r97dlqq541f4awxd-python3.13-mplhep-1.3.3-dist \
  /nix/store/vshayvh6vlr29bdka5rpr5xwqwnk7f7c-python3.14-histoprint-2.7.1-dist \
  /nix/store/8gkmwmrwqry85495d369i9p2l75iwxy9-python3.13-hepdata_lib-0.21.0 \
  /nix/store/r6q86dkc8405qp9l6fnijlnk577zz6br-python3.14-hist-2.12.0 \
  /nix/store/dz0fi5cxfr83nv5kdx4r1dw0p7cw5m65-python3.13-uhi-1.2.1 \
  /nix/store/whn44i4pwf5q8g0xjddcki3yrz2wk9df-python3.13-histoprint-2.7.1-dist \
  /nix/store/7wa60028x43nynispyq42pflrjf3bbcj-python3.14-histoprint-2.7.1 \
  /nix/store/w8y5qf5di81246r0ip55ggvn1n4zd2ak-python3.13-histoprint-2.7.1 \
  /nix/store/xhif4grkh6mclnnji6hy9801rnj8knb8-python3.13-uhi-1.2.1-dist \
  /nix/store/lpqfgzvkv141fcrw61qjfxkvlqg1syfq-python3.13-hist-2.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bwdrbh6l1vbc940nxsvscf3r32644h2j-python3.14-coffea-2026.9.0 \
  /nix/store/ygs7a3akrkwgx6a4wpz671scd0sd823j-python3.13-uhi-1.2.1-dist \
  /nix/store/6y5v9fflza9r8kfrxf4ps2czkh8vpf0r-python3.14-uhi-1.2.1-dist \
  /nix/store/44l82bz61x6vj2nj1iqa86gb1bvdl734-python3.13-coffea-2026.9.0-dist \
  /nix/store/cvyznnkdw64y47qbbg2m32bi7y9bzblh-python3.14-coffea-2026.9.0-dist \
  /nix/store/aighb24sh0qq9yrfhqv4sgmj8yk3sjh9-python3.13-uhi-1.2.1 \
  /nix/store/pwzjmbrwjxq2q0z2qaj11dgigpk5fgva-python3.13-histoprint-2.7.1 \
  /nix/store/xdslmhbv9xhwvknxkpcrjvq6jl7ds5j4-python3.14-histoprint-2.7.1-dist \
  /nix/store/rr5pkvnh93bmn68agrfd2cj3irv7hbq4-python3.14-histoprint-2.7.1 \
  /nix/store/86dp7p227vf1w43w3iis8xxdgvqsd40p-python3.13-hepdata_lib-0.21.0-dist \
  /nix/store/1p4fnkwz99l02qvaad22ysqga5sdg3pz-python3.14-mplhep-1.3.3-dist \
  /nix/store/c2sbszdfdyxwachp3cf52vdlw44lwb41-python3.14-hepdata_lib-0.21.0-dist \
  /nix/store/wlfydh3q13kimia93d8ic5mjhd58jif1-python3.14-uhi-1.2.1 \
  /nix/store/axhkcgqvg7pzlvs8l698dd0y9x04b8lj-python3.13-hist-2.12.0-dist \
  /nix/store/1hdm61knhp4xlbpfj6ga7bs1psqnf352-python3.14-hist-2.12.0-dist \
  /nix/store/j01sn8ra82k47d53wa4v0nn7n52kn9v7-python3.13-hepdata_lib-0.21.0 \
  /nix/store/jj1igglf6n07vw0pjzvd8scw8qs7fn8b-python3.14-hist-2.12.0 \
  /nix/store/xdqkq5fssbn6vl8pal4aa5cj3k7jd85j-python3.13-mplhep-1.3.3 \
  /nix/store/vjznfx4axfkz0l7mry38zx9h47992xfh-python3.13-mplhep-1.3.3-dist \
  /nix/store/2qs25jgr63sx40m76z143afsq2fhlwwj-python3.13-coffea-2026.9.0 \
  /nix/store/pd7ji1kzwmp5gkvd9q1xp5ib59zi3yf9-python3.13-hist-2.12.0 \
  /nix/store/96hlsp0jwjar6qmkx8cazifgyg0yqbhq-python3.14-hepdata_lib-0.21.0 \
  /nix/store/6p16daig03sq2fq2xc5255zxbwqx7af3-python3.13-histoprint-2.7.1-dist \
  /nix/store/38mflj8r490ib1gk2dzmv10lllbgm9rl-python3.14-mplhep-1.3.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yq6sy0060mg5cpxp0za53rdm647kgvb8-python3.13-coffea-2026.9.0 \
  /nix/store/9d4d5arpgjaxgwylfmwx07bbmd6rgjrm-python3.14-hist-2.12.0-dist \
  /nix/store/1gxbay7r1vf0inq8bqq26ylaar4n96lz-python3.13-uhi-1.2.1 \
  /nix/store/8cp7d3559jqcbnhdgqdz2pi495w4advd-python3.14-coffea-2026.9.0 \
  /nix/store/vpz1kjmcqplhnxg49c028xzg59kdymmv-python3.14-uhi-1.2.1 \
  /nix/store/s8iph4ra66y9mbpm5qqj2r26a8k7357b-python3.13-histoprint-2.7.1-dist \
  /nix/store/plxbrrdcmvy26p9326b0102csp7cr171-python3.13-uhi-1.2.1-dist \
  /nix/store/nqw8ki0qrr5xb2x2ls3a6c26lyv86i0a-python3.14-hist-2.12.0 \
  /nix/store/vy9a7qdf68646m4lyrxk2v3j2sdcjbkk-python3.13-mplhep-1.3.3 \
  /nix/store/byap28yyfpvagvmd9czjj4rqxrqd8jdf-python3.13-histoprint-2.7.1 \
  /nix/store/h482i2296n2v6a5m00amkpv5zg4kqmkr-python3.14-mplhep-1.3.3 \
  /nix/store/wi6qn654jr84jin85kssigww7wryxmi1-python3.13-hist-2.12.0-dist \
  /nix/store/sjiwrwv03fxl1bxxfa3lzig49sjdam63-python3.14-uhi-1.2.1-dist \
  /nix/store/xh1li6fiwndarcmmd1ma5sljlwp7zals-python3.13-coffea-2026.9.0-dist \
  /nix/store/nja8wk6wj325qicrijra1qhdpqf3v5gs-python3.13-mplhep-1.3.3-dist \
  /nix/store/3xwxsh0x27czqs9r8xr9hwpcla5qafq0-python3.14-hepdata_lib-0.21.0-dist \
  /nix/store/4qp75wpryfss2wzskij4sn2620dvifd3-python3.13-hepdata_lib-0.21.0 \
  /nix/store/9m4if77gw5dxywpp2dknai1ykiq0k8x9-python3.14-hepdata_lib-0.21.0 \
  /nix/store/ly54g5xw9dccz8a3alwnx0c6llh1k9qg-python3.14-mplhep-1.3.3-dist \
  /nix/store/pcxxgjq59jyakl1b1p9m4w3sbil447gr-python3.14-coffea-2026.9.0-dist \
  /nix/store/zpvkn68him53d895v3fwxww5wgz22i60-python3.14-histoprint-2.7.1 \
  /nix/store/rawj55g7cdyf9wdr55b2ryhaqyrydzj6-python3.14-histoprint-2.7.1-dist \
  /nix/store/y83hpq63031mqkdf7hshhy4dim84s6gw-python3.13-hepdata_lib-0.21.0-dist \
  /nix/store/ip46bq0dzhmyiasicads6jddd1cbpq14-python3.13-hist-2.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- python313Packages.hist
- python313Packages.histoprint
- python313Packages.hepdata-lib
- python313Packages.uhi
- python313Packages.mplhep
- python314Packages.hepdata-lib
- python314Packages.hist
- python314Packages.histoprint
- python314Packages.mplhep
- python314Packages.uhi
- python314Packages.coffea
- python313Packages.coffea

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- python313Packages.hist
- python313Packages.histoprint
- python313Packages.hepdata-lib
- python313Packages.uhi
- python313Packages.mplhep
- python314Packages.hepdata-lib
- python314Packages.hist
- python314Packages.histoprint
- python314Packages.mplhep
- python314Packages.uhi
- python314Packages.coffea
- python313Packages.coffea

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 12 packages built:

- python313Packages.coffea
- python313Packages.hepdata-lib
- python313Packages.hist
- python313Packages.histoprint
- python313Packages.mplhep
- python313Packages.uhi
- python314Packages.coffea
- python314Packages.hepdata-lib
- python314Packages.hist
- python314Packages.histoprint
- python314Packages.mplhep
- python314Packages.uhi
