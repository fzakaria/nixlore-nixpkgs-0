From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.tcpip: 9.0.1 -> 9.0.2
Date: Fri, 27 Nov 2026 22:44:20 +0000
Message-ID: <594276.c7229576408@nixpkgs.nixlore.dev>
In-Reply-To: <594276@nixpkgs.nixlore.dev>
References: <594276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594276#issuecomment-7229576408
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594276`
Commit: [`de7e4463c63a38196b408b1196faadec5ea88dc8`](https://github.com/NixOS/nixpkgs/commit/de7e4463c63a38196b408b1196faadec5ea88dc8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/de7e4463c63a38196b408b1196faadec5ea88dc8..pull/594276/head))
Merge: [`aed65af232ec66178db83394e5ed53e7b540f6ff`](https://github.com/NixOS/nixpkgs/commit/aed65af232ec66178db83394e5ed53e7b540f6ff)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46076940112/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zb6n647xjxa3vsv2nmvqxz9rny0aiq3f-ocaml5.5.2-utcp-0.0.9-dev \
  /nix/store/2vn6grhbdb4kgf2ra8ig6njk5mvnchww-ocaml5.5.2-dns-client-mirage-10.2.7-dev \
  /nix/store/3qa7lp9x8pzk1a8nvg6mb74aa0k380qr-ocaml5.5.2-dns-stub-10.2.7 \
  /nix/store/13nf498asv8a3sbvy7ri35a36n6crpfk-ocaml5.5.2-paf-cohttp-0.8.0-doc \
  /nix/store/xmr63z1bzlq4l3qpd7kf6m5vxycpcxs3-ocaml5.5.2-irmin-mirage-graphql-3.11.0 \
  /nix/store/v6ar1pkc1qaskiyf8a2ykmjl7nadfk6l-ocaml5.5.2-irmin-mirage-graphql-3.11.0-man \
  /nix/store/cn1g7l613dd6rkxdkccn76mm57xs6i38-ocaml5.5.2-dns-cli-10.2.7-man \
  /nix/store/gscz5pkz6pxwfnc2vi0l0m5s2qz3c0z3-ocaml5.5.2-paf-0.8.0-dev \
  /nix/store/0aq2pfivm25v1688jxw3js1p8pd3qmvr-ocaml5.5.2-mirage-protocols-8.0.0-doc \
  /nix/store/k2qj00n28pgr5v4dnma8051lgb6nq9l3-ocaml5.5.2-mirage-protocols-8.0.0-dev \
  /nix/store/ab3xam1s7myrgz5c9igm47hbbawvdarr-ocaml5.5.2-gluten-mirage-0.5.2-man \
  /nix/store/aldhj9sx6r7iah5frwy0df1s50lx6gm3-ocaml5.5.2-dns-mirage-10.2.7 \
  /nix/store/dc637nbrva56czl770cg8c4jp8m65kb9-ocaml5.5.2-mimic-happy-eyeballs-0.0.10-man \
  /nix/store/yj09qpdvvdfiv7h82g708mpcpb2mp9qq-ocaml5.5.2-http-mirage-client-0.0.11 \
  /nix/store/y3ayzpbygxzxzy3ls7qcsvf98a16x509-ocaml5.5.2-dns-client-mirage-10.2.7-doc \
  /nix/store/w4mgdn7jwhnm5afva5hf6xfgc3hq5h80-ocaml5.5.2-git-mirage-3.19.0 \
  /nix/store/94zsrl61phrs8f65cs1yaksk87hpkhff-ocaml5.5.2-dns-server-10.2.7 \
  /nix/store/ccq24wd1hdz3w9790ysz4agpw1947wiw-ocaml5.5.2-letsencrypt-mirage-2.1.1-dev \
  /nix/store/9zbcccc1shhwibbq6plf1fdxw0j812a2-ocaml5.5.2-git-unix-3.19.0-man \
  /nix/store/jdmb33lx2fc5qj4xarf70wxvbc3kal2h-ocaml5.5.2-utcp-0.0.9 \
  /nix/store/hcqkkcix7i7g434hcpzaigij7m0h9vxd-ocaml5.5.2-paf-cohttp-0.8.0 \
  /nix/store/dzmmdi26ckix6l4d7lprdl4sx7akdj9n-ocaml5.5.2-git-mirage-3.19.0-doc \
  /nix/store/gbxqgp60as782l2fil1507q08plkv0xr-ocaml5.5.2-mimic-happy-eyeballs-0.0.10-dev \
  /nix/store/4j38jfpsy3d8q114zw43pzqs6i9vb83n-ocaml5.5.2-irmin-git-3.11.0-doc \
  /nix/store/nvkw8c3r178s28p13c30lid71k5sadyi-ocaml5.5.2-conduit-mirage-8.0.0-doc \
  /nix/store/1lhrjhld88p0sm09sk6qqwbf9nwhybq1-ocaml5.5.2-dns-cli-10.2.7-doc \
  /nix/store/c4l6a9wnp0l0813x9byr8cqzj4lpjxh3-ocaml5.5.2-paf-cohttp-0.8.0-man \
  /nix/store/q99qc36ml7ppaqbk62cgkr9lzzklwc1w-ocaml5.5.2-irmin-mirage-graphql-3.11.0-doc \
  /nix/store/kxirnq7msy2mldr9v8s7bjyp2p9x1q4k-ocaml5.5.2-irmin-git-3.11.0-man \
  /nix/store/008pb166n9ifpw5xwq57gf8vr4svk1f3-ocaml5.5.2-gluten-mirage-0.5.2 \
  /nix/store/ijhv1zvdgq1dzr0g5iimvg1sq8scvbi6-ocaml5.5.2-git-unix-3.19.0-dev \
  /nix/store/x5mjjvpix3l3accxk92vnh9j653i4p52-ocaml5.5.2-dns-resolver-10.2.7 \
  /nix/store/5x5sxs6h4rk3dxq4s5n13c1zgj0czjls-ocaml5.5.2-mirage-protocols-8.0.0 \
  /nix/store/75m9wblpmsq4sn8fk239p900kh5a3bv3-ocaml5.5.2-letsencrypt-mirage-2.1.1-man \
  /nix/store/b9z87p8xd7in5a9bmvz3d2xw2absykg2-ocaml5.5.2-http-mirage-client-0.0.11-dev \
  /nix/store/s4miqy1hkys38m0r9saq4jnvhfdqs1gc-ocaml5.5.2-plotkicadsch-0.9.0-doc \
  /nix/store/hak7mp7vy2fkzhf4grhmnf8zdm9p151v-ocaml5.5.2-plotkicadsch-0.9.0 \
  /nix/store/6kzzyh4qsb9250wis78sfjmz1pzs8wbd-ocaml5.5.2-irmin-graphql-3.11.0-doc \
  /nix/store/5sizw6q3gnd1g69iyi2hk848b5wlgp57-ocaml5.5.2-gluten-mirage-0.5.2-doc \
  /nix/store/ii1m2dg2m3ca5n8p0qqgl5zxyfwbxv22-ocaml5.5.2-dns-stub-10.2.7-doc \
  /nix/store/wdl0qvffszz7r2cspxdd5s30pd15wzaf-ocaml5.5.2-plotkicadsch-0.9.0-dev \
  /nix/store/l50p6q474djyv0h983sbyqsm6m7f6383-ocaml5.5.2-irmin-graphql-3.11.0 \
  /nix/store/va1yg5zpxckcanyqapad3qgj3q0bylzd-ocaml5.5.2-git-unix-3.19.0-doc \
  /nix/store/jrkxw6i0wxpjp95i8bwrq00fp8fpjic4-ocaml5.5.2-mirage-nat-3.1.0-doc \
  /nix/store/g5n0yj8bgc7dgp44scwg5zf86m6bsr7m-ocaml5.5.2-mimic-happy-eyeballs-0.0.10-doc \
  /nix/store/k10bsvwll3jnnaw1zw0by4syi63nygx9-ocaml5.5.2-git-mirage-3.19.0-dev \
  /nix/store/14yc6n3zszwa3dvy11mhrzl75kp8hx29-ocaml5.5.2-mirage-nat-3.1.0 \
  /nix/store/q6jha4r2sf6pnzab4nqbpvxmk22m546m-ocaml5.5.2-gluten-mirage-0.5.2-dev \
  /nix/store/m057lj94a97xjw1041rmxrpnl76cf647-ocaml5.5.2-irmin-git-3.11.0-dev \
  /nix/store/sf5nj1fnx2ygwmdzgxlls84355g583p8-ocaml5.5.2-dns-certify-10.2.7-dev \
  /nix/store/8gd20f30mz9d7bz8x22rsfnf2d64nvgx-ocaml5.5.2-utcp-0.0.9-doc \
  /nix/store/d2l1gj31ivj525hs41a16yg72khkghvn-ocaml5.5.2-happy-eyeballs-mirage-2.1.0-man \
  /nix/store/wvrwgd3b055fni99v94zsph42bwbgp3g-ocaml5.5.2-irmin-graphql-3.11.0-man \
  /nix/store/igrqqg2k4h04r14r16bf325bc6vaynpc-ocaml5.5.2-conduit-mirage-8.0.0-man \
  /nix/store/ddyc0v43rfhpcyiszif2wjx2v9sga9qx-ocaml5.5.2-dns-server-10.2.7-man \
  /nix/store/b029idjsp3yk02h9ksk5jd948h4m04ya-ocaml5.5.2-paf-0.8.0-doc \
  /nix/store/8lhqhgkk9389rqhg66mv0ria7mcif9nm-ocaml5.5.2-dns-resolver-10.2.7-doc \
  /nix/store/86h03rr268hxpm5yq6lhb4f5lrkcsk42-ocaml5.5.2-git-paf-3.19.0-doc \
  /nix/store/7b5yb2255d5nwj777ghcv24ahnglgqs2-ocaml5.5.2-git-paf-3.19.0 \
  /nix/store/i4m2gsipl990iymfdfgcmxkjqw8q40c6-ocaml5.5.2-dns-mirage-10.2.7-man \
  /nix/store/w17vm0ndvnnnac2m1fq897jj58z0ziwx-ocaml5.5.2-tcpip-9.0.2-man \
  /nix/store/by75abyi5i8h854frxx7lqfs8cn5snw0-ocaml5.5.2-irmin-mirage-graphql-3.11.0-dev \
  /nix/store/sn6bdqc08krmcn9lyg5lc6rp2nisczdb-ocaml5.5.2-mirage-protocols-8.0.0-man \
  /nix/store/kl86g4ipdm3db3m87cniical2a5dfr0r-ocaml5.5.2-mimic-happy-eyeballs-0.0.10 \
  /nix/store/k1bs9x0k55qybjaq0km1238ra0fmlcia-ocaml5.5.2-git-unix-3.19.0 \
  /nix/store/pff1vgg2cq873zaj87xlq2fbbnbp9i46-ocaml5.5.2-happy-eyeballs-mirage-2.1.0-doc \
  /nix/store/hlpc15jrqzb58sccpb6rdnxi5a8ls0cq-ocaml5.5.2-git-paf-3.19.0-man \
  /nix/store/0sr88w469kz7yq2wsgvnm8z4y4v488ac-ocaml5.5.2-paf-cohttp-0.8.0-dev \
  /nix/store/cpamg9wkfq4z0663pk4dk9qdlg05za8p-ocaml5.5.2-git-mirage-3.19.0-man \
  /nix/store/bwscq7qylz2chcx2sj67dsc1snd5k8cd-dnsvizor-0-unstable-2026-09-28 \
  /nix/store/1dlbayl8674l8x1nldmjl4g6qxkc1s24-ocaml5.5.2-paf-0.8.0 \
  /nix/store/hdnc9yfjs27kcgyw9lr66fjxgy0ydm2z-ocaml5.5.2-utcp-0.0.9-man \
  /nix/store/i74yv2v95smrlq828s9brjj0fmwb5p7z-ocaml5.5.2-dns-client-mirage-10.2.7 \
  /nix/store/nrlnqhsyrgk9xqn10h4kzwckmjg2lkwb-ocaml5.5.2-dns-resolver-10.2.7-man \
  /nix/store/arll0gk9l0jmdlra7rrznwcfv60l21p6-ocaml5.5.2-conduit-mirage-8.0.0 \
  /nix/store/sd8vwn11dwdrmgxc8vxy5c3xc2gvgcn6-ocaml5.5.2-letsencrypt-mirage-2.1.1 \
  /nix/store/04ci671gff0g3khvsl0ccdfvbmkr4242-ocaml5.5.2-git-paf-3.19.0-dev \
  /nix/store/mgp53ym0y0a1vc8g3kqyhjaxghppmpq1-ocaml5.5.2-plotkicadsch-0.9.0-man \
  /nix/store/fg3x2y02gm0am3460cxzvs11c5afwmay-ocaml5.5.2-tcpip-9.0.2 \
  /nix/store/qrng3fwhpl892ajaikjm21h1hcwybsh0-ocaml5.5.2-dns-server-10.2.7-doc \
  /nix/store/qq3g1zi4ksk09cvqyn1zy9ayhxmjiny1-ocaml5.5.2-irmin-graphql-3.11.0-dev \
  /nix/store/yx0g134km4jy5bbc2ihn82zs3921q75y-ocaml5.5.2-happy-eyeballs-mirage-2.1.0 \
  /nix/store/6p2rd6lcqlid3pd3jjf1asng4hcxqljq-ocaml5.5.2-letsencrypt-mirage-2.1.1-doc \
  /nix/store/8n8zqkv2l47hrf54y0ysyz8lg933qmyw-ocaml5.5.2-irmin-mirage-git-3.11.0-doc \
  /nix/store/s7gdkag5qlp35ni5iyvcq43wrhc9xvj6-ocaml5.5.2-dns-certify-10.2.7 \
  /nix/store/gknghxhkxjm771bl5ns13kq9cq69db15-ocaml5.5.2-conduit-mirage-8.0.0-dev \
  /nix/store/78lczyn0a9wgzl0ychgn2kvnx8d7jxh5-ocaml5.5.2-dns-cli-10.2.7-dev \
  /nix/store/x8ayggzb1j0vr6d2bzb9l633gj6dmg1w-ocaml5.5.2-paf-0.8.0-man \
  /nix/store/vx4ic48ia714q1hd1j8ifn6vn0ylm9il-ocaml5.5.2-mirage-nat-3.1.0-dev \
  /nix/store/qihrf83iz6fy94qb1sjv05rn11kxzr4y-ocaml5.5.2-irmin-mirage-git-3.11.0-dev \
  /nix/store/s41hf06cpag4ncidmyfirh00378pq3gx-ocaml5.5.2-dns-stub-10.2.7-man \
  /nix/store/1rja1n8pgnzyzgy20pks8h1ls7gd9scn-ocaml5.5.2-dns-cli-10.2.7 \
  /nix/store/xky03rxgcy4na9xm60hnvrr8i1h9czb0-ocaml5.5.2-irmin-mirage-git-3.11.0 \
  /nix/store/sk2fp8jmlsnr4qalma2p1cah28w35z4f-ocaml5.5.2-mirage-nat-3.1.0-man \
  /nix/store/z2d6sm78d1vy8bpj6b0w3qs1gn4msbm5-ocaml5.5.2-dns-client-mirage-10.2.7-man \
  /nix/store/ql2bla3kdqnkm1blbaivhqir7zr36bar-ocaml5.5.2-dns-certify-10.2.7-man \
  /nix/store/z7cc6iw1q3hhhm27d8dlp7hvy6j2rx4j-ocaml5.5.2-tcpip-9.0.2-doc \
  /nix/store/39y3aajxagsnz11yscgbj5lwbi05vhvd-ocaml5.5.2-tcpip-9.0.2-dev \
  /nix/store/qypvi18yvylil62szl1nk6r298n9jsz5-ocaml5.5.2-dns-certify-10.2.7-doc \
  /nix/store/yfsflxli3hwrhrw8j52mhqqf5flpc1wp-ocaml5.5.2-dns-mirage-10.2.7-doc \
  /nix/store/7cy52n35h1l87bggkqhk09xngyrwf8yv-ocaml5.5.2-http-mirage-client-0.0.11-doc \
  /nix/store/5jv9l2ycr1q80pwz2apjs068x9nl2vy8-ocaml5.5.2-http-mirage-client-0.0.11-man \
  /nix/store/nbd55s7vqy427pmp3w3mfp8kgsni2aic-ocaml5.5.2-happy-eyeballs-mirage-2.1.0-dev \
  /nix/store/kapwyn2lfwff6dffma6hd9m6xr2nlr77-ocaml5.5.2-dns-server-10.2.7-dev \
  /nix/store/hgql8wlm0wggdvzss34vm22868a3qm8m-ocaml5.5.2-irmin-git-3.11.0 \
  /nix/store/sn7kgzlkgs0fq7mqarpsyh5k8xk994nv-ocaml5.5.2-irmin-mirage-git-3.11.0-man \
  /nix/store/mjy5wsa4hycd4fr7y5v18dvazdmhlgrc-ocaml5.5.2-dns-stub-10.2.7-dev \
  /nix/store/cg1lrdcpq7f8h27q8swffki3fyf5xxmh-ocaml5.5.2-dns-mirage-10.2.7-dev \
  /nix/store/50pkcb0pln9a7j5ynnkw501kcpliw58n-ocaml5.5.2-dns-resolver-10.2.7-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ah83gmri9ga0agmgfsiam0x3hx2q0hhp-ocaml5.5.2-mimic-happy-eyeballs-0.0.10-man \
  /nix/store/lrd294sj0vzplablzifxssidv9389r0a-ocaml5.5.2-dns-stub-10.2.7 \
  /nix/store/sv3q8h4d92nzvz807h57a4y7cmk7b1vv-ocaml5.5.2-dns-mirage-10.2.7-man \
  /nix/store/23i0bb3g62lbm8d9jkrh0277minlzmys-ocaml5.5.2-gluten-mirage-0.5.2 \
  /nix/store/lmhgrggbf1hbzrbgbnxj3p018c0pakmd-ocaml5.5.2-utcp-0.0.9-doc \
  /nix/store/bjzpa0d0g329ajyz1a930qhg9vbsvnnw-ocaml5.5.2-dns-stub-10.2.7-man \
  /nix/store/s2y2q7kwdmkqax0q2axcb2wzxrkdhdd4-ocaml5.5.2-git-unix-3.19.0-dev \
  /nix/store/3wkjw7dkjmshni5n93p6ywknmq7khhsh-ocaml5.5.2-git-unix-3.19.0-man \
  /nix/store/k8389mcnfxz1whihfbxhswfq5yyvwsdl-ocaml5.5.2-dns-mirage-10.2.7-doc \
  /nix/store/cd4jmd0ys6z7csfq6m7iywviygbbbmsh-ocaml5.5.2-happy-eyeballs-mirage-2.1.0-doc \
  /nix/store/5p93aby2ijzp598ris0zgra9pi0z7q9q-ocaml5.5.2-mirage-nat-3.1.0-man \
  /nix/store/wvcdgzy31hsii8fj8vvczh8ymz3rbd6n-ocaml5.5.2-irmin-mirage-git-3.11.0-dev \
  /nix/store/m6p7qlgp4zzwghx3blrrj5njidyffds0-ocaml5.5.2-conduit-mirage-8.0.0-doc \
  /nix/store/smfc916cck88k6jxv2g38xkbr78lkng0-ocaml5.5.2-dns-stub-10.2.7-dev \
  /nix/store/pqjjg5mabx53vn0bbzlia1cy4pbdhn3k-ocaml5.5.2-irmin-graphql-3.11.0-dev \
  /nix/store/cpjp5v0zlfhd8jgidjg83z2id0blkrq9-ocaml5.5.2-plotkicadsch-0.9.0 \
  /nix/store/h0las08v94kw2fp3k71q8hgc09hr2p0m-ocaml5.5.2-irmin-git-3.11.0-doc \
  /nix/store/8ijdmz9ggymzw9qvqf7m27xy2631pxw9-ocaml5.5.2-letsencrypt-mirage-2.1.1-dev \
  /nix/store/6gz7rrm98vpmx55am1vfa7d6mlvqry0h-ocaml5.5.2-paf-cohttp-0.8.0-dev \
  /nix/store/hfgp42m8892llfhfnkpq9ffb2r248w48-ocaml5.5.2-mirage-nat-3.1.0-doc \
  /nix/store/ldbc9gg8sbl3gyimccibm68vgpdnp4f5-ocaml5.5.2-happy-eyeballs-mirage-2.1.0-dev \
  /nix/store/6xrb8n7g22lhvq5j82zwig33dsa4yirp-ocaml5.5.2-dns-cli-10.2.7-dev \
  /nix/store/n7llwhdbgf2s0x2pr2h15l2fs9pfgqf1-ocaml5.5.2-dns-server-10.2.7 \
  /nix/store/6cq2h23pw4633h1ci91hywh78glg9ylx-ocaml5.5.2-mimic-happy-eyeballs-0.0.10 \
  /nix/store/087s2scr78vfc94smzhg6c2i23cf3hl5-ocaml5.5.2-dns-stub-10.2.7-doc \
  /nix/store/zzr3ixr9h3kabpnaks383j0cfjr7213a-ocaml5.5.2-conduit-mirage-8.0.0-dev \
  /nix/store/z9s8s5b4gv0slny0p8vw2j4wr4xj1l78-ocaml5.5.2-dns-mirage-10.2.7 \
  /nix/store/4855p07ylw5c1nd5ivbzdq84dg74yq4q-ocaml5.5.2-irmin-mirage-git-3.11.0 \
  /nix/store/9w741is9jscc6h3gm6gqpvnszw6frikf-ocaml5.5.2-utcp-0.0.9-dev \
  /nix/store/z1jj1m620nbf7zs963lv7djw8kjx9aiw-ocaml5.5.2-tcpip-9.0.2-dev \
  /nix/store/8ab2x21zr94zhkwr6s226vsc946hmn8s-ocaml5.5.2-git-paf-3.19.0-man \
  /nix/store/2sdr21sc1k2qshhgq33b7kh164xn94a4-ocaml5.5.2-dns-certify-10.2.7-man \
  /nix/store/iidwwi7rz1k8mq7xp7ihl76f1iv4rj4j-ocaml5.5.2-irmin-mirage-graphql-3.11.0-dev \
  /nix/store/qdc75k6ibkf5pak90501ya4gv4z0rl5n-ocaml5.5.2-dns-client-mirage-10.2.7 \
  /nix/store/j01bl2fr4wxbkvw1r828dcrqk9bdv0yw-ocaml5.5.2-dns-cli-10.2.7 \
  /nix/store/hgdacyz4lir92lzbplxn9lsip0mg2h6s-ocaml5.5.2-git-paf-3.19.0-doc \
  /nix/store/lzdsp5bsrx76nmsr61c5zjkv5y0mn5ry-ocaml5.5.2-utcp-0.0.9-man \
  /nix/store/nm9lnxlx84zfhvhz8805851jylgdv4j1-ocaml5.5.2-http-mirage-client-0.0.11-dev \
  /nix/store/l0i0w16xc4r7g3rgsvh67br5gsvmm0gi-ocaml5.5.2-git-mirage-3.19.0-dev \
  /nix/store/i18r1w25x94l8bfn6z476r9ni1w2g3ng-ocaml5.5.2-paf-0.8.0-man \
  /nix/store/bq15nbhli0ppm7m1w9gl3mhr60pkc840-ocaml5.5.2-gluten-mirage-0.5.2-dev \
  /nix/store/l2cd8ndj1dwhm2ll79y691m5mq23ckkg-ocaml5.5.2-tcpip-9.0.2 \
  /nix/store/5gs48g6g9affb3fq6lrdamyjyg76k6qd-ocaml5.5.2-plotkicadsch-0.9.0-doc \
  /nix/store/q657744pnif6f4c491sw0pb9ylf4jkaf-ocaml5.5.2-letsencrypt-mirage-2.1.1-man \
  /nix/store/5ivjad0l016z4mwzbm61v8bjn3rsh927-ocaml5.5.2-git-mirage-3.19.0-man \
  /nix/store/vjwfdyx5911l3sml4mvnhaanwmac39fa-ocaml5.5.2-paf-cohttp-0.8.0 \
  /nix/store/dd29hwgdj15ibsb61sfd6115mwsnncjz-ocaml5.5.2-http-mirage-client-0.0.11-doc \
  /nix/store/djq6qch5vqd63q72mcqg51bpdabsnyhh-ocaml5.5.2-tcpip-9.0.2-doc \
  /nix/store/rw86ip7bk1pcx41dggskbq8fz9q1s07s-ocaml5.5.2-dns-resolver-10.2.7-man \
  /nix/store/m82qz2xya3cscpmql2rsgkf8knxpbz08-ocaml5.5.2-paf-cohttp-0.8.0-doc \
  /nix/store/zjl20i3c6hgv0fhmaj7y8dccmzyg22rh-ocaml5.5.2-dns-resolver-10.2.7-dev \
  /nix/store/zl2c57pc13g8pn34a79i7lnlfrcivbd5-ocaml5.5.2-mirage-protocols-8.0.0-man \
  /nix/store/hjwcmpnq9pj676758mgc461n2azrh0wk-ocaml5.5.2-dns-certify-10.2.7-doc \
  /nix/store/1vr1y6sl1nqsl3hifqlilw39sx5zigg3-ocaml5.5.2-git-unix-3.19.0 \
  /nix/store/dnjbx2igqj6qhvss6a07lc491frapi1v-ocaml5.5.2-dns-resolver-10.2.7-doc \
  /nix/store/b0c6admsz37vz2qr73iqbm5wkwd889qr-ocaml5.5.2-irmin-graphql-3.11.0-man \
  /nix/store/8mai55mk5cjxfamj6y6s65j6b1hkqg67-ocaml5.5.2-gluten-mirage-0.5.2-doc \
  /nix/store/z29c1r8amqx36355a91yxisfs3rkpc22-ocaml5.5.2-irmin-git-3.11.0-dev \
  /nix/store/jn8b5cvfkd3rmij0kl8ykyzf1kagxi6b-ocaml5.5.2-http-mirage-client-0.0.11 \
  /nix/store/4haagl1159715993k4xbxaxjjip0k3m1-ocaml5.5.2-git-paf-3.19.0 \
  /nix/store/qss436h436mcqyka5yimqpys78w69i9m-ocaml5.5.2-mirage-nat-3.1.0 \
  /nix/store/4cx1d43csmr0rw1rcqcbj6qhj94s69fc-ocaml5.5.2-conduit-mirage-8.0.0 \
  /nix/store/3nq9bp7klaiwg7km1fnpvciayl29w61a-ocaml5.5.2-utcp-0.0.9 \
  /nix/store/1cyprwfwg3djglla8j4xaj11qlbc2j41-ocaml5.5.2-gluten-mirage-0.5.2-man \
  /nix/store/5cn8bpwss1zphya73by5z0a0bcxzw02b-ocaml5.5.2-dns-server-10.2.7-doc \
  /nix/store/2bwjxjmqdgv5y3mbb7xppjhvnfxpgi1r-ocaml5.5.2-irmin-mirage-graphql-3.11.0-man \
  /nix/store/z88kay5h7r3g4qsvcmm6bbvcd3y9xaqw-ocaml5.5.2-happy-eyeballs-mirage-2.1.0-man \
  /nix/store/yxaxzj3rm53iamq4rs70z4dm4wwvmcy0-ocaml5.5.2-dns-client-mirage-10.2.7-doc \
  /nix/store/rj0si3bw9i9w9g4swr3pj7wbbc8b8idn-ocaml5.5.2-dns-certify-10.2.7 \
  /nix/store/zbwmk9w85gx75sh26plgs91vmz7bgqrp-ocaml5.5.2-paf-cohttp-0.8.0-man \
  /nix/store/7apqs38rp83yp128nhxg7vhr209nbd32-ocaml5.5.2-paf-0.8.0-dev \
  /nix/store/sjqgv71c64h52aamfl2xv8crr0va9kvi-ocaml5.5.2-git-mirage-3.19.0 \
  /nix/store/p4vcxsa1fjnf1mzr8nsm2mzslhrf5smf-ocaml5.5.2-mirage-protocols-8.0.0-dev \
  /nix/store/8m95m3ykq02sn0a4g8a88x1hqriwcpnv-ocaml5.5.2-irmin-mirage-graphql-3.11.0 \
  /nix/store/j0dwdnglwb7r5riccf87qv1cwzic7msw-ocaml5.5.2-dns-server-10.2.7-man \
  /nix/store/0gkaz6ais8blgb43i4m9jx20md5f14a1-ocaml5.5.2-git-paf-3.19.0-dev \
  /nix/store/v3n3805c8fy1ay4klx76m4fwy1lmll4a-ocaml5.5.2-mimic-happy-eyeballs-0.0.10-doc \
  /nix/store/pm0jcaph9c7inywz58lhd9ijhnvvhrr7-ocaml5.5.2-irmin-mirage-git-3.11.0-doc \
  /nix/store/wn3bjlhn8bykjlian2pk299qlz0p2lf7-ocaml5.5.2-irmin-graphql-3.11.0-doc \
  /nix/store/yw1fmy5ajydxa52d9q59zli3xmnjjg9g-ocaml5.5.2-mirage-nat-3.1.0-dev \
  /nix/store/nm96lvxmz9ky74668l5283v6nl97f4yd-ocaml5.5.2-http-mirage-client-0.0.11-man \
  /nix/store/jwd0n0jsylzr7nlh2vshvwcf21hjghsg-ocaml5.5.2-paf-0.8.0 \
  /nix/store/ssfq7ss949cj3ym4xqrxc44bmydiyma6-ocaml5.5.2-git-unix-3.19.0-doc \
  /nix/store/8jfzjvapm3awpsnyvp65lhbi0ggivgyi-ocaml5.5.2-conduit-mirage-8.0.0-man \
  /nix/store/k2mwc6lq51yzyhbzvqyf53xmgdrhkfgi-ocaml5.5.2-plotkicadsch-0.9.0-man \
  /nix/store/00g1vx166bwf79w7faw87jg5n3bw2gwh-ocaml5.5.2-paf-0.8.0-doc \
  /nix/store/valk3s3hzjj5f03p7qxqwn3x20yklsb8-ocaml5.5.2-git-mirage-3.19.0-doc \
  /nix/store/73naxvbdwrihzvm4ahdshm9p07qyiamn-ocaml5.5.2-irmin-git-3.11.0 \
  /nix/store/cljgrim0bxswwr6c43pla0i1vawdj8z5-ocaml5.5.2-irmin-mirage-git-3.11.0-man \
  /nix/store/xmd6n4d9mnwp3ipn3jhlr9v21zxxivqk-ocaml5.5.2-irmin-graphql-3.11.0 \
  /nix/store/syjdw7smcylq9k8nrlzw42kn6h6yp4z4-ocaml5.5.2-dns-client-mirage-10.2.7-dev \
  /nix/store/v8z0bg1zh4c1vd3gfzrqgl45dndfrn70-ocaml5.5.2-dns-client-mirage-10.2.7-man \
  /nix/store/4gdh6si3c5cmi17yh102pby8kv8pa5iq-ocaml5.5.2-dns-resolver-10.2.7 \
  /nix/store/ahw1cpa289yp2ir8qn1mab33bz5qh5gm-ocaml5.5.2-dns-server-10.2.7-dev \
  /nix/store/kkkyr3q412rly1in79j3v407bmlgly2p-ocaml5.5.2-irmin-git-3.11.0-man \
  /nix/store/wg3gfm3b8rpaxhijgq4vnsc5dl4ln1bg-ocaml5.5.2-plotkicadsch-0.9.0-dev \
  /nix/store/vmc1y4bvxx2lh4g9gm3cc2rmcvgi2w8p-ocaml5.5.2-mirage-protocols-8.0.0-doc \
  /nix/store/iydrf2f4q086bccac8dg2fim40kf1yhl-ocaml5.5.2-mirage-protocols-8.0.0 \
  /nix/store/qqi32ksg125yikivsridmqsii3ymk0x6-ocaml5.5.2-tcpip-9.0.2-man \
  /nix/store/i4vxr93l2d4lwmw9i6jkvaq3qw8zxmwf-ocaml5.5.2-dns-cli-10.2.7-man \
  /nix/store/6rcgdy9jn5194l8xwq88igwiic6pg86d-ocaml5.5.2-letsencrypt-mirage-2.1.1 \
  /nix/store/kcyf6vrp4qyi763qpql8gj8d8bnncb3p-ocaml5.5.2-letsencrypt-mirage-2.1.1-doc \
  /nix/store/qa8v9qn1qpw6fqxa4frh7wj1ph4hszfb-ocaml5.5.2-happy-eyeballs-mirage-2.1.0 \
  /nix/store/ap90liqhrxnj3948my81k98g7dcndjjp-ocaml5.5.2-dns-certify-10.2.7-dev \
  /nix/store/44q0n3cffhnmr0p9can91v6yqsd33jqi-ocaml5.5.2-mimic-happy-eyeballs-0.0.10-dev \
  /nix/store/3zankgydspzm5r6v3w0sszd796gm6fzh-ocaml5.5.2-dns-cli-10.2.7-doc \
  /nix/store/nx0ng04v7mvd1bjlfv1clad6674bmrr7-ocaml5.5.2-irmin-mirage-graphql-3.11.0-doc \
  /nix/store/2kzdm7891mkijhf3bdzn6ymccnn1igz4-ocaml5.5.2-dns-mirage-10.2.7-dev
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xdqj1b7zccv4zqc8c3liy10awybpls84-ocaml5.5.2-irmin-mirage-graphql-3.11.0-man \
  /nix/store/6l2mm0hvq0kaa6x78qqwm0i63if737xm-ocaml5.5.2-git-mirage-3.19.0-doc \
  /nix/store/bz33c3dkcdfvzqx7sh1brml3srq9wg75-ocaml5.5.2-utcp-0.0.9-man \
  /nix/store/c2xqkx24mszw38p55mzfh43m3rwvn9z5-ocaml5.5.2-irmin-mirage-graphql-3.11.0 \
  /nix/store/lildnkr7w3514l0r74jmagcqi1ak4kmh-ocaml5.5.2-plotkicadsch-0.9.0-dev \
  /nix/store/1b7v61a3k53d0wn8giba9v2fc1hmz9vy-ocaml5.5.2-dns-client-mirage-10.2.7-dev \
  /nix/store/3f577g0xp7ci6jhxilhq9g0mypyvsr68-ocaml5.5.2-mimic-happy-eyeballs-0.0.10-dev \
  /nix/store/5hrjpz21i9mjjkw8jl7m7bwm9s1vc6nb-ocaml5.5.2-dns-certify-10.2.7 \
  /nix/store/74ir0gsi8by0p4648djqshwlwx9h44iz-ocaml5.5.2-irmin-graphql-3.11.0-dev \
  /nix/store/61kp8cw1m9rw9i4wrpq3i6ryqnjy33am-ocaml5.5.2-irmin-mirage-git-3.11.0-man \
  /nix/store/m4fyfkj33xggfc11j6w0czkd6i68i7kv-ocaml5.5.2-git-paf-3.19.0-doc \
  /nix/store/2kc4j5k5an2dv88ldf1lpynl896s2sf7-ocaml5.5.2-happy-eyeballs-mirage-2.1.0-man \
  /nix/store/sasdmydfb3g0v4x0jv08dk8a73l9wcjv-ocaml5.5.2-mirage-nat-3.1.0 \
  /nix/store/sg51ikjzy7sakxj8s49iiajwdz265lsc-ocaml5.5.2-http-mirage-client-0.0.11-man \
  /nix/store/rp9qisa44z5x5yvw9z58rxmy3bv5m3f2-ocaml5.5.2-git-mirage-3.19.0-dev \
  /nix/store/7vvpcxbbyfpgfxz0kzsai8qria65x42i-ocaml5.5.2-dns-client-mirage-10.2.7-doc \
  /nix/store/xphvfc3v11545il44vp7ybbv572gzzs3-ocaml5.5.2-plotkicadsch-0.9.0-doc \
  /nix/store/n7pw9ak37xfl2r5d7wmawgix93achkcq-ocaml5.5.2-dns-resolver-10.2.7 \
  /nix/store/lr12f33r3bjfv2v3b5hwfm1vqgzfk78a-ocaml5.5.2-git-paf-3.19.0-dev \
  /nix/store/p98vy7f92pk9ljf5pqslphrm3xrc89np-ocaml5.5.2-irmin-graphql-3.11.0-doc \
  /nix/store/by0vk5k1fq9jrzsy8035hwnljglwhr6x-ocaml5.5.2-mimic-happy-eyeballs-0.0.10 \
  /nix/store/09mhc0lj8nl0qs5fhiy3187wxb451axr-ocaml5.5.2-mimic-happy-eyeballs-0.0.10-doc \
  /nix/store/h8zx8kvmfinpj4qqmbqgrghsb83srn09-ocaml5.5.2-http-mirage-client-0.0.11 \
  /nix/store/2jnlz5dr3x6zszv52k414r6d9j4bgink-ocaml5.5.2-paf-cohttp-0.8.0-man \
  /nix/store/rzqkybay543k375608dkb73s7q5w6c6j-ocaml5.5.2-dns-server-10.2.7-doc \
  /nix/store/n83zphgpf83wijx5kgvxfs73sjgnb8ky-ocaml5.5.2-dns-certify-10.2.7-dev \
  /nix/store/gv1lxc2prf6afiaybfl4a9wis07ymhlz-ocaml5.5.2-dns-resolver-10.2.7-doc \
  /nix/store/09z7y75z1zlyrvdxnd49j5a6niav5g5i-ocaml5.5.2-tcpip-9.0.2-man \
  /nix/store/g5bsij68nhg8cb4id9sc3hg3khh89x9m-ocaml5.5.2-conduit-mirage-8.0.0-doc \
  /nix/store/5d1c97fcwm1wnby46msc7rzk9426ykai-ocaml5.5.2-letsencrypt-mirage-2.1.1-dev \
  /nix/store/gp4qj9aifgbmcf2q10j9dkq0wnby4hm6-ocaml5.5.2-mirage-nat-3.1.0-dev \
  /nix/store/5wyh429nzhl7wmhar82wb4gq075lz94f-ocaml5.5.2-paf-0.8.0-doc \
  /nix/store/mz5mpz8wknkjl6gpizfy5ksj8clpmhwv-ocaml5.5.2-git-unix-3.19.0-dev \
  /nix/store/hz3lpi4p8sscqqw75nzbyl9avc0wm98m-ocaml5.5.2-irmin-mirage-git-3.11.0 \
  /nix/store/rssgwnaa0n769sp0xn6xcdp9665q6wln-ocaml5.5.2-mirage-protocols-8.0.0-doc \
  /nix/store/z7bbxi5ns0q53h03y416z9ldc3q5sp04-ocaml5.5.2-gluten-mirage-0.5.2-doc \
  /nix/store/djipcrzxy5q0gx9hmqkmz9k5795jjpjx-ocaml5.5.2-irmin-git-3.11.0-dev \
  /nix/store/7fskz8xkhxss4873m0p8qbchf7gc8pxp-ocaml5.5.2-conduit-mirage-8.0.0 \
  /nix/store/6nz9ar93yf3h6yfn2qlavaabpacvavzw-ocaml5.5.2-dns-cli-10.2.7-man \
  /nix/store/j9m8aqlkaac484jpjp52lippy9ym4sxb-ocaml5.5.2-dns-client-mirage-10.2.7 \
  /nix/store/jfvfpdq6l431jddzpvb2nx9d47y59zd6-ocaml5.5.2-dns-stub-10.2.7-doc \
  /nix/store/xwxpk54k0rd5m7b43l5a10jnpl1yal2y-ocaml5.5.2-letsencrypt-mirage-2.1.1 \
  /nix/store/14pmw9zckdynrr6yc23snbyy5gdrllvc-ocaml5.5.2-paf-0.8.0-dev \
  /nix/store/j6gdl3nnwnpqdpgxjd43anxjl1ay3ik1-ocaml5.5.2-mirage-nat-3.1.0-doc \
  /nix/store/zw80llzzkzzcr8hqv8z0z3x03nvvn0x5-ocaml5.5.2-letsencrypt-mirage-2.1.1-doc \
  /nix/store/58aw9fdb3pw2zvpzqdxl676xhxla7414-ocaml5.5.2-conduit-mirage-8.0.0-dev \
  /nix/store/4klqxarkqd0wxk809gazab6br9727rmh-ocaml5.5.2-dns-resolver-10.2.7-dev \
  /nix/store/byj16ia3lp59d2ypym4s5qiznma9w6sj-ocaml5.5.2-dns-stub-10.2.7 \
  /nix/store/gs5x7bc81vwylv907ji6ay72kqayvj3a-ocaml5.5.2-dns-certify-10.2.7-doc \
  /nix/store/yq90r2d37cag4f6w79b2yns1frvak702-ocaml5.5.2-dns-server-10.2.7-dev \
  /nix/store/zm8f1z436cqpa77v04x7w4f97ph3x5yv-ocaml5.5.2-irmin-git-3.11.0 \
  /nix/store/9w1b4rzk4jhwhbb6hqj90das5ds1ns7p-ocaml5.5.2-mirage-protocols-8.0.0-dev \
  /nix/store/54zvbq3bj1v69rgc11pxf18kv2i3ia2s-ocaml5.5.2-dns-mirage-10.2.7-man \
  /nix/store/pj9v3nz0fj2m6di0pcz3yg43c07did4r-ocaml5.5.2-git-unix-3.19.0-doc \
  /nix/store/kbzbx35kk7cc5dzgaj8vgskvigqrkq30-ocaml5.5.2-irmin-git-3.11.0-doc \
  /nix/store/v0knjpydxn6vr9f4d0mk92a4vlvd2rwk-ocaml5.5.2-git-mirage-3.19.0 \
  /nix/store/60rdajyv3qq80cqh9ryy3fvsqa8n2f1x-ocaml5.5.2-gluten-mirage-0.5.2-dev \
  /nix/store/7d9m1xb3mly3k20zcy3yfvzbi460z95d-ocaml5.5.2-dns-stub-10.2.7-dev \
  /nix/store/x7bszks7lkxs2v8snq7r6dhaihbq4lvj-ocaml5.5.2-paf-cohttp-0.8.0-dev \
  /nix/store/a9x7w8kgvmy5kivjmp3db72zfrbvghpc-ocaml5.5.2-paf-cohttp-0.8.0 \
  /nix/store/i1jcij7dvb99afc0fmlzcv2k9zpbyz9l-ocaml5.5.2-plotkicadsch-0.9.0 \
  /nix/store/flasxnmy5dna6a92gqgbpmrn9wqp4765-ocaml5.5.2-mirage-protocols-8.0.0 \
  /nix/store/7q4f882a2bx275smr32najjxd0dhpwkg-ocaml5.5.2-happy-eyeballs-mirage-2.1.0-doc \
  /nix/store/lz1i3vn9pd9ajp4cakmn8w9lg4v6kiy8-ocaml5.5.2-irmin-mirage-git-3.11.0-doc \
  /nix/store/phbgx2rf7gin6hinr3j0rw32n7vqnv28-ocaml5.5.2-dns-cli-10.2.7 \
  /nix/store/x81nf1m2yhrni27iq2zl1sfm57wbn627-ocaml5.5.2-git-paf-3.19.0-man \
  /nix/store/q9hzlxca0ska7c4m1irjhwzlpg5kj8v2-ocaml5.5.2-happy-eyeballs-mirage-2.1.0 \
  /nix/store/gipp1y3z7mx20jwypjs7lhccx7d4fb9j-ocaml5.5.2-http-mirage-client-0.0.11-dev \
  /nix/store/4jqvyll5aniwhg388hn51kd9hlfkf49h-ocaml5.5.2-utcp-0.0.9-doc \
  /nix/store/2vcaahf8v16h7b00j8m001pziql515lf-ocaml5.5.2-irmin-mirage-graphql-3.11.0-doc \
  /nix/store/13n988n1qvcwyddhjs8yii6qpywrhb7r-ocaml5.5.2-git-mirage-3.19.0-man \
  /nix/store/118ziq5sgqg6x15pd774y6gh0icdwpv8-ocaml5.5.2-happy-eyeballs-mirage-2.1.0-dev \
  /nix/store/6jkzbr7dprqqbyf436kxqd7l6vl4k414-ocaml5.5.2-paf-cohttp-0.8.0-doc \
  /nix/store/hxlyvlkf9fbbbfjd5n2a04kqzspwf2ij-ocaml5.5.2-gluten-mirage-0.5.2 \
  /nix/store/hf1rnqqp3f1252law5fry4w0njrl9cmk-ocaml5.5.2-mimic-happy-eyeballs-0.0.10-man \
  /nix/store/yxjsqpfh33gqqzx2l8bxgi9wb4v6r1aw-ocaml5.5.2-irmin-graphql-3.11.0-man \
  /nix/store/2ibr7xymx4jwhaw4fdx1b85c9q83rxxd-ocaml5.5.2-irmin-mirage-git-3.11.0-dev \
  /nix/store/rnmv2kwql51jyixmpcvqc7xfci2nk551-ocaml5.5.2-plotkicadsch-0.9.0-man \
  /nix/store/smd2xkhw7kl85mldnw4phnvf73ixr8y7-ocaml5.5.2-dns-client-mirage-10.2.7-man \
  /nix/store/qkp4jigy3rsrdshl7rvkxlql6x01j4ji-ocaml5.5.2-irmin-mirage-graphql-3.11.0-dev \
  /nix/store/ialp30rh2s7zd8gwri8bakwws06bqhw9-ocaml5.5.2-utcp-0.0.9-dev \
  /nix/store/52q6kwnxr8i3vgjx176f8mwplkq9zir2-ocaml5.5.2-http-mirage-client-0.0.11-doc \
  /nix/store/lhsisy9i6v53xfvsfdsp0rbwjzff40di-ocaml5.5.2-dns-stub-10.2.7-man \
  /nix/store/22lbpmhck9w7c2x0rwfwav22gfn2wjlx-ocaml5.5.2-git-unix-3.19.0 \
  /nix/store/0l9pm83j47g0hfh6wzv4hkfihp3pa726-ocaml5.5.2-dns-cli-10.2.7-doc \
  /nix/store/f7lmf0kix8yaldl3iahf6zd1y130m1rk-ocaml5.5.2-gluten-mirage-0.5.2-man \
  /nix/store/r5cdlyy9422vscpyvj571y8vx2lnzyfb-ocaml5.5.2-dns-server-10.2.7 \
  /nix/store/qw36hj1xp4f8ns0rg8py3ycrlqbxdns3-ocaml5.5.2-mirage-protocols-8.0.0-man \
  /nix/store/ccpfnsdjb904zhqsm5sqfyf1i0djf2nk-ocaml5.5.2-dns-mirage-10.2.7-dev \
  /nix/store/vnqq1wwl5n4pmi3y27fw362n89j66xpf-ocaml5.5.2-utcp-0.0.9 \
  /nix/store/7wcvdssgd8z16k6bdjz51d6kmzmqywnm-ocaml5.5.2-conduit-mirage-8.0.0-man \
  /nix/store/hl0055l5l2l9qqzdd7aliycy0w9bwpwp-ocaml5.5.2-tcpip-9.0.2-doc \
  /nix/store/wf69knqdvib1nm06cpqpp4jyc7nn52ap-ocaml5.5.2-paf-0.8.0-man \
  /nix/store/92wl0327qzzmgr1fns6r8vk4sacyw1n9-ocaml5.5.2-tcpip-9.0.2 \
  /nix/store/n3x3rj5p3cdzf0l52rk5dkway9a29gd3-ocaml5.5.2-dns-server-10.2.7-man \
  /nix/store/9aygqy15kylq0lbdzqkx2snbd2dh9qnv-ocaml5.5.2-dns-resolver-10.2.7-man \
  /nix/store/2hlqis495j3fnx2lblzdl7irygnzhfjx-ocaml5.5.2-dns-cli-10.2.7-dev \
  /nix/store/bnfdadjbgq0gx7xwlp2713khppb6k76f-ocaml5.5.2-irmin-git-3.11.0-man \
  /nix/store/w2pyayq0z1q70bz7h9jra95q145rakqn-ocaml5.5.2-paf-0.8.0 \
  /nix/store/lis37ii1h6nwymq100j53pjmd3vh6b5q-ocaml5.5.2-git-unix-3.19.0-man \
  /nix/store/1blr7whi24whspc65y342bagbiblyn4z-ocaml5.5.2-dns-mirage-10.2.7-doc \
  /nix/store/6sysd7g9ayq2mwpqid7wxhamyv7a17m6-ocaml5.5.2-irmin-graphql-3.11.0 \
  /nix/store/la4l3k3gbq831ac64yj46ifdrqcgpdzm-ocaml5.5.2-dns-certify-10.2.7-man \
  /nix/store/9hzvkalhvyfs20r4jigam9v01ph9gmpi-ocaml5.5.2-git-paf-3.19.0 \
  /nix/store/j32w3a20w4y5hi3h1y4cswpjpmdyck8c-ocaml5.5.2-tcpip-9.0.2-dev \
  /nix/store/p1qyp8ahr8ad4368s38l7dzaigxqalr7-ocaml5.5.2-dns-mirage-10.2.7 \
  /nix/store/9xkaqhb94hpqmaz3ckzlaf6q22jls51a-ocaml5.5.2-letsencrypt-mirage-2.1.1-man \
  /nix/store/hkniwwz3fxnl0yhs0jwbjrssqiwbizji-ocaml5.5.2-mirage-nat-3.1.0-man
```
---
### `x86_64-linux`

  :white_check_mark: 28 packages built:

- ocamlPackages.dns-certify (ocamlPackages_latest.dns-certify)
- ocamlPackages.conduit-mirage (ocamlPackages_latest.conduit-mirage)
- ocamlPackages.dns-client-mirage (ocamlPackages_latest.dns-client-mirage)
- ocamlPackages.dns-mirage (ocamlPackages_latest.dns-mirage)
- ocamlPackages.dns-resolver (ocamlPackages_latest.dns-resolver)
- ocamlPackages.dns-server (ocamlPackages_latest.dns-server)
- ocamlPackages.dns-stub (ocamlPackages_latest.dns-stub)
- ocamlPackages.dns-cli (ocamlPackages_latest.dns-cli)
- ocamlPackages.git-paf (ocamlPackages_latest.git-paf)
- ocamlPackages.git-mirage (ocamlPackages_latest.git-mirage)
- ocamlPackages.git-unix (ocamlPackages_latest.git-unix)
- ocamlPackages.happy-eyeballs-mirage (ocamlPackages_latest.happy-eyeballs-mirage)
- ocamlPackages.http-mirage-client (ocamlPackages_latest.http-mirage-client)
- ocamlPackages.gluten-mirage (ocamlPackages_latest.gluten-mirage)
- ocamlPackages.irmin-graphql (ocamlPackages_latest.irmin-graphql)
- dnsvizor
- ocamlPackages.irmin-mirage-graphql (ocamlPackages_latest.irmin-mirage-graphql)
- ocamlPackages.irmin-git (ocamlPackages_latest.irmin-git)
- ocamlPackages.mimic-happy-eyeballs (ocamlPackages_latest.mimic-happy-eyeballs)
- ocamlPackages.irmin-mirage-git (ocamlPackages_latest.irmin-mirage-git)
- ocamlPackages.mirage-nat (ocamlPackages_latest.mirage-nat)
- ocamlPackages.paf (ocamlPackages_latest.paf)
- ocamlPackages.paf-cohttp (ocamlPackages_latest.paf-cohttp)
- ocamlPackages.letsencrypt-mirage (ocamlPackages_latest.letsencrypt-mirage)
- ocamlPackages.tcpip (ocamlPackages_latest.tcpip)
- ocamlPackages.utcp (ocamlPackages_latest.utcp)
- ocamlPackages.plotkicadsch (ocamlPackages_latest.plotkicadsch)
- ocamlPackages.mirage-protocols (ocamlPackages_latest.mirage-protocols)

---
### `aarch64-linux`

  :white_check_mark: 27 packages built:

- ocamlPackages.dns-certify (ocamlPackages_latest.dns-certify)
- ocamlPackages.dns-client-mirage (ocamlPackages_latest.dns-client-mirage)
- ocamlPackages.dns-mirage (ocamlPackages_latest.dns-mirage)
- ocamlPackages.dns-resolver (ocamlPackages_latest.dns-resolver)
- ocamlPackages.dns-server (ocamlPackages_latest.dns-server)
- ocamlPackages.dns-stub (ocamlPackages_latest.dns-stub)
- ocamlPackages.conduit-mirage (ocamlPackages_latest.conduit-mirage)
- ocamlPackages.git-paf (ocamlPackages_latest.git-paf)
- ocamlPackages.git-mirage (ocamlPackages_latest.git-mirage)
- ocamlPackages.gluten-mirage (ocamlPackages_latest.gluten-mirage)
- ocamlPackages.happy-eyeballs-mirage (ocamlPackages_latest.happy-eyeballs-mirage)
- ocamlPackages.http-mirage-client (ocamlPackages_latest.http-mirage-client)
- ocamlPackages.dns-cli (ocamlPackages_latest.dns-cli)
- ocamlPackages.git-unix (ocamlPackages_latest.git-unix)
- ocamlPackages.irmin-graphql (ocamlPackages_latest.irmin-graphql)
- ocamlPackages.irmin-mirage-graphql (ocamlPackages_latest.irmin-mirage-graphql)
- ocamlPackages.letsencrypt-mirage (ocamlPackages_latest.letsencrypt-mirage)
- ocamlPackages.mimic-happy-eyeballs (ocamlPackages_latest.mimic-happy-eyeballs)
- ocamlPackages.mirage-nat (ocamlPackages_latest.mirage-nat)
- ocamlPackages.mirage-protocols (ocamlPackages_latest.mirage-protocols)
- ocamlPackages.paf (ocamlPackages_latest.paf)
- ocamlPackages.paf-cohttp (ocamlPackages_latest.paf-cohttp)
- ocamlPackages.irmin-git (ocamlPackages_latest.irmin-git)
- ocamlPackages.tcpip (ocamlPackages_latest.tcpip)
- ocamlPackages.irmin-mirage-git (ocamlPackages_latest.irmin-mirage-git)
- ocamlPackages.utcp (ocamlPackages_latest.utcp)
- ocamlPackages.plotkicadsch (ocamlPackages_latest.plotkicadsch)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 27 packages built:

- ocamlPackages.conduit-mirage (ocamlPackages_latest.conduit-mirage)
- ocamlPackages.dns-certify (ocamlPackages_latest.dns-certify)
- ocamlPackages.dns-cli (ocamlPackages_latest.dns-cli)
- ocamlPackages.dns-client-mirage (ocamlPackages_latest.dns-client-mirage)
- ocamlPackages.dns-mirage (ocamlPackages_latest.dns-mirage)
- ocamlPackages.dns-resolver (ocamlPackages_latest.dns-resolver)
- ocamlPackages.dns-server (ocamlPackages_latest.dns-server)
- ocamlPackages.dns-stub (ocamlPackages_latest.dns-stub)
- ocamlPackages.git-mirage (ocamlPackages_latest.git-mirage)
- ocamlPackages.git-paf (ocamlPackages_latest.git-paf)
- ocamlPackages.git-unix (ocamlPackages_latest.git-unix)
- ocamlPackages.gluten-mirage (ocamlPackages_latest.gluten-mirage)
- ocamlPackages.happy-eyeballs-mirage (ocamlPackages_latest.happy-eyeballs-mirage)
- ocamlPackages.http-mirage-client (ocamlPackages_latest.http-mirage-client)
- ocamlPackages.irmin-git (ocamlPackages_latest.irmin-git)
- ocamlPackages.irmin-graphql (ocamlPackages_latest.irmin-graphql)
- ocamlPackages.irmin-mirage-git (ocamlPackages_latest.irmin-mirage-git)
- ocamlPackages.irmin-mirage-graphql (ocamlPackages_latest.irmin-mirage-graphql)
- ocamlPackages.letsencrypt-mirage (ocamlPackages_latest.letsencrypt-mirage)
- ocamlPackages.mimic-happy-eyeballs (ocamlPackages_latest.mimic-happy-eyeballs)
- ocamlPackages.mirage-nat (ocamlPackages_latest.mirage-nat)
- ocamlPackages.mirage-protocols (ocamlPackages_latest.mirage-protocols)
- ocamlPackages.paf (ocamlPackages_latest.paf)
- ocamlPackages.paf-cohttp (ocamlPackages_latest.paf-cohttp)
- ocamlPackages.plotkicadsch (ocamlPackages_latest.plotkicadsch)
- ocamlPackages.tcpip (ocamlPackages_latest.tcpip)
- ocamlPackages.utcp (ocamlPackages_latest.utcp)
