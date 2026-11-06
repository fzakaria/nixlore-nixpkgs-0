From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcftools: 1.24 -> 1.25
Date: Fri, 06 Nov 2026 02:31:49 +0000
Message-ID: <583814.c6675269146@nixpkgs.nixlore.dev>
In-Reply-To: <583814@nixpkgs.nixlore.dev>
References: <583814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583814#issuecomment-6675269146
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583814`
Commit: [`fc386c041cf800b8f2fc218cc06d181433e9b164`](https://github.com/NixOS/nixpkgs/commit/fc386c041cf800b8f2fc218cc06d181433e9b164) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/fc386c041cf800b8f2fc218cc06d181433e9b164..pull/583814/head))
Merge: [`237c1ae28afd35be9dd235fda02020539a9639b8`](https://github.com/NixOS/nixpkgs/commit/237c1ae28afd35be9dd235fda02020539a9639b8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42139918817/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/61z2xlzd14b4r10vaxq1zasj0a66gb66-python3.14-htseq-2.0.9 \
  /nix/store/3ccvywd5cldl1p9d86sb4z0bm609s187-python3.14-pysam-0.23.3 \
  /nix/store/8wkymhm0qmxz40c213wk33fd80c2bx44-python3.13-cnvkit-0.9.13-dist \
  /nix/store/6q9akg9pkwzmmqriyng6pngbfggj46i8-hap.py-0.3.15 \
  /nix/store/6xvirzd339a58mb6nq5yg69c8aganr23-python3.13-pysam-0.23.3 \
  /nix/store/nscbb9398qm6z06py728mhj06miq0zbq-deeptools-3.5.6-dist \
  /nix/store/0dxhfm03cfc9sa5wqxr0i7q8pgmkxixw-python3.14-pybedtools-0.12.1-dist \
  /nix/store/liiq7l618wjqbmhi4cq9afawa0c1x4mf-python3.14-pysam-0.23.3-dist \
  /nix/store/f19yk9a0ywrn552a6x91kiy3iq1ljmiv-tiddit-3.9.7-dist \
  /nix/store/1pl89lx6w5hg91xnx1z99r6rh9xpwgaa-python3.13-pybedtools-0.12.1 \
  /nix/store/iccci6665l4axflbqmvwh5f9953j2y2d-bcftools-1.25 \
  /nix/store/1mn9qdc5hr39yzsy5dfwsdkqlrbnldji-deeptools-3.5.6 \
  /nix/store/mybk0xxnnzrir0r0jbkcpl8q2ahs1by9-python3.13-pysam-0.23.3-dist \
  /nix/store/1h9a346x150bsxj8hg3fai57z88i1k56-python3.14-cnvkit-0.9.13-dist \
  /nix/store/06gwic9rb01g75y58r6rvdjrbhj63qp9-python3.13-cnvkit-0.9.13 \
  /nix/store/z99pb4y7v40511xpfizc7wx4qfpv6agw-python3.13-htseq-2.0.9 \
  /nix/store/s6p72xm6wkyxs3qb46f22h78z4min21h-python3.14-pywfa-0.5.1-dist \
  /nix/store/cdjkixcqxvm5phiz8hinfsggfldrplyv-python3.14-pywfa-0.5.1 \
  /nix/store/1pdvw3r1cbv063cmhllngxasx70vgqn4-python3.14-cnvkit-0.9.13 \
  /nix/store/g5apjrlhzgr4ispy09wdsw4xdlwziwwj-python3.13-htseq-2.0.9-dist \
  /nix/store/lcxbrjxc66s9qfayig72brlmdsaj1jp1-python3.14-pybedtools-0.12.1 \
  /nix/store/sspzwi7pm216qydk0qr40hm8s70jjlam-tiddit-3.9.7 \
  /nix/store/a9bagdibkpfpg52pjqzc853zc0bj4g6k-python3.14-htseq-2.0.9-dist \
  /nix/store/d5p6xp25bva2dq8zh9gxmg0m0x2g20sj-python3.13-pywfa-0.5.1 \
  /nix/store/hcb5wn5kms4ymw1q3s2ivi5w9g0amd4i-python3.13-pywfa-0.5.1-dist \
  /nix/store/aj45kani4ir31v4j4a3anm84sgqykzc0-python3.13-pybedtools-0.12.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fnii81dfrpanz5blv96aiwjks0wx840f-deeptools-3.5.6-dist \
  /nix/store/8r779wgiica1r6yr4xlbzi6hs2k9fyg9-python3.14-pybedtools-0.12.1-dist \
  /nix/store/d4h2ksr97pd5vv25nd0wvzx38smxdi1v-python3.13-htseq-2.0.9-dist \
  /nix/store/03wz5jpcr7fg0kp0pk91a7rp817a58h1-python3.14-pysam-0.23.3 \
  /nix/store/90gvx9psqn61vwwqppxskkaqbxmfhrhy-python3.13-pysam-0.23.3-dist \
  /nix/store/c17hblbv13fb0gp7wadzbhsvbhld35ar-python3.14-htseq-2.0.9 \
  /nix/store/gf7ngdb3yibmqgy7d940h8rl4x221nv2-python3.13-cnvkit-0.9.13-dist \
  /nix/store/q2pydfz4gby52rfhzdb04gzh60a1asi7-python3.14-htseq-2.0.9-dist \
  /nix/store/xx36kffqc9y9x2nk3aqypa9hgf5ff9w7-python3.13-htseq-2.0.9 \
  /nix/store/5ylw0ypg42qmqplh2c065kngxjg9vx3x-python3.14-cnvkit-0.9.13-dist \
  /nix/store/mdwd2ylhha3mn62as7wyajb34yyz0ng2-deeptools-3.5.6 \
  /nix/store/kwlvqylhi1w99kp8zkxiq3sc74cs48hx-python3.14-pywfa-0.5.1 \
  /nix/store/xp5yz32sdabrhlr4w1jwfs7jdyh1wgmb-python3.14-cnvkit-0.9.13 \
  /nix/store/p6s1jxab30fqf23bvi83gr1yib0z1rdr-bcftools-1.25 \
  /nix/store/54wyv6y820731rgdfqnaas9z4aw73xmd-python3.14-pywfa-0.5.1-dist \
  /nix/store/bncxhznl615qiiw6aw3bpvn3x0zwwcvr-python3.13-pysam-0.23.3 \
  /nix/store/pqhfmh1dqnb0vh333fkj899l1kgdrdgy-python3.13-pywfa-0.5.1-dist \
  /nix/store/xd2p2a25mlai4r47l26gzgdzmasvakgf-python3.13-pywfa-0.5.1 \
  /nix/store/qyybyk8pxfqz5qqhqsjlbx8yrk8nvlcb-python3.14-pysam-0.23.3-dist \
  /nix/store/7qmmkfagrcfk6m0xwfswbmlybknp7aij-python3.14-pybedtools-0.12.1 \
  /nix/store/zg0zdi9bkxs86siw7d7akg307incvrd3-python3.13-cnvkit-0.9.13 \
  /nix/store/im5wqx465g5pih8n40dgywh2535hw5d9-python3.13-pybedtools-0.12.1-dist \
  /nix/store/fkz4fj1wr8fqmz75q3n4isnx89v8agny-python3.13-pybedtools-0.12.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pbc0zv29p5mc49l64qzww72hlg0vjm28-python3.14-htseq-2.0.9 \
  /nix/store/hdcsm9jg0b8d6g9r27l5b07w4vfxsmv8-python3.13-pysam-0.23.3-dist \
  /nix/store/w3j0d62vjjhslbnfq0p0pk7f1mysdk4f-python3.14-pybedtools-0.12.1-dist \
  /nix/store/gv2b9gfmrmmnrdsrlimwni6j6ys3b1ca-python3.14-pywfa-0.5.1 \
  /nix/store/1sw4hicfbrwpga5r3ydn4ci36l3v0wdc-deeptools-3.5.6 \
  /nix/store/ns3mdpywlwv3p0rzhj6ya1k2jyakxq3v-python3.14-pywfa-0.5.1-dist \
  /nix/store/qisvn43ck2ailsrw5arvvyl6d113j2n7-python3.14-pybedtools-0.12.1 \
  /nix/store/d0rmkgawalq70zb2vdwaawyn6pxl4xmh-python3.14-htseq-2.0.9-dist \
  /nix/store/53ayfwnb1vxp6mac5svk85n81v40l6rp-python3.14-pysam-0.23.3 \
  /nix/store/wzq5jbsxs1mcpkp7jxh3wn1bqbismmxz-python3.13-htseq-2.0.9 \
  /nix/store/ipvxn1c4hdqhajlh60pc5hj0q4php2kq-python3.13-pywfa-0.5.1-dist \
  /nix/store/4jxmipr668fmj3hcrv5g487yknmfamvj-python3.13-cnvkit-0.9.13 \
  /nix/store/rgdvpv78lg609vxwl1c07mshr2gx0kpp-deeptools-3.5.6-dist \
  /nix/store/jraab81rhfzyq0if9h90515zxxk4minn-python3.13-cnvkit-0.9.13-dist \
  /nix/store/i2mc1hvdz2nmn7kpgrdr26lm3qsic3qm-python3.14-cnvkit-0.9.13 \
  /nix/store/62bb8zfr8fwmnps0159z6n87ai2zp062-python3.13-pywfa-0.5.1 \
  /nix/store/paaxrrbb8ip8132khyr2xrwh186q5ql2-bcftools-1.25 \
  /nix/store/qlwx8gg4rbiqdc9zz7zvgl29w7vaxljj-python3.14-pysam-0.23.3-dist \
  /nix/store/cdj33x225xicqkihz52a2vkfwn24zkng-python3.13-htseq-2.0.9-dist \
  /nix/store/q0h8w79spf963avz3j19jnmkicaq7x5k-python3.13-pybedtools-0.12.1-dist \
  /nix/store/52ww02pxr5s4zlhm8v4jfflb9b9w3iwn-python3.14-cnvkit-0.9.13-dist \
  /nix/store/jx932p5c1fyvlyc09vp77r2qh0wchpk7-python3.13-pybedtools-0.12.1 \
  /nix/store/5zg7rjaprmirj5w1pq2pkr3s7xzk6d9c-python3.13-pysam-0.23.3
```
---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- bcftools
- hap-py
- python313Packages.htseq
- python313Packages.pybedtools
- python313Packages.pysam
- python313Packages.pywfa
- python314Packages.cnvkit
- python314Packages.htseq
- python314Packages.pybedtools
- python314Packages.pysam
- python314Packages.pywfa
- tiddit
- python313Packages.cnvkit
- deeptools

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- bcftools
- python313Packages.htseq
- python313Packages.pybedtools
- python313Packages.pysam
- python313Packages.pywfa
- deeptools
- python314Packages.htseq
- python314Packages.pybedtools
- python314Packages.pysam
- python314Packages.pywfa
- python314Packages.cnvkit
- python313Packages.cnvkit

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 12 packages built:

- bcftools
- deeptools
- python313Packages.cnvkit
- python313Packages.htseq
- python313Packages.pybedtools
- python313Packages.pysam
- python313Packages.pywfa
- python314Packages.cnvkit
- python314Packages.htseq
- python314Packages.pybedtools
- python314Packages.pysam
- python314Packages.pywfa
