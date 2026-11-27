From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rstr: 3.2.2 -> 4.0.0
Date: Fri, 27 Nov 2026 05:47:02 +0000
Message-ID: <593432.c7210942468@nixpkgs.nixlore.dev>
In-Reply-To: <593432@nixpkgs.nixlore.dev>
References: <593432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593432#issuecomment-7210942468
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593432`
Commit: [`b4640162b3e1cbd5c8a1ee1be629bb9cb78e15cc`](https://github.com/NixOS/nixpkgs/commit/b4640162b3e1cbd5c8a1ee1be629bb9cb78e15cc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b4640162b3e1cbd5c8a1ee1be629bb9cb78e15cc..pull/593432/head))
Merge: [`cd91b41cfd3fb2dc6a79aa18f019f5151bdd1e68`](https://github.com/NixOS/nixpkgs/commit/cd91b41cfd3fb2dc6a79aa18f019f5151bdd1e68)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45946909822/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1h1zihg0rqx8ajnj1fmjwhzxz98pfzl9-python3.13-fontbakery-1.1.0-dist \
  /nix/store/diszqizap2ijxn7i2c9ids3nzci3lfia-python3.13-rstr-4.0.0 \
  /nix/store/dxkwk29xn516z56hcjyskry6ndxl7yn9-python3.14-fontbakery-1.1.0 \
  /nix/store/iy5rdz9j95x2r24dqcmng28ssikr0y97-python3.14-rstr-4.0.0 \
  /nix/store/hgdpa80p9gqzgrjqjxv84drj68hr0apd-python3.13-stringbrewer-0.0.1 \
  /nix/store/96aiqv1vrndwsh6b61dxi79b9lxfhgf4-proselint-0.16.0-dist \
  /nix/store/m1mskqw7phggg8iprbn42vskqsy6rn5d-python3.13-fontbakery-1.1.0 \
  /nix/store/pjkqwbdsd4whgfg0pr5jr6494fhvyx8i-python3.13-schwifty-2026.07.1 \
  /nix/store/amb0h2giq935gv7psx2asspmryfcdmgr-python3.13-stringbrewer-0.0.1-dist \
  /nix/store/1rx699b8b5mr1pfgbmw28kwnddsw9qcj-sherlock-0.16.2-dist \
  /nix/store/i1wv9d93dja32aanyqfh9jh8g5rcazv8-python3.13-notobuilder-0-unstable-2026-10-12-dist \
  /nix/store/5f3cyq4krs5blbg443kyl08l8rnp738c-python3.14-stringbrewer-0.0.1-dist \
  /nix/store/hr0rnqk1hdcxji598icqn1frrrhpxw0r-python3.14-fontbakery-1.1.0-dist \
  /nix/store/jsy5by24l5bg5m84hak4v21q7jfmldyc-python3.13-rstr-4.0.0-dist \
  /nix/store/94mjadq0r5s0jyd87s6w1drlvzzmyddb-python3.14-schwifty-2026.07.1 \
  /nix/store/8lavchh5z9xirmm37c0631snh24bbf46-sherlock-0.16.2 \
  /nix/store/gqldnflw0wl20n6rp5dlxacfgca49dvq-python3.14-notobuilder-0-unstable-2026-10-12-dist \
  /nix/store/lncch5xqslfgj4nilz7ld8x8ibfa59nm-python3.14-fontbakery-1.1.0-dist \
  /nix/store/9xaprlps1cfj2hxhpgmnmb0c6ladg7sf-python3.13-schwifty-2026.07.1-dist \
  /nix/store/mcrp404bl0n24whf289bpbgycr63sbx3-saldo-0.8.4 \
  /nix/store/1gscz1bj9ylwqqs3bl332j1qdfx4ggj1-python3.14-stringbrewer-0.0.1 \
  /nix/store/4vwqbd54cpfkf6hchrfhq6p059xh67qm-python3.14-fontbakery-1.1.0 \
  /nix/store/xcvz7hpjhyyddbrzw664k25lgrc4rlmy-python3.13-notobuilder-0-unstable-2026-10-12 \
  /nix/store/xcwpzg06yd8rk3b2fj1l1r9ps7zyvzvc-python3.14-rstr-4.0.0-dist \
  /nix/store/70d347l88js3z81lm1v585kabiag0s9a-python3.14-schwifty-2026.07.1-dist \
  /nix/store/qw31x0r10c8hwd3xflh599q4fabivwap-proselint-0.16.0 \
  /nix/store/xig7ml7ipizwh7awvzw82zc580wz49ki-python3.14-notobuilder-0-unstable-2026-10-12
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jcpcrwhyqrbpqmp760fpm2p4wd2v52va-proselint-0.16.0 \
  /nix/store/n9c9q8gjrg82ifkkq7byk4brlmsh9dgr-sherlock-0.16.2 \
  /nix/store/xphfjaidqm7zbl0swma06389qcn524dk-python3.14-fontbakery-1.1.0 \
  /nix/store/sbk0jvmyyjvxvn33my2hnhc0hyaw009l-python3.13-schwifty-2026.07.1-dist \
  /nix/store/qh6xw3mrmxl8bvx0x9br27d4fkwdqww0-python3.14-fontbakery-1.1.0 \
  /nix/store/9n4x26h8vb15bhckb9sralpyq3kyi1jz-python3.14-stringbrewer-0.0.1 \
  /nix/store/r9lipn2chsj8p5pws2a9i8y958568b9p-python3.13-stringbrewer-0.0.1 \
  /nix/store/8rmagbmm8c5bpggvzar77rpagm4p01z8-python3.13-notobuilder-0-unstable-2026-10-12 \
  /nix/store/4pkrb4s7jm9jyd57f112iailka1nx6hq-python3.13-fontbakery-1.1.0 \
  /nix/store/gvmnjis6aaz5fgy5pq2pnz533infhv85-python3.14-rstr-4.0.0-dist \
  /nix/store/kg9dy6pdr29wjnlm0x37hnhcmrsmdh17-python3.14-rstr-4.0.0 \
  /nix/store/gnqnb98ffabbaj74vkain59naga987f6-python3.14-schwifty-2026.07.1 \
  /nix/store/5hh67lxjc4k064f0znzwx98if1mdb83d-sherlock-0.16.2-dist \
  /nix/store/wy8sbbihbfwxbjs3fphi5abzbydwhmkx-python3.13-schwifty-2026.07.1 \
  /nix/store/vx3dr3xdpjfncdjdqbwlgzha0m0dd9bz-python3.13-stringbrewer-0.0.1-dist \
  /nix/store/xlj23b2c8d9qbcd3045khd819d8w9wnc-proselint-0.16.0-dist \
  /nix/store/sypyqb9ng83nh48h03a0aiq2zqlrfr5q-python3.13-notobuilder-0-unstable-2026-10-12-dist \
  /nix/store/rqp4gw790h9np1hmxc67p1744xlvj41z-python3.14-notobuilder-0-unstable-2026-10-12 \
  /nix/store/hrm3akz689mgg1pzvxsx9032nx347cmf-python3.13-rstr-4.0.0 \
  /nix/store/dbxj64vnkhb0qj9aklgjhj65i9m4g43x-python3.14-fontbakery-1.1.0-dist \
  /nix/store/y9gcfh59zhzk74y9s82rabfz0f7cxqw6-saldo-0.8.4 \
  /nix/store/whg2agp26bcskwvjfsip8gdjadi76v0f-python3.14-fontbakery-1.1.0-dist \
  /nix/store/cwivrdhsnm41h17qiiw3vkcry77qz88y-python3.14-notobuilder-0-unstable-2026-10-12-dist \
  /nix/store/2wqa8shlmb6i4515c85nl24r8qbv3rkq-python3.14-stringbrewer-0.0.1-dist \
  /nix/store/ihzd1qjdhpcp1mbscslwac0mnqaz3c5w-python3.14-schwifty-2026.07.1-dist \
  /nix/store/c33icw94a5dlvxsdrbdr0402n06jigyg-python3.13-fontbakery-1.1.0-dist \
  /nix/store/4bkhn0kh0q1ly3bj59lpv657jv9hwssr-python3.13-rstr-4.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7n1gd4nhqy8pz2nbdly8f9hld64l2nkk-python3.14-rstr-4.0.0 \
  /nix/store/m71bximhq3b3ffz43cahlyj7b01mqq07-python3.14-stringbrewer-0.0.1 \
  /nix/store/qwrrba4772zcv0winh9w31qdrm2jzyg1-python3.14-schwifty-2026.07.1 \
  /nix/store/2p11g81bc153mi6kwyhj8snpzfi26yl1-python3.14-notobuilder-0-unstable-2026-10-12 \
  /nix/store/8cf0573372c1wsdyqdrxy0wsfp103l72-python3.14-fontbakery-1.1.0-dist \
  /nix/store/h5wrhnbr1356pq6xwwv1g771xqp3k1r9-python3.13-fontbakery-1.1.0 \
  /nix/store/k6asn0rm6b2rw0bnp26wb0j1aqnswfwb-python3.13-notobuilder-0-unstable-2026-10-12 \
  /nix/store/icx9pxczvqzf02qxvgmwbdb7lpsz7mzw-sherlock-0.16.2 \
  /nix/store/4s877r152yw53vgpj58wbdfyl0zmp0hk-proselint-0.16.0-dist \
  /nix/store/c9c7zrks14y9fg4zppwkd81qc8wqagvd-python3.13-schwifty-2026.07.1 \
  /nix/store/6anihgyfhm2gfbmjjc7wj0pcw5wndy2p-proselint-0.16.0 \
  /nix/store/9a93siflm1rjjb5yn5l1b7j7n1nssmp5-python3.13-notobuilder-0-unstable-2026-10-12-dist \
  /nix/store/cl8biv6wfa92my7621pjmdlk4rwmdjgq-sherlock-0.16.2-dist \
  /nix/store/nq3n7l2vc4n0w98k2vlzk48mgyhg9fcq-python3.14-rstr-4.0.0-dist \
  /nix/store/mbfcpmshryyrm3ncjybydai0papf7mwm-saldo-0.8.4 \
  /nix/store/3wbhzhj5lv57vqakx6hh430lb5dbzac8-python3.13-rstr-4.0.0 \
  /nix/store/yrxyzb2qwwf85ran9i5ksck81hhd2ah0-python3.14-fontbakery-1.1.0-dist \
  /nix/store/k4fn98js8b49qda07396522vmi284gkw-python3.14-stringbrewer-0.0.1-dist \
  /nix/store/3i1n9syfxy035xxz6dfsrn8ymlrcdxwh-python3.14-fontbakery-1.1.0 \
  /nix/store/hnswymryf0m7ikqz2rsn26bfk3lyz8kk-python3.13-stringbrewer-0.0.1-dist \
  /nix/store/2j96zls1wg7gk672iylzddghm0qippsa-python3.13-schwifty-2026.07.1-dist \
  /nix/store/c6bmgm0zyp5k4swqix0ggar2r3bwivwv-python3.14-notobuilder-0-unstable-2026-10-12-dist \
  /nix/store/96c23zlf4mxj3w0r20a9mrg9xq3zxv4m-python3.14-schwifty-2026.07.1-dist \
  /nix/store/dfkcr8wrw14x514b8aghlfascqnd8hma-python3.13-stringbrewer-0.0.1 \
  /nix/store/qk5j4v952caidssbvzq8sxgc06d5v9kd-python3.13-rstr-4.0.0-dist \
  /nix/store/b05rid70yqgwl6465jdx5xnrmhh6rx1z-python3.14-fontbakery-1.1.0 \
  /nix/store/vdc7g84awpys8yd38nab5ax4abfwhsc0-python3.13-fontbakery-1.1.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- proselint
- python313Packages.fontbakery
- python313Packages.rstr
- python313Packages.schwifty
- python313Packages.stringbrewer
- fontbakery
- python314Packages.fontbakery
- python314Packages.rstr
- python314Packages.schwifty
- python314Packages.stringbrewer
- python314Packages.notobuilder
- sherlock
- saldo
- python313Packages.notobuilder

---
### `aarch64-linux`

  :white_check_mark: 14 packages built:

- proselint
- fontbakery
- python313Packages.rstr
- python313Packages.fontbakery
- python313Packages.stringbrewer
- python313Packages.schwifty
- python314Packages.fontbakery
- python314Packages.rstr
- python314Packages.schwifty
- python314Packages.stringbrewer
- python314Packages.notobuilder
- sherlock
- saldo
- python313Packages.notobuilder

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 14 packages built:

- fontbakery
- proselint
- python313Packages.fontbakery
- python313Packages.notobuilder
- python313Packages.rstr
- python313Packages.schwifty
- python313Packages.stringbrewer
- python314Packages.fontbakery
- python314Packages.notobuilder
- python314Packages.rstr
- python314Packages.schwifty
- python314Packages.stringbrewer
- saldo
- sherlock
