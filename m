From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.genshi: 0.7.11 -> 0.7.12
Date: Tue, 03 Nov 2026 13:52:41 +0000
Message-ID: <581163.c6605618925@nixpkgs.nixlore.dev>
In-Reply-To: <581163@nixpkgs.nixlore.dev>
References: <581163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581163#issuecomment-6605618925
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581163`
Commit: [`24091540d4901138b532f7a5aa8e1c1f880f7203`](https://github.com/NixOS/nixpkgs/commit/24091540d4901138b532f7a5aa8e1c1f880f7203) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/24091540d4901138b532f7a5aa8e1c1f880f7203..pull/581163/head))
Merge: [`3b17df980b555e5982afe0f8ff638ff1b4538cda`](https://github.com/NixOS/nixpkgs/commit/3b17df980b555e5982afe0f8ff638ff1b4538cda)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41622835286/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/iximibfz1wkclqbr1aa4rvz29zwmdlcl-python3.13-dj-static-0.0.6 \
  /nix/store/50v6m4avbymaaphz9lj91qmfh7hl2jl6-python3.13-static3-0.7.0-dist \
  /nix/store/rfv6hca30kvghg11pj5mprwbqc0gw47v-python3.14-static3-0.7.0-dist \
  /nix/store/flnvvwxpc3c4sj7rfbyza5493hlqwn52-python3.13-genshi-0.7.12 \
  /nix/store/3jk29fp6l2zp01zymx2l16xaf5q7knxz-python3.14-wsme-0.13.0 \
  /nix/store/p7z2ppa773d8s3aj1hcwpblxal5s0qri-python3.13-relatorio-0.12.1-dist \
  /nix/store/vfmy14bsqzfkwxbf6lm20a31ca8ppl8y-qemu-11.1.2 \
  /nix/store/7xbzaxrzy2hlnhixshmn9a2nwvad8vaf-ceph-20.2.4 \
  /nix/store/4srswh36a2pqk4y268vw92d3lvbkj8k5-python3.14-pecan-1.8.0 \
  /nix/store/flsyck66hi7iibki581bsh1pixplrjx3-python3.14-trytond-7.8.15-dist \
  /nix/store/wymvgg1qbyww981wj9q6xdczrvs99paz-python3.14-trytond-7.8.15 \
  /nix/store/6s21svv7b0mrhsl4vrhsr66i5ppnxis8-python3.14-dj-static-0.0.6-dist \
  /nix/store/spnwic4hbs0lqfk3jqwpk18mfy10wv51-python3.13-pecan-1.8.0 \
  /nix/store/9nwz52a03g3hi4x91fgcxjdipz0xabs3-python3.13-dj-static-0.0.6-dist \
  /nix/store/qvgcskz3npxg0ldglip60iw97jnfgjnv-python3.14-static3-0.7.0 \
  /nix/store/rvjfmyzf0m9c2j05hjznbkriid43qfmp-python3.13-relatorio-0.12.1 \
  /nix/store/ck0b9agqpw65972jlbpwfkiks9k3ynxz-python3.14-relatorio-0.12.1 \
  /nix/store/sfh0jhpp60l57wiq97jfx4y2jkbm1xwr-python3.13-wsme-0.13.0-dist \
  /nix/store/9a5sshvk2rkz6a4gzgr1r4ylk0kjyayg-python3.13-static3-0.7.0 \
  /nix/store/mpylsbvryql6kccv03gm28lxk7ayqi54-python3.14-rst2html5-2.0.1 \
  /nix/store/vq2qr4dd8pzghvg22ri9844jn8pj7cqi-python3.13-trytond-7.8.15 \
  /nix/store/nhi0f6invxx9jsjcpbfk76r0z67ikwgm-python3.13-genshi-0.7.12-dist \
  /nix/store/v8wzr347ml0q0a9jixd58ifi1cqij9ls-ceph-20.2.4-client \
  /nix/store/i3z3c2gkqgg1a5gg905x1hdhs1nvr7in-python3.14-pecan-1.8.0-dist \
  /nix/store/5pc0nyvzgx7fiwxhqxafih8yf7rg4czy-python3.14-dj-static-0.0.6 \
  /nix/store/5xvcxfsh89y0h2pbwg1hw1900xjs68gw-qemu-11.1.2-doc \
  /nix/store/96gfplklxflw9w4m9h3aiy7dlfbzrqjg-python3.13-trytond-7.8.15-dist \
  /nix/store/p2m1pvj5l4mw9mm89gp2vfcnybgcjplv-samba-4.23.10-dev \
  /nix/store/x91g47agzsniyx029lhgbj9vw80670h9-samba-4.23.10-man \
  /nix/store/c06skdvv5f59kb51iva05knc1m95frf7-samba-4.23.10 \
  /nix/store/50yv77x011wh6vny5mw76qcilz3n175c-qemu-11.1.2-debug \
  /nix/store/llpg4igk7a2sr0pdl6dkhxnf36khx3rp-ceph-20.2.4-dev \
  /nix/store/f280vm01s3ix6hxwirwm439c2af5msh0-python3.14-trytond-7.8.15-dist \
  /nix/store/1pi79vgaw1dwqkcwkxv3za9d5376nxsd-python3.13-pecan-1.8.0-dist \
  /nix/store/0s4ahjz261ffz8dkknkxvr3xirnz6xmv-ceph-csi-3.18.1 \
  /nix/store/gz1m4ynlaa2zmwni0qm97pxnmmg4xs1z-python3.14-trytond-7.8.15 \
  /nix/store/nrshvz6v7mh4lw1qs58qld2yshz2rlsp-python3.14-wsme-0.13.0-dist \
  /nix/store/k8wpjnr93yp7yavnh9vpx5v8mx2y9fsl-python3.14-rst2html5-2.0.1-dist \
  /nix/store/xma26zhw3x93br9d86vngh6mp28vsh0b-ceph-20.2.4-lib \
  /nix/store/ahanzpkv6c915i89vbcyzfvms7zxcs0w-ceph-20.2.4-man \
  /nix/store/27l40ndsjfpbirvvls758gdvn83yy38y-python3.13-wsme-0.13.0 \
  /nix/store/f2lx3rijszism5mid25cgxcazc1dd78k-python3.14-relatorio-0.12.1-dist \
  /nix/store/0p2zggwvmqk49ah4vq2viwvh2vm5avpz-qemu-11.1.2-ga \
  /nix/store/j7armx0yf46ws54h2dn21nz6a0m3pjnl-python3.14-genshi-0.7.12-dist \
  /nix/store/f898m0h79hj9a20dvnfj111k1nsvx7rh-python3.14-genshi-0.7.12 \
  /nix/store/dvjlqzfvradrjqrpfpmmc7jgkn6qvjfz-ceph-20.2.4-doc
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vnwk5av39df7kz9swpvdfbcw0hid5fl1-qemu-11.1.2-ga \
  /nix/store/1xaxq62dfkywyidf0yjhd9hnlc3zbik0-ceph-csi-3.18.1 \
  /nix/store/jrdkidy878fcrambigz007qrq6zw6c5b-python3.13-pecan-1.8.0 \
  /nix/store/qzwf08k4ranbnbrzw6avy6g6ck7isx0p-python3.14-genshi-0.7.12 \
  /nix/store/18bzhhljzai0jm2wmsj4br4basmffchb-python3.13-pecan-1.8.0-dist \
  /nix/store/1g1yqaavc3y0821g5qwia6n89asmx6x4-ceph-20.2.4-dev \
  /nix/store/mkgssfnzk0c2h2l1qcpqwg4klbrpxnlj-ceph-20.2.4-man \
  /nix/store/8d86fbj16aaja488bvx6hc6dv1sw1vny-ceph-20.2.4 \
  /nix/store/mb09gsggj0b7wn2raiy00srbv30y6dpf-python3.13-genshi-0.7.12 \
  /nix/store/q2q0q1bd9v0lvlk7rw23an4q1jng3608-ceph-20.2.4-client \
  /nix/store/i5xjjgx9vb12if08lhpnglsfv2nvcrcx-ceph-20.2.4-lib \
  /nix/store/2gr2f8v5rrkxj4ljrrp410ap4zz6y18v-python3.13-trytond-7.8.15-dist \
  /nix/store/vzkqi5dg18hbzkwm7g95z5ghixmxbsch-python3.14-relatorio-0.12.1 \
  /nix/store/2zixymra5sy5p5cpz7gwrwgcpm8gqm6s-python3.14-wsme-0.13.0 \
  /nix/store/322qfki239mnrylra6pwnc84lzj1h4w8-qemu-11.1.2-doc \
  /nix/store/hhm9hz8h5vw2n043znrvjs0g9442nxx4-python3.14-relatorio-0.12.1-dist \
  /nix/store/75swhz2jh1gki7ar6r2q23lilcrmfzqp-python3.13-relatorio-0.12.1 \
  /nix/store/fiw97pwlsq09m72jyhgxfj0dcvabgqcl-python3.14-trytond-7.8.15 \
  /nix/store/n8p540y2a8xaaip9ba8ppwf0assikz0k-python3.14-trytond-7.8.15-dist \
  /nix/store/b5iqirrgg7xw152xb6g8ndcwib1vjxp7-python3.14-genshi-0.7.12-dist \
  /nix/store/qpxpamsqqb87aq6vcrqb8nyayj7g92fr-python3.14-rst2html5-2.0.1 \
  /nix/store/4j2m3qvy1rynwlm23s38jakc4ijr91k8-python3.13-static3-0.7.0 \
  /nix/store/b1wpg21204yk8959n77r1gndkdi3lg60-python3.14-trytond-7.8.15-dist \
  /nix/store/vmgnsj6y4chhhwbwb9sbjknlyzf3jjlv-python3.13-wsme-0.13.0 \
  /nix/store/fwifkiwy5lbc3sr6b1qcshs7xz3czpgj-python3.14-pecan-1.8.0-dist \
  /nix/store/60fnfn0jz6cyardhakksldgbiqzchr05-python3.13-relatorio-0.12.1-dist \
  /nix/store/zp26xcby00x08zxrkxs57xhmxkrqg6p7-qemu-11.1.2 \
  /nix/store/h7z2yiqgrplk079jiik9blx0v5irfzb5-python3.14-dj-static-0.0.6-dist \
  /nix/store/51s82w9j2kvhshjach1fywibjfnvm7nh-python3.14-trytond-7.8.15 \
  /nix/store/i8k4ib26nrwq0wji55s19w4iwv5pgl1c-ceph-20.2.4-doc \
  /nix/store/04zr6i7r99kx1wmhfdcrk4iz0mx395kb-python3.14-static3-0.7.0-dist \
  /nix/store/wh8fz3plvxv8df18sisr443qhxs8ya46-python3.13-genshi-0.7.12-dist \
  /nix/store/y1fm7glya51z0xjckx7xvbb5ydgdsdgs-python3.14-static3-0.7.0 \
  /nix/store/ba09yvjx3xa8npkk27j1p699kxq0pqx7-python3.14-rst2html5-2.0.1-dist \
  /nix/store/fm6pjsjv4wngrypjcv34zk8dmpynmv8d-python3.13-static3-0.7.0-dist \
  /nix/store/khnk4d0fda5r7qg7iamplqznpb6d4igg-python3.13-dj-static-0.0.6-dist \
  /nix/store/f5m2j69rixairrlf5gqi88kda6czzy0i-python3.13-dj-static-0.0.6 \
  /nix/store/z75kqpa2g1ql94gi68zvbkkjshgvyc76-python3.14-pecan-1.8.0 \
  /nix/store/pwhkgprkfb736amkw50yrl6dc58rnq0c-qemu-11.1.2-debug \
  /nix/store/205wqqffy1ygvi03h9q045yprq9qwza4-python3.14-wsme-0.13.0-dist \
  /nix/store/rdr9yghhl6g45r7190dpy2m7y50s94k6-python3.13-wsme-0.13.0-dist \
  /nix/store/80q0qzx18szdz1m4c46grd12c8vaxl8p-python3.14-dj-static-0.0.6 \
  /nix/store/fn4l4vkaj49kqvj1cf78hvqhlvfh9706-python3.13-trytond-7.8.15
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6pml1qgcwi4xsa7s7x1kjn8jnvgmjwkn-python3.13-dj-static-0.0.6-dist \
  /nix/store/18xlvi4kdnkwpbwwa38sqfxx5zacg1p5-python3.14-dj-static-0.0.6-dist \
  /nix/store/9k1k28264bwfhdnz2a3sqv8i4y2csxkj-python3.14-wsme-0.13.0 \
  /nix/store/mgp1hhs5gqkhzkkz30h7208nhnhghgwc-python3.14-rst2html5-2.0.1 \
  /nix/store/9g105a9zn17bmw2kmwr3z1pbvgmdxy16-python3.13-wsme-0.13.0-dist \
  /nix/store/ga5x0n5n71cyz1av9rca57lfsl4jmacj-python3.14-pecan-1.8.0 \
  /nix/store/iaixibpwj2rkrklk1pslclmh0lmh33ba-python3.14-wsme-0.13.0-dist \
  /nix/store/s25lcf3z29rswrc1d7rynnarjaz0y9vg-python3.13-static3-0.7.0-dist \
  /nix/store/2xq0m24jp8bggl6dv8wlhdjid4rj2r2n-python3.13-pecan-1.8.0-dist \
  /nix/store/zv8a5mijyz3mx6iz9jhcdcba816kdmrg-python3.13-relatorio-0.12.1 \
  /nix/store/73az1p130cqsvj5i7sqkgzmkap7pm9wl-python3.14-genshi-0.7.12-dist \
  /nix/store/p33nrnqx00kcqri6yfsazn5x0ixm8hif-python3.13-static3-0.7.0 \
  /nix/store/4ydmd76n1p3xmz55d7x0ypm0q3nj8xgz-python3.14-dj-static-0.0.6 \
  /nix/store/q7fkxgik0nirwknmhr1azr815602hsbk-python3.13-wsme-0.13.0 \
  /nix/store/xpd2ymssy78dgl4b7pd1pallslhbf57q-python3.14-static3-0.7.0-dist \
  /nix/store/pk1bybqnv016bg8w8i590mcy74b1vdpw-python3.13-pecan-1.8.0 \
  /nix/store/ixylmmmx7cwv6z7qkk4pqh73zfzhazmq-python3.14-pecan-1.8.0-dist \
  /nix/store/wx77i7nlycrvq9avx5xi3bfw09gm0x9w-python3.14-static3-0.7.0 \
  /nix/store/xc7w743s0xaq81i9bgf8xr39dxnd0051-python3.14-rst2html5-2.0.1-dist \
  /nix/store/gcwd9n0f1akb2a3q8fvbgrh9wrsn61l4-python3.14-genshi-0.7.12 \
  /nix/store/wq1mfwbfk1dgrman4mn6cg36n04kpq3r-python3.13-dj-static-0.0.6 \
  /nix/store/dyjffv8a18q305ljyd7q6bcjfnrgw4gd-python3.13-relatorio-0.12.1-dist \
  /nix/store/dg4mnkqb2z3r4mvhaqgngpm37p818l5p-python3.13-genshi-0.7.12 \
  /nix/store/61q3idwvyljsv2fhnlmmsq7md0jlqgb9-python3.14-relatorio-0.12.1-dist \
  /nix/store/n4f08cl2izdi2g4a5y89d6f5gnz6rgrw-python3.13-genshi-0.7.12-dist \
  /nix/store/0vdj2w075vn4zpz69n7z1ljfzadjd26f-python3.14-relatorio-0.12.1
```
---
### `x86_64-linux`

  :white_check_mark: 20 packages built:

- ceph (ceph-dev, libceph)
- ceph-csi
- python313Packages.genshi
- python313Packages.relatorio
- python313Packages.pecan
- python313Packages.static3
- python313Packages.wsme
- python314Packages.dj-static
- python314Packages.genshi
- python314Packages.pecan
- python314Packages.relatorio
- python314Packages.static3
- python314Packages.trytond
- python313Packages.dj-static
- python313Packages.trytond
- rst2html5
- python314Packages.wsme
- sambaFull (samba4Full)
- trytond
- qemu_full

---
### `aarch64-linux`

  :white_check_mark: 19 packages built:

- ceph (ceph-client, ceph-dev, libceph)
- ceph-csi
- python313Packages.genshi
- python313Packages.relatorio
- python313Packages.static3
- python313Packages.trytond
- python313Packages.pecan
- python314Packages.dj-static
- python314Packages.genshi
- python314Packages.pecan
- python314Packages.relatorio
- python314Packages.static3
- python314Packages.trytond
- python314Packages.wsme
- python313Packages.wsme
- rst2html5
- trytond
- python313Packages.dj-static
- qemu_full

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 13 packages built:

- python313Packages.dj-static
- python313Packages.genshi
- python313Packages.pecan
- python313Packages.relatorio
- python313Packages.static3
- python313Packages.wsme
- python314Packages.dj-static
- python314Packages.genshi
- python314Packages.pecan
- python314Packages.relatorio
- python314Packages.static3
- python314Packages.wsme
- rst2html5
