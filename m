From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.bstr: 0.1.2 -> 0.1.3
Date: Wed, 11 Nov 2026 14:54:23 +0000
Message-ID: <583147.c6799116976@nixpkgs.nixlore.dev>
In-Reply-To: <583147@nixpkgs.nixlore.dev>
References: <583147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583147#issuecomment-6799116976
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 583147`
Commit: [`ad20f02468d4a60c82b1626b79324f70e3701d93`](https://github.com/NixOS/nixpkgs/commit/ad20f02468d4a60c82b1626b79324f70e3701d93) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ad20f02468d4a60c82b1626b79324f70e3701d93..pull/583147/head))
Merge: [`126a9ef1aac316aebcc629cd5522eefda9ab7171`](https://github.com/NixOS/nixpkgs/commit/126a9ef1aac316aebcc629cd5522eefda9ab7171)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43042041631/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g35rdgx5cli2l083q69fm2vdj88sas7b-ocaml5.5.2-plotkicadsch-0.9.0-doc \
  /nix/store/phgzmyq5q0d7a45mzwgl62an6ldldndz-ocaml5.5.2-h1-1.1.1 \
  /nix/store/amqcwxi3x68skwm230cix1mrf73jfji0-ocaml5.5.2-oui-0-unstable-2025-12-02-man \
  /nix/store/rwyymwk71p9x2w0nwas5qcjdlaimf1fp-ocaml5.5.2-git-paf-3.19.0 \
  /nix/store/xqkhwvbz9vrgn9fqdlyrz8kqr4c9rl5s-ocaml5.5.2-opam-repository-2.6.1-man \
  /nix/store/p6p6lkc892gls5l45bp672rq2c5dzfll-ocaml5.5.2-docfd-12.3.2-doc \
  /nix/store/gzvqjpnapw906ymbrg8067biwirw1lj7-ocaml5.5.2-git-mirage-3.19.0-man \
  /nix/store/kda5dnlxafmnmp5vzphph29h5dw8zd98-ocaml5.5.2-tar-unix-3.5.0-man \
  /nix/store/d52m1wjkbswfrsii7kcyrsdb1fvv5vg2-ocaml5.5.2-tar-3.5.0-dev \
  /nix/store/6cxzsz19ay697nya61rbrv0iqqcqsvn5-ocaml5.5.2-irmin-graphql-3.11.0-man \
  /nix/store/h5r9hgq1smycka1wa6l3cq7a54mavx2d-ocaml5.5.2-irmin-mirage-git-3.11.0 \
  /nix/store/2fpzfwpf5m76w9wdcwahm2cc6lxk16zg-ocaml5.5.2-plotkicadsch-0.9.0 \
  /nix/store/qqi254rj12i2kh541zy4i3z4hdnp8nab-ocaml5.5.2-carton-lwt-0.7.0-doc \
  /nix/store/c09r8l52j167cy1j8vz9s71ygm0zqw4c-ocaml5.5.2-opam-publish-3.0.1-man \
  /nix/store/gqzqznjid2bkg83r6qpya60y3fbjrz6y-ocaml5.5.2-decompress-1.6.1-man \
  /nix/store/6axfz2wavaw4g3xabgzdq8w5cya8f0l3-ocaml5.5.2-irmin-git-3.11.0-man \
  /nix/store/air3p9jxlqwj53rmhi4069dfkghavj4s-ocaml5.5.2-httpcats-0.3.4-man \
  /nix/store/0gbv00npz8fcqks90mc7iifcjfj1fpwb-ocaml5.5.2-carton-git-0.7.0 \
  /nix/store/4aymd2aid98fhq37zpscbql250ryk5bg-ocaml5.5.2-httpcats-0.3.4-dev \
  /nix/store/0cijlizraslqjf40pgqjnkl3bi79s3dp-ocaml5.5.2-carton-0.7.0-doc \
  /nix/store/jmg2l9z504cmhr93qwqd2lk7rdffgsnf-liquidsoap-2.4.6 \
  /nix/store/g00j1wgiyad23jjs3cw8z6y8n2jz5z9k-ocaml5.5.2-git-3.19.0-man \
  /nix/store/mr8crfzhdqxillh9f98wx4m8s5nlb3zm-ocaml5.5.2-opam-publish-3.0.1-dev \
  /nix/store/ibl1di4ck84jjq49nlm7aypa91b5xppl-ocaml5.5.2-dune-release-2.2.1-dev \
  /nix/store/33ljppg7qpccvq43dg2qpg2gqrs3vfvc-ocaml5.5.2-http-mirage-client-0.0.11 \
  /nix/store/znb7hq004q37x4h6zs2mdmn5k1bx0pl8-ocaml5.5.2-paf-cohttp-0.8.0-dev \
  /nix/store/lha1m814r6c6vyigs6vfn6dchlxxhzyw-ocaml5.5.2-tar-eio-3.5.0-dev \
  /nix/store/hlc31llyf2xw76q0m86fmalivj8v4spy-ocaml5.5.2-bstr-0.1.3 \
  /nix/store/43rdf7inbm6h98r906rlnlnvw1xkjgh0-ocaml5.5.2-conan-lwt-0.0.7 \
  /nix/store/0g87nm92q281bc2svksrspfgshmkmk0v-ocaml5.5.2-bstr-0.1.3-dev \
  /nix/store/033zaciy45rkmlnw1cnlg0apfncr14yd-ocaml5.5.2-h1-1.1.1-man \
  /nix/store/cq7fn9qcmjdrpqrx2rjyhb51fdzp2r2w-ocaml5.5.2-opam-client-2.6.1-doc \
  /nix/store/jxaavky2amd93749228whk6b7gz9f0bn-ocaml5.5.2-opam-publish-3.0.1-doc \
  /nix/store/la2ic3wh2r7filx790li3kl7sx6qaiqc-ocaml5.5.2-satyrographos-0.0.2.13-dev \
  /nix/store/zdj6s6c4h3bqs91m31b2bs0fvyv2gidc-ocaml5.5.2-opam-repository-2.6.1 \
  /nix/store/ax058sdcnxcjx133llsbhcxb29kxzv7p-ocaml5.5.2-carton-git-0.7.0-dev \
  /nix/store/k5i6v5nksqlv07kvfa0h3hdmxiyzd7bl-ocaml5.5.2-imagelib-20221222-doc \
  /nix/store/i5l7d63r51hi742xi8ij937hcfrpv7gd-ocaml5.5.2-git-paf-3.19.0-dev \
  /nix/store/kapa7kchnl95l80xn5a40bxydj94p760-ocaml5.5.2-docfd-12.3.2-man \
  /nix/store/jd8290m9d5dlsi3cnzyj5fb5r89gz657-ocaml5.5.2-tar-unix-3.5.0-dev \
  /nix/store/5h69j1a8dkrrxkhs8qb18p9lshalq20f-ocaml5.5.2-paf-0.8.0-dev \
  /nix/store/p5k7ifva9kafldj1bvv9jdxh64ig1bhw-ocaml5.5.2-paf-cohttp-0.8.0 \
  /nix/store/jk17iym1h0mix4072q6ij1gq8ra3vmsw-ocaml5.5.2-git-unix-3.19.0-man \
  /nix/store/9bdvm14p9c1l1w6pbvmiyby08jiqlzgh-ocaml5.5.2-opam-publish-3.0.1 \
  /nix/store/ch9rr33pbd78ylnrdbrg79al7ks453m9-ocaml5.5.2-irmin-graphql-3.11.0 \
  /nix/store/ssxgspi1j7rnr7wps53w04lfcq63jg1y-ocaml5.5.2-irmin-mirage-graphql-3.11.0 \
  /nix/store/wq91m161yssr36aq1ywpsy5km54hchng-ocaml5.5.2-irmin-graphql-3.11.0-dev \
  /nix/store/s5hmn4cx8cyddvxx685n16bbmizg6s9b-ocaml5.5.2-conan-lwt-0.0.7-man \
  /nix/store/8c94bdk50m5d0lkqz6p8r1fkmh32yljh-ocaml5.5.2-letsencrypt-mirage-2.1.1-man \
  /nix/store/16vb8811j1s8w7vfcs618w1msjh7mnn3-ocaml5.5.2-opam-state-2.6.1 \
  /nix/store/d8cc1hcb2dx6fad4921lik120sz8a5ys-ocaml5.5.2-irmin-git-3.11.0 \
  /nix/store/xan9sy218dvqh85ccmnh5n2541f3ll69-ocaml5.5.2-bstr-0.1.3-man \
  /nix/store/02msf350qryfc90v7bmzphr0nbfzbfjl-ocaml5.5.2-http-mirage-client-0.0.11-doc \
  /nix/store/gwd55hs4hd82nwii1l7f1mkziq854dyf-ocaml5.5.2-git-unix-3.19.0 \
  /nix/store/sykwf5gsssqw7rk843mxjn4drny2ywdw-ocaml5.5.2-paf-cohttp-0.8.0-doc \
  /nix/store/iawsdadg827phiwxlg1ww4ygyc0cxx5i-ocaml5.5.2-imagelib-20221222-man \
  /nix/store/9lx8xqj6rhrh5fny51xkg01wa6v6bwr9-ocaml5.5.2-paf-0.8.0-doc \
  /nix/store/1w0yi3lf402w0n3axdm1aikgg0m29dm7-ocaml5.5.2-irmin-mirage-git-3.11.0-dev \
  /nix/store/803dh8d2rclzp8kfjihshb1y82l2v6zj-ocaml5.5.2-git-paf-3.19.0-doc \
  /nix/store/xsz5n36jj4i7y6g0v666b4v8n69qkbl1-ocaml5.5.2-docfd-12.3.2-dev \
  /nix/store/3ml0qxc0df4rgk4nkffbcvk7yqf0hqmv-ocaml5.5.2-carton-lwt-0.7.0 \
  /nix/store/x2jpj7f3acy0wnmr7afdgnyf4xffrfhg-ocaml5.5.2-imagelib-20221222-dev \
  /nix/store/m80gh7zrq66lzpdvyyxbgsdbpid1h5ny-ocaml5.5.2-irmin-mirage-graphql-3.11.0-man \
  /nix/store/xvs2zr31iwpa0rdw5b224x4c9m52jqc0-ocaml5.5.2-opam-state-2.6.1-doc \
  /nix/store/507d8l1cgcyy8ysy3wda3mh27nzfc91c-ocaml5.5.2-git-3.19.0-dev \
  /nix/store/avr84dh1f5bbsy4hjdvx6zvci64d1xyx-ocaml5.5.2-irmin-mirage-graphql-3.11.0-dev \
  /nix/store/0dv579nfc2ghwbxgs0gvb5yq72n793zi-ocaml5.5.2-tar-unix-3.5.0 \
  /nix/store/m0dwrgf9yjzpkpn0h1d1jc59bfhrnn1a-ocaml5.5.2-git-mirage-3.19.0-doc \
  /nix/store/8filiglxm2r98nn04xs9j8dzcs7a76kw-ocaml5.5.2-carton-0.7.0-man \
  /nix/store/v44nx0dr438v70zm68xicc5bhvdc9igv-ocaml5.5.2-paf-cohttp-0.8.0-man \
  /nix/store/3bg6sj2nwblg2j5px734z4p3q4kgsnc8-ocaml5.5.2-opam-state-2.6.1-dev \
  /nix/store/p1fzr0m1f9kx8yjd5pklmp5ahs151qxh-ocaml5.5.2-decompress-1.6.1 \
  /nix/store/kdjsspjz9wbzh6xgs6w9xz29ymfidsjk-ocaml5.5.2-satyrographos-0.0.2.13 \
  /nix/store/cdm5ykvivq25lb8n46y9njngbw09x91m-ocaml5.5.2-carton-git-0.7.0-man \
  /nix/store/s24y6nggkgc89k4v9w5753bs95ixv3x7-ocaml5.5.2-tar-3.5.0 \
  /nix/store/91g2jgd51xwspw6b5cc8sq2vv2pdyz85-ocaml5.5.2-h1-1.1.1-doc \
  /nix/store/9mrmhv9dirjax8j2m2x6ii3sd1x5mi31-ocaml5.5.2-conan-lwt-0.0.7-doc \
  /nix/store/37wj3z37xbicah6zsmiw05d8zc8rbbg9-ocaml5.5.2-satyrographos-0.0.2.13-doc \
  /nix/store/h498bnrzr2cpx0lwa83yzk0kq2pjrypg-ocaml5.5.2-conan-lwt-0.0.7-dev \
  /nix/store/p5d5qzd8hmh697ckygxc8a4dd9n0pmws-ocaml5.5.2-docfd-12.3.2 \
  /nix/store/kprg7c7bpnqwgzp9f79iyb0k9jwjlahw-ocaml5.5.2-git-mirage-3.19.0-dev \
  /nix/store/v90f757qn3vkn0hdirfka67syzlbap8f-ocaml5.5.2-oui-0-unstable-2025-12-02 \
  /nix/store/lyq72bb93fjm803j070n00ql1x2qrwmi-ocaml5.5.2-irmin-graphql-3.11.0-doc \
  /nix/store/gxbszw9777bvqb0ajwlxi2aj74lm9xab-ocaml5.5.2-opam-client-2.6.1-man \
  /nix/store/pm5xhhiigs3n9xzchmigpqh4q60s2iw6-ocaml5.5.2-tar-eio-3.5.0 \
  /nix/store/hqf5z7pzmpixnz7vxhlpp998k278lxdr-ocaml5.5.2-plotkicadsch-0.9.0-man \
  /nix/store/nn49mmrc0qipnj5bql1a95195y7mzfd8-ocaml5.5.2-httpcats-0.3.4 \
  /nix/store/yxz55rra0h69zczjybwhmb8123asw1vk-ocaml5.5.2-opam-repository-2.6.1-dev \
  /nix/store/awb42dsczbnf46887bmnf5vf9bfl46xc-ocaml5.5.2-httpcats-0.3.4-doc \
  /nix/store/7986lrnj5hyblf9wm4q0f66087dq0sv8-ocaml5.5.2-tar-unix-3.5.0-doc \
  /nix/store/hjlshgrs1d973c9xq1wi3l7g6rr2qs7k-ocaml5.5.2-oui-0-unstable-2025-12-02-doc \
  /nix/store/wp1j6z8p35904jbp2inzqs1dsdmg6jrx-ocaml5.5.2-git-3.19.0-doc \
  /nix/store/j8qk6z795p24x1dwq78zxy91gms0c0wl-ocaml5.5.2-git-unix-3.19.0-doc \
  /nix/store/27j9dcaykrnzk2kvvyaqzp519d6m6v7r-ocaml5.5.2-git-3.19.0 \
  /nix/store/z51n2wimxdpifmyhyvaqywkl28yh1n6x-ocaml5.5.2-carton-lwt-0.7.0-man \
  /nix/store/idndslmak8ibv8mrn6qn3aq0g9xn4zfi-ocaml5.5.2-tar-3.5.0-doc \
  /nix/store/84ig4h7f8l2ilh4p3lhd4wkcynfw8nax-ocaml5.5.2-decompress-1.6.1-doc \
  /nix/store/qi725l21szx30l8mn77gzg717yvg7q6c-ocaml5.5.2-letsencrypt-mirage-2.1.1-doc \
  /nix/store/i4aa9i9sgh0sqz2qxxhvphfnkwfmh6rp-ocaml5.5.2-carton-lwt-0.7.0-dev \
  /nix/store/pl5dcvdaw9rfpmp5ik2yaw7k17mp19v4-ocaml5.5.2-opam-state-2.6.1-man \
  /nix/store/6gfkl78nl9mjssj98yfcdzs2f99824yf-ocaml5.5.2-dune-release-2.2.1 \
  /nix/store/fcbjwl8xccvjp168nh5zsb0hwdr2f84i-ocaml5.5.2-carton-git-0.7.0-doc \
  /nix/store/nlcays18bdcrwqvh5h4r4ynvh5fpwgip-ocaml5.5.2-http-mirage-client-0.0.11-dev \
  /nix/store/8k1c74gpk2ls2wyq58axd3gdl954xslq-ocaml5.5.2-irmin-mirage-git-3.11.0-doc \
  /nix/store/iq8agh5z8cv32dsvy21r11zsgxyayxcr-ocaml5.5.2-irmin-git-3.11.0-dev \
  /nix/store/zhhizdprnpdzf6g8cx6rg7sfqdp9xvh4-ocaml5.5.2-letsencrypt-mirage-2.1.1-dev \
  /nix/store/0xkd4zq7avmgymnz74bm88s0qjn5fgdk-ocaml5.5.2-oui-0-unstable-2025-12-02-dev \
  /nix/store/is37rjq502qm518662a8nnqaqipi1bk4-ocaml5.5.2-paf-0.8.0-man \
  /nix/store/kjkm3l01q3wpdqn0y6983nnqibblal0b-ocaml5.5.2-letsencrypt-mirage-2.1.1 \
  /nix/store/4260v74g20yvkwsjzjrddalapdx9cka8-ocaml5.5.2-satyrographos-0.0.2.13-man \
  /nix/store/vlww2ckmqk176fg88v06w7qlhzj2b4mv-dnsvizor-0-unstable-2026-09-28 \
  /nix/store/dgyiqn70lmcbkplbv3cl131sf2srmfbn-ocaml5.5.2-irmin-mirage-git-3.11.0-man \
  /nix/store/r8awwdg762239a6gk40ky15x8r4s5359-ocaml5.5.2-carton-0.7.0-dev \
  /nix/store/wm98kr2r2zs3k11i3py3i5acxq6569ic-ocaml5.5.2-irmin-git-3.11.0-doc \
  /nix/store/pkcxfnvnhzk2b0j7hcv7zxf5nm1kakpw-ocaml5.5.2-opam-client-2.6.1-dev \
  /nix/store/761a905jgkpd5qbrhv4c1w6grmi8m6y5-ocaml5.5.2-bstr-0.1.3-doc \
  /nix/store/786a9im4lnghzpr6wxbrgvn8j87d9a03-ocaml5.5.2-dune-release-2.2.1-doc \
  /nix/store/qccnchp8446wyf9nwr2zsb1rf2bg6x0w-ocaml5.5.2-http-mirage-client-0.0.11-man \
  /nix/store/fy3jn1n58kbbs5xa0dsw332xp3d5y0iw-ocaml5.5.2-tar-eio-3.5.0-doc \
  /nix/store/wi9zdh3gq2qn0c8dsnknyczqi5p6li7x-ocaml5.5.2-irmin-mirage-graphql-3.11.0-doc \
  /nix/store/851nb2lv9xa16ixgc8j7k8sppndw2j39-ocaml5.5.2-opam-repository-2.6.1-doc \
  /nix/store/bxb92dggms6yjcvdjgwi7qi0adawfhpy-ocaml5.5.2-git-mirage-3.19.0 \
  /nix/store/i4gdqxmpvdz8q3jw8valxgih4bly5avi-ocaml5.5.2-plotkicadsch-0.9.0-dev \
  /nix/store/7chlrbh92gasxdciw0nscd9q45x457i7-ocaml5.5.2-h1-1.1.1-dev \
  /nix/store/pcba7rdnx3w9q008r5k6g0iybbylvmq0-ocaml5.5.2-paf-0.8.0 \
  /nix/store/k9z2pfibj1ipwd7nv94amr7w30zpi2ka-ocaml5.5.2-decompress-1.6.1-dev \
  /nix/store/zvxa4jwq162az5a84drs1sskc1rwn7vr-ocaml5.5.2-imagelib-20221222 \
  /nix/store/vvxzpd7z6jnn8wqcf1wcgkv7565z2ji1-ocaml5.5.2-opam-client-2.6.1 \
  /nix/store/g5p58icvkxn3hf6inich030px74903qd-ocaml5.5.2-tar-3.5.0-man \
  /nix/store/57y8km2nb601gnhwkpr780vvzsq494n4-ocaml5.5.2-carton-0.7.0 \
  /nix/store/d48g6x55v6mcrjc59m9sqskih1jdpi70-ocaml5.5.2-tar-eio-3.5.0-man \
  /nix/store/m9iyjpdkv8mg2a5f8fm5pn0zdbl0ssi6-ocaml5.5.2-dune-release-2.2.1-man \
  /nix/store/812gblpdrfcc4gxwf24lw004i4g4cln6-ocaml5.5.2-git-paf-3.19.0-man \
  /nix/store/b5m8b2pnpk7f0irchkkgpfs273mi8q4d-ocaml5.5.2-git-unix-3.19.0-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4sz706waqphafrlmb4cqklcfhdpfai9a-ocaml5.5.2-satyrographos-0.0.2.13-dev \
  /nix/store/4w6ibcb4sirz5s9q7hhx1k2y1gf0casg-ocaml5.5.2-http-mirage-client-0.0.11 \
  /nix/store/6a10r3r4wkpwf5lh45vla0h3y1xivwm1-ocaml5.5.2-irmin-mirage-graphql-3.11.0-man \
  /nix/store/r5qfnnp991l4ca5gm6fmpnar5f6qlal2-ocaml5.5.2-docfd-12.3.2-man \
  /nix/store/c8944l4qri5xli0zyidzlyrffgix4qyr-ocaml5.5.2-h1-1.1.1-doc \
  /nix/store/41db0dq96wcqspq2mw2f1v72zws8kmkn-ocaml5.5.2-irmin-git-3.11.0-dev \
  /nix/store/dj33dvs0m6x4ljjz39jmqgk73qx12zrg-ocaml5.5.2-satyrographos-0.0.2.13-man \
  /nix/store/lrxbjs2798l84b58wjaxp1s39dx7r1vd-ocaml5.5.2-irmin-mirage-git-3.11.0-man \
  /nix/store/1bs21r2405n9zajxhqaxc3ac1mrwz2m8-ocaml5.5.2-git-mirage-3.19.0-dev \
  /nix/store/qv38m6381kk30jqqh1pdhm46c80mnwz3-ocaml5.5.2-git-unix-3.19.0-dev \
  /nix/store/8al4q1kp344gmvcxk6s8nyrlw67bk2qq-ocaml5.5.2-plotkicadsch-0.9.0 \
  /nix/store/hwjnv1warz70hg8nlglzbnwsybcvi12c-ocaml5.5.2-tar-eio-3.5.0 \
  /nix/store/8fs0yayv32ac26w4j863cw1v9xglg3jc-ocaml5.5.2-carton-0.7.0-man \
  /nix/store/3fjk8120hii8jllnw4vcalga092003n8-ocaml5.5.2-satyrographos-0.0.2.13-doc \
  /nix/store/sphkm0pqg3hj428haqp6c8ab14w62kvd-ocaml5.5.2-irmin-mirage-graphql-3.11.0-dev \
  /nix/store/yp4da4w13cifagz9lbx8wslq7qdnr3yb-ocaml5.5.2-paf-0.8.0-man \
  /nix/store/l8by0qwi05a2abfxb9lpknbmbsc3gs5l-ocaml5.5.2-carton-0.7.0 \
  /nix/store/6d9y88vj6xr6v13jnc76k524z67jp0gf-ocaml5.5.2-bstr-0.1.3-man \
  /nix/store/sbsz4v5g1d8mhk6cy48b2zbif1v5k9xm-ocaml5.5.2-git-3.19.0-dev \
  /nix/store/y00ykra8s7wil2whfyrlzg642dcj21x8-ocaml5.5.2-plotkicadsch-0.9.0-man \
  /nix/store/yxpdz0f1vds1ha7fjmbx56m76wlg0z3k-ocaml5.5.2-irmin-graphql-3.11.0-man \
  /nix/store/by6xfrlcz8zc8r34k2r8dn0f102b5hlq-ocaml5.5.2-paf-cohttp-0.8.0-doc \
  /nix/store/nmmiwkbzrn8jzsap124m367r1jxdn9bs-ocaml5.5.2-tar-3.5.0 \
  /nix/store/qh9c811yrqikvh0yinrs532pvlkwdspw-ocaml5.5.2-oui-0-unstable-2025-12-02 \
  /nix/store/7f2kf6j12n3b5xbxpq37r6wd3cqgwlc6-ocaml5.5.2-git-paf-3.19.0 \
  /nix/store/fz1fzmqm2pqhnqbszc61s5m12lzyrqk5-ocaml5.5.2-paf-0.8.0-doc \
  /nix/store/iylqvpky6x69y5f2wrcj446y5hx8zqq9-ocaml5.5.2-opam-publish-3.0.1 \
  /nix/store/ym1ysqcxi61rnsmx7cdxyn4559p9jrz1-ocaml5.5.2-irmin-mirage-git-3.11.0 \
  /nix/store/y5wpqds72vg67ny6p9dymyxrvsrs04xc-ocaml5.5.2-satyrographos-0.0.2.13 \
  /nix/store/vj802yc17ixhp6qqvwxapjpq7q1rhqqz-ocaml5.5.2-conan-lwt-0.0.7-man \
  /nix/store/2s10iq0ibyz4rzn59wid082z88glk9w3-ocaml5.5.2-dune-release-2.2.1-doc \
  /nix/store/yi5rm4rw3kk27rz6gahai6415klrhgfv-ocaml5.5.2-carton-lwt-0.7.0 \
  /nix/store/jmv0vs6y1y2z8kra212rz0qhp0zks0ys-ocaml5.5.2-opam-client-2.6.1-dev \
  /nix/store/0acaba26zvnprkj3zsjb5zp7sab9pr55-ocaml5.5.2-bstr-0.1.3-dev \
  /nix/store/c09kp2r7gqaq1hi924y6nz9byl1s56ls-ocaml5.5.2-httpcats-0.3.4-man \
  /nix/store/sifikg31bij3c54sbzbh8245izj7f1i3-ocaml5.5.2-git-mirage-3.19.0-man \
  /nix/store/mzli4wrpsdc1flh4qxvc6gi048axj4xx-ocaml5.5.2-decompress-1.6.1 \
  /nix/store/509yrcp6pnn6lwclj4pnx0dk03m3vk6f-ocaml5.5.2-opam-publish-3.0.1-man \
  /nix/store/0g9vxmra250z8ik6xafgwvn6plap4f45-ocaml5.5.2-http-mirage-client-0.0.11-doc \
  /nix/store/ldjrygwja0fm1hzn1mfgcvcc2nm67d9z-ocaml5.5.2-opam-client-2.6.1 \
  /nix/store/7s6pfpracih6kjrcpcp2fl52q032lwgi-ocaml5.5.2-opam-repository-2.6.1 \
  /nix/store/qgvhsqc1ifira28ajbwyhf12hrk1bvb9-ocaml5.5.2-tar-3.5.0-dev \
  /nix/store/5rn13n2za09zzmrxxdmaglf3l5y6py80-ocaml5.5.2-conan-lwt-0.0.7-doc \
  /nix/store/s7733sb4nflb5wka746wz7yzrvn8aff6-ocaml5.5.2-irmin-mirage-git-3.11.0-dev \
  /nix/store/raa9yjx5dda6kmfml62wybfm8ihmraij-ocaml5.5.2-tar-unix-3.5.0-doc \
  /nix/store/216jmwnvg5wrcpmc9p40w2am2ik09wdv-ocaml5.5.2-opam-client-2.6.1-doc \
  /nix/store/9mb3mav9nqbnk2svqgz5fb7ilqbyvf14-ocaml5.5.2-h1-1.1.1-dev \
  /nix/store/y49ci7zsvf0zbqy3ris48ik7d2s3drn5-ocaml5.5.2-imagelib-20221222-man \
  /nix/store/4njj4a60mrl0dmyqjg59zivcwkczrd99-ocaml5.5.2-opam-state-2.6.1-dev \
  /nix/store/9as3liwwpw690zbpgm5f3r4fz0svb08y-ocaml5.5.2-irmin-graphql-3.11.0 \
  /nix/store/qa58gxfxx11i9y9qnirv9a5ck6p1rpda-ocaml5.5.2-h1-1.1.1-man \
  /nix/store/is0bzc6m4smhk2ksw1zf0d7hmfil33y4-ocaml5.5.2-http-mirage-client-0.0.11-man \
  /nix/store/ywv7d4p2ydg65c2i641sbia6dfyvm872-ocaml5.5.2-httpcats-0.3.4 \
  /nix/store/8ywmf0sq43vck2hnfn58zxq7477n9gzn-ocaml5.5.2-imagelib-20221222 \
  /nix/store/aqvbzsqrr8ahnvi4aqd7s42g7prvrr1j-ocaml5.5.2-git-paf-3.19.0-dev \
  /nix/store/1ncklxpb88nhhhi0c36lahz2y5p5zrli-ocaml5.5.2-dune-release-2.2.1-dev \
  /nix/store/6i20ik6glr7kjsb62haby4d7iqsyxi48-ocaml5.5.2-paf-cohttp-0.8.0-man \
  /nix/store/zl7ksaprnvmfjsc4jvxvq6k47igfpgfg-ocaml5.5.2-git-unix-3.19.0 \
  /nix/store/hcc63gprm1h99rgl8yqr1h0k1bq86s77-ocaml5.5.2-git-mirage-3.19.0-doc \
  /nix/store/j55gjlpn8civ0gq7c6nhaydjpnmih860-ocaml5.5.2-git-3.19.0-man \
  /nix/store/sh4pa3pwb9acwv2x5z67xx8d9xlkv1cy-ocaml5.5.2-carton-lwt-0.7.0-doc \
  /nix/store/ladpqhgg57br3vz2c3s13v1fbapxcx7g-ocaml5.5.2-tar-unix-3.5.0 \
  /nix/store/xmp8i5yc0hacdnwgk54s18mnwzl08ibn-ocaml5.5.2-git-mirage-3.19.0 \
  /nix/store/0zmjs7ki11xcf8s2dgwrzvxc6gjbz16c-ocaml5.5.2-oui-0-unstable-2025-12-02-man \
  /nix/store/f667sixb6sbc2f3y7y9a3b158z8dhxqr-ocaml5.5.2-httpcats-0.3.4-doc \
  /nix/store/jbapncwnamsxgl81sfddr967kw1lgydl-liquidsoap-2.4.6 \
  /nix/store/0pbwz6r7pzlhaicv2g0gbbn10i7v2pc0-ocaml5.5.2-letsencrypt-mirage-2.1.1-man \
  /nix/store/j696r7m0c2w0priqqy805zzjr9h2lcpx-ocaml5.5.2-carton-lwt-0.7.0-dev \
  /nix/store/xrxldxh5lnzp6n48wc47ygdih1c0y42s-ocaml5.5.2-opam-state-2.6.1-man \
  /nix/store/ghz743gqpn5ba9mfmj03j1viqns97973-ocaml5.5.2-irmin-graphql-3.11.0-doc \
  /nix/store/bbyhnbqwxbyjz4k5mgy0h93ldzbybcba-ocaml5.5.2-plotkicadsch-0.9.0-doc \
  /nix/store/aanrsnrfhay92xx67vr3m4sfyrh5qj4w-ocaml5.5.2-decompress-1.6.1-dev \
  /nix/store/sbdd74l87flpyxrr5cs6lzs5h66bqa8i-ocaml5.5.2-opam-state-2.6.1-doc \
  /nix/store/3wvlc9cxqchkdvg1wyzvif1zbm5m1nkb-ocaml5.5.2-paf-0.8.0 \
  /nix/store/1da6sxjk5pxgxz7akwi3rra0gjrk3a9n-ocaml5.5.2-letsencrypt-mirage-2.1.1-doc \
  /nix/store/mx5v561pjz68daw2l5yhk0xcxxvwckr9-ocaml5.5.2-git-3.19.0-doc \
  /nix/store/185a4qk0dk2ksdh47ngs884i7sq2mjmh-ocaml5.5.2-tar-eio-3.5.0-doc \
  /nix/store/h2fi0d4v6yrj3klq1nr1gfg2d5yjf368-ocaml5.5.2-letsencrypt-mirage-2.1.1-dev \
  /nix/store/1hdy0sz3wpbm9fs15sqlw609aw6v14dc-ocaml5.5.2-irmin-mirage-git-3.11.0-doc \
  /nix/store/diyzrhzmpg33gkjm58ykj41fqgzdvcza-ocaml5.5.2-opam-repository-2.6.1-doc \
  /nix/store/34s1r860darlsd45sm52lk4jgkm90f21-ocaml5.5.2-tar-eio-3.5.0-man \
  /nix/store/s6dwyw4yxkad61xi0dvf9xfwaj9bphhp-ocaml5.5.2-tar-eio-3.5.0-dev \
  /nix/store/hg5gs1xlhqy8zmai08rsn8pyvs6k2cq7-ocaml5.5.2-docfd-12.3.2 \
  /nix/store/pz6v0ifl17h94j457vcq0vnf2d6rn9vl-ocaml5.5.2-carton-0.7.0-dev \
  /nix/store/5k2x9qkkcmyhz87nnp8zah2g2ffxr68i-ocaml5.5.2-opam-repository-2.6.1-man \
  /nix/store/3v2bnkl96qsdbhkmiz1f9rc3slrdh643-ocaml5.5.2-carton-lwt-0.7.0-man \
  /nix/store/8ydzsvc03anzqcvl8n2zjsyy2gp116xa-ocaml5.5.2-git-3.19.0 \
  /nix/store/f0n6s1zff582wlibwdm7sprgbbq91m4v-ocaml5.5.2-carton-git-0.7.0-doc \
  /nix/store/4phpgkvl21sz9mxxfghj46nsvzgclwgm-ocaml5.5.2-carton-git-0.7.0 \
  /nix/store/d6isa9daga60azdh2p02akm2g955vzsm-ocaml5.5.2-conan-lwt-0.0.7 \
  /nix/store/bzk31gq6j9w8kprb4ahpgjgn8z61s34y-ocaml5.5.2-dune-release-2.2.1-man \
  /nix/store/k0lnvxv4iz8hpjx7ndpiaq2lir5wrh80-ocaml5.5.2-opam-state-2.6.1 \
  /nix/store/bsi3zpzp9sqks488xmfz89i3lm5xra74-ocaml5.5.2-paf-cohttp-0.8.0 \
  /nix/store/xm26043gq0igsqkl76shym0dnpvmqcwz-ocaml5.5.2-docfd-12.3.2-doc \
  /nix/store/rzfb3brq6q5jxf6iv1nj29vdd12qgmgb-ocaml5.5.2-bstr-0.1.3 \
  /nix/store/5mp5wl123qaan0akzgvx5wy4napvqj3k-ocaml5.5.2-bstr-0.1.3-doc \
  /nix/store/fmnpl43w5kq3jdxrwdxcn7ixvjgma2zm-ocaml5.5.2-irmin-git-3.11.0-man \
  /nix/store/c891l8fs0g64j4g8sv9wxlg2pra68f56-ocaml5.5.2-git-paf-3.19.0-doc \
  /nix/store/ih3iwxrx5rg65h0h5pkm16nk78x6sy8s-ocaml5.5.2-irmin-git-3.11.0-doc \
  /nix/store/7l0f0fbyygnaiv6jcfq46lz37fw0f0ji-ocaml5.5.2-plotkicadsch-0.9.0-dev \
  /nix/store/08f3kjr2v8q9yfyp2vrpqpsad6grj7n5-ocaml5.5.2-opam-publish-3.0.1-doc \
  /nix/store/xjqbqznsv3006559j1zjxckbhhpkiy7m-ocaml5.5.2-dune-release-2.2.1 \
  /nix/store/pwwab5ni9dl7fplds8is4ppxd418zcxj-ocaml5.5.2-http-mirage-client-0.0.11-dev \
  /nix/store/ql5ljd21j106plaid93rvhy3bjy8v59l-ocaml5.5.2-tar-unix-3.5.0-dev \
  /nix/store/al0hfxy2x8bbpziazf5b093xn8mq3w7l-ocaml5.5.2-oui-0-unstable-2025-12-02-doc \
  /nix/store/zyhlkx5xprpp5jgvvc1plpsxr4d4cgrb-ocaml5.5.2-opam-publish-3.0.1-dev \
  /nix/store/h02n5whsn70g7d8810si52ph68q3xh8q-ocaml5.5.2-httpcats-0.3.4-dev \
  /nix/store/mba4zpks2f61zq65k4vzkv6knr524gsh-ocaml5.5.2-irmin-mirage-graphql-3.11.0-doc \
  /nix/store/r4cysk49s8s35ilgfyv94nxp9kvyypn8-ocaml5.5.2-irmin-git-3.11.0 \
  /nix/store/1fh94l9r7xr26y5nc8ynxvpwf1q3kk87-ocaml5.5.2-letsencrypt-mirage-2.1.1 \
  /nix/store/3j8pqqwf57y5h67mzj94z3pvi2111dkp-ocaml5.5.2-opam-repository-2.6.1-dev \
  /nix/store/fmvfw1p66bbdd617bhska7rf4a28zpsz-ocaml5.5.2-decompress-1.6.1-man \
  /nix/store/qlhj7nx260wm1q6cf6sx45z38r0zd91f-ocaml5.5.2-imagelib-20221222-doc \
  /nix/store/c5d2p06v069vjhx7ka6lj7f008897048-ocaml5.5.2-carton-0.7.0-doc \
  /nix/store/vk6ax55x31vy9didxg52bw3jrybzgcq7-ocaml5.5.2-h1-1.1.1 \
  /nix/store/bjf6kf5gscxbkv332vwz82mln598cygk-ocaml5.5.2-docfd-12.3.2-dev \
  /nix/store/cdq1glw4pn3cx79g2m5g7q41gbfh587v-ocaml5.5.2-irmin-mirage-graphql-3.11.0 \
  /nix/store/fp8d39qwyl4b2mmxw5dd0qzms70z03an-ocaml5.5.2-decompress-1.6.1-doc \
  /nix/store/hfp0nv5rajsmw4hgshi8yy4b50wbfvbf-ocaml5.5.2-conan-lwt-0.0.7-dev \
  /nix/store/y78qsl06rf2g1d5jwvms6csx2kh8bzv6-ocaml5.5.2-oui-0-unstable-2025-12-02-dev \
  /nix/store/fj53jmx7qyr2vfmagpfm9kjmbrl5lh64-ocaml5.5.2-tar-3.5.0-doc \
  /nix/store/8hg0x2hfq8q8y17ph5wwvibm6617drbq-ocaml5.5.2-irmin-graphql-3.11.0-dev \
  /nix/store/ajrqa0nb99pldmzm9k742kpvb7z682vp-ocaml5.5.2-git-unix-3.19.0-doc \
  /nix/store/qwn73ivzpr9rb0w8nq8vjrvn3bl8y7zd-ocaml5.5.2-git-paf-3.19.0-man \
  /nix/store/w9l08zdxjhl0hsjkmayyz72zpnlcmm4q-ocaml5.5.2-imagelib-20221222-dev \
  /nix/store/hkb50lzh2vnrwrjgq7r97imgh60m6y5f-ocaml5.5.2-carton-git-0.7.0-man \
  /nix/store/w2w92p09fg9np3wh9r8jcl7cs39q4vmi-ocaml5.5.2-tar-3.5.0-man \
  /nix/store/irapzzhz5j6xxcqa623b676ca50mh983-ocaml5.5.2-carton-git-0.7.0-dev \
  /nix/store/dalwv18nisfsqqxhmhhpsr3qa76msan7-ocaml5.5.2-opam-client-2.6.1-man \
  /nix/store/9pphqd2km8zwm95nzn5l6clrrrzb1kcd-ocaml5.5.2-tar-unix-3.5.0-man \
  /nix/store/jxa6as5dggprfkap9xrzmbwgl43hylbk-ocaml5.5.2-git-unix-3.19.0-man \
  /nix/store/p49pwkpad40whv79v4v4557kx1yh6d16-ocaml5.5.2-paf-0.8.0-dev \
  /nix/store/yvrwl4wnpcv8lpda25gxnx63sicfslqn-ocaml5.5.2-paf-cohttp-0.8.0-dev
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h4frcc4zxnq9k4jrwjg9r36h6dgg88sm-ocaml5.5.2-irmin-mirage-graphql-3.11.0-man \
  /nix/store/r1b73bfb11bjnhlsk6pac39dzg1kyfax-ocaml5.5.2-tar-3.5.0-dev \
  /nix/store/ph28zkya8jnz1n7kcb7cp5d8gqi1pyp3-ocaml5.5.2-tar-eio-3.5.0 \
  /nix/store/4nzapac35cwm1xyyrilsmk0y3nw4yp2m-ocaml5.5.2-git-mirage-3.19.0-doc \
  /nix/store/arzz7kcnkmxm1rsg2q8n13am3yml7440-ocaml5.5.2-opam-publish-3.0.1-man \
  /nix/store/d3h1nnfyjcd2nw4sfm3177z5g1nbfvvv-ocaml5.5.2-irmin-mirage-graphql-3.11.0 \
  /nix/store/2g7qms80y48psqbb6mbs0x56rxgzjjnf-ocaml5.5.2-docfd-12.3.2-doc \
  /nix/store/6nglq2lc8kwspjmvb8mb0ql07s8hyp7h-ocaml5.5.2-plotkicadsch-0.9.0-dev \
  /nix/store/lbb2zkd48hia9355jabgggawrkkgryxg-ocaml5.5.2-conan-lwt-0.0.7 \
  /nix/store/zldclms4xl4si2z7nd0in2ayrrhi344s-ocaml5.5.2-irmin-graphql-3.11.0-dev \
  /nix/store/viwavg3c5drpv8f8m93h9q30yi6m0mpr-ocaml5.5.2-irmin-mirage-git-3.11.0-man \
  /nix/store/96ffjad28h6wk5w8j8vvl1my2zyiryg2-ocaml5.5.2-git-paf-3.19.0-doc \
  /nix/store/vm4saq5ksaf7l41jp1isi9wvk0s4y6b4-ocaml5.5.2-opam-state-2.6.1-man \
  /nix/store/j7ki83rxm6miy07g0kxmbkj6whyprdfh-ocaml5.5.2-carton-git-0.7.0 \
  /nix/store/v2gpag4z9sbwsy1bv6gl065jbl0fw35j-ocaml5.5.2-tar-eio-3.5.0-dev \
  /nix/store/i90f4kadaicda1bd1f712pm5mwa9cxn9-ocaml5.5.2-tar-unix-3.5.0-man \
  /nix/store/ggzw2mrk1hv5w3k7ns1rmqwrvk19fwzn-ocaml5.5.2-h1-1.1.1 \
  /nix/store/swsyb7gb57xwyls31rm6y1aps70k8l9m-ocaml5.5.2-opam-repository-2.6.1 \
  /nix/store/y30v3skmsa5kvh0vvcn3pyyq633sgnvv-ocaml5.5.2-conan-lwt-0.0.7-dev \
  /nix/store/bfamxdg3v6zsggk84mh149mpc09mhhj5-ocaml5.5.2-dune-release-2.2.1 \
  /nix/store/asshrz5d98k5jsqzpqnq4w8r2aywjkjh-ocaml5.5.2-git-3.19.0-man \
  /nix/store/v5g7z22gn2410wz38v09x4wsl15xd4i8-ocaml5.5.2-http-mirage-client-0.0.11-man \
  /nix/store/sgjm0kc1j7zv150fy4blryihir0s1pkp-ocaml5.5.2-decompress-1.6.1 \
  /nix/store/gvi4ibkk8jnkd5xvjf4x0jl2hd2csw9j-ocaml5.5.2-git-mirage-3.19.0-dev \
  /nix/store/mc0m3xn5kaswh4xkixsmkjcblznnj9vg-ocaml5.5.2-tar-3.5.0-doc \
  /nix/store/9q52qbklcd3v1y6y3grkbsa1zqjb98id-ocaml5.5.2-plotkicadsch-0.9.0-doc \
  /nix/store/pnfg4nhqhihbigp5wkpf0qb32m36c3fc-ocaml5.5.2-docfd-12.3.2-dev \
  /nix/store/1lyq9mvvmnvdpq5gwd7fdvg4lnjqdz2s-ocaml5.5.2-git-paf-3.19.0-dev \
  /nix/store/cxbiz1gkmivmlbsm4i39yygyg9n4dl5r-ocaml5.5.2-irmin-graphql-3.11.0-doc \
  /nix/store/jayny2jv68f2ar0qpb1i85mqfir449nh-ocaml5.5.2-httpcats-0.3.4-man \
  /nix/store/1qfrd6s6yiwg6fbdabay15689bgg0k3m-ocaml5.5.2-decompress-1.6.1-man \
  /nix/store/imknr8a73sc3j7zkzngvalzqyfacx64x-ocaml5.5.2-http-mirage-client-0.0.11 \
  /nix/store/bz3159msabq0m1797ikcl2kfyr5hllhn-ocaml5.5.2-bstr-0.1.3-man \
  /nix/store/3fqcg7dqj3ldp465xqkhal09aglbwbvw-ocaml5.5.2-tar-3.5.0 \
  /nix/store/4yx36m353i0490s5sl33xmm6wyg2r1ii-ocaml5.5.2-conan-lwt-0.0.7-doc \
  /nix/store/hwi2f58pi0s010rs50iwasa5frdiwzmc-ocaml5.5.2-paf-cohttp-0.8.0-man \
  /nix/store/xpg0rixx5x6dra69dzv6z406m2w2ppxb-ocaml5.5.2-tar-eio-3.5.0-doc \
  /nix/store/9ws2cw383kmmawjicvc2y6wb2hw4sp1b-ocaml5.5.2-opam-publish-3.0.1 \
  /nix/store/drjwc0j4bknsxw0rjikzh2xp53xlw6r7-ocaml5.5.2-carton-0.7.0 \
  /nix/store/5l1c4vnkbc165hx3zc2na17rlb1qr5hy-ocaml5.5.2-carton-lwt-0.7.0-dev \
  /nix/store/dywd9115czwsfh8sxdwg7az490s56lcq-ocaml5.5.2-carton-git-0.7.0-doc \
  /nix/store/zmldqhknh70fm1nfs1rqpiyvib4fa92q-ocaml5.5.2-letsencrypt-mirage-2.1.1-dev \
  /nix/store/20lyrxjisl5wpvyl27mzinhz8wfw4lzm-ocaml5.5.2-satyrographos-0.0.2.13-man \
  /nix/store/2chr2k92n37bx5wzacdp3zy8bxv14gc7-ocaml5.5.2-opam-state-2.6.1 \
  /nix/store/305zf74j5acwa8w2az23iym0mlpn80gm-ocaml5.5.2-paf-0.8.0-doc \
  /nix/store/wgvcwa9qiqpaxqr48fv19500p3rnhzsg-ocaml5.5.2-git-unix-3.19.0-dev \
  /nix/store/z73hczzk8kk3jdawkharmi4lp53cg0lf-ocaml5.5.2-dune-release-2.2.1-man \
  /nix/store/8462z0f7y799gw7rb71vw092r8ydzj2b-ocaml5.5.2-carton-0.7.0-doc \
  /nix/store/xk3awpf3zgxybvp19mzv809x842zr7f1-ocaml5.5.2-irmin-mirage-git-3.11.0 \
  /nix/store/4985y19xy2cbh6arf6gvy1ddk27w6q74-ocaml5.5.2-oui-0-unstable-2025-12-02-man \
  /nix/store/vhn2fz43a3r8fzm69klb9yfl87vsx188-ocaml5.5.2-opam-repository-2.6.1-dev \
  /nix/store/b36wbmskjp3m129iyalfvq23dmv7ap23-ocaml5.5.2-irmin-git-3.11.0-dev \
  /nix/store/x63vwqzlr0975p1nakwd9cjs4gd1dm20-ocaml5.5.2-opam-client-2.6.1-dev \
  /nix/store/is9nczd5s9lba68lrkbjgz1ng4xp41yc-ocaml5.5.2-imagelib-20221222-dev \
  /nix/store/yg83j3bdycl5gyjh2hq96qzp14d1sqqx-ocaml5.5.2-letsencrypt-mirage-2.1.1 \
  /nix/store/qqqnlk6pca7ykf7xy7bjf9czii2lfqwp-ocaml5.5.2-paf-0.8.0-dev \
  /nix/store/ncxa7zacbcxx68f8jfnsidmc5njki9j1-ocaml5.5.2-tar-unix-3.5.0 \
  /nix/store/hp1py6spccq0b4irvxlc8s9rnmk5wcdb-ocaml5.5.2-letsencrypt-mirage-2.1.1-doc \
  /nix/store/r9s6jdv1xpqgcbjxihdqbvargafk9mh6-ocaml5.5.2-carton-lwt-0.7.0-doc \
  /nix/store/67wfpah8cz6pbpdxwzpdgzk65kfn2pdn-ocaml5.5.2-carton-git-0.7.0-dev \
  /nix/store/0ss8flfb7zcyv8v73247d3452c0l0vxh-ocaml5.5.2-irmin-git-3.11.0 \
  /nix/store/i6sq5wch2s27b5m9mcddjg0h4983f0is-ocaml5.5.2-h1-1.1.1-man \
  /nix/store/gwvz764m8f94w4h16a1j173r255mwkx9-ocaml5.5.2-carton-0.7.0-dev \
  /nix/store/r6nasnjmh16vz54acg8d252xqflhs1w0-ocaml5.5.2-git-unix-3.19.0-doc \
  /nix/store/gmwyy7c0n21zc64jjjc0rvsng3rznk8h-ocaml5.5.2-opam-client-2.6.1 \
  /nix/store/9f5rg21c3y7zr0wi8c0r5w29qgyfgd4n-ocaml5.5.2-irmin-git-3.11.0-doc \
  /nix/store/6jl99sli8ndqk5xm2giag3vk1waxlv6j-ocaml5.5.2-git-mirage-3.19.0 \
  /nix/store/1rrdbs2vnhp4rh6fqiwfns7zk8ckgw8k-ocaml5.5.2-opam-repository-2.6.1-doc \
  /nix/store/k688fdx8czvn08s1zz7pahrczjiqsc89-ocaml5.5.2-bstr-0.1.3 \
  /nix/store/d4h1jqh8ymqa1n029wdrinmpklp9knh6-ocaml5.5.2-imagelib-20221222-doc \
  /nix/store/fdhw5wqn60shbj98295wp3s39nrlja6s-ocaml5.5.2-opam-client-2.6.1-doc \
  /nix/store/0qzbalw8i5x9d21y0varbpp8p3bcnb44-ocaml5.5.2-paf-cohttp-0.8.0-dev \
  /nix/store/nm71ncqklyaz31lcf57n28c0yjdm8zc3-ocaml5.5.2-paf-cohttp-0.8.0 \
  /nix/store/scq7vapbv1sjfms6ig9ljw0wly4nyxh4-ocaml5.5.2-git-3.19.0-doc \
  /nix/store/zi1mkklv4cffd39x7b8ygcf6pdvrz2bk-ocaml5.5.2-plotkicadsch-0.9.0 \
  /nix/store/pibmnkj6yh81pwx78av34il12ra05w06-ocaml5.5.2-tar-unix-3.5.0-doc \
  /nix/store/7pl0cwvish6zws3c88wgdmmkd5qg272a-ocaml5.5.2-irmin-mirage-git-3.11.0-doc \
  /nix/store/r6w6827fpbs9rc85plp8rss0s03xa1k8-ocaml5.5.2-opam-state-2.6.1-doc \
  /nix/store/fgxsfsbhny0x73wmspi691rh4c355796-ocaml5.5.2-carton-lwt-0.7.0 \
  /nix/store/v0hnxiqlfd8z9l92nip0kphmkdvcwf3w-ocaml5.5.2-git-paf-3.19.0-man \
  /nix/store/69fy7zhzxyzaizbgk2gbcdp0cpfwvl3s-ocaml5.5.2-decompress-1.6.1-dev \
  /nix/store/2c4w22zfb1x5mzcyrhnwm0zk8pq6rj6b-ocaml5.5.2-bstr-0.1.3-dev \
  /nix/store/wjil0cix1jng4yc4vb3bjy7hgbky01yz-ocaml5.5.2-httpcats-0.3.4-dev \
  /nix/store/p04yn3kcxxk492yllv64bcx3nwrm2h54-ocaml5.5.2-docfd-12.3.2-man \
  /nix/store/7x902l77744kis9nm8v66hm0idf1hnix-ocaml5.5.2-oui-0-unstable-2025-12-02 \
  /nix/store/8jzb05mipsh9klrzigajinzyx8lrxz6x-ocaml5.5.2-http-mirage-client-0.0.11-dev \
  /nix/store/v0d82in2kgx81na7rgv6k56v50fvxgx8-ocaml5.5.2-opam-publish-3.0.1-doc \
  /nix/store/1n0i38128a3x3j4s0jzzc1f6k0xjgjs9-ocaml5.5.2-irmin-mirage-graphql-3.11.0-doc \
  /nix/store/jf6m14j8dwmxzpm60azzjx6xv1r1xba8-ocaml5.5.2-git-mirage-3.19.0-man \
  /nix/store/zhkzx8p4k6l6dnsnf7zksmq1dx1262zi-ocaml5.5.2-tar-unix-3.5.0-dev \
  /nix/store/0iqa39sl11dgdpssk5mrm7nl1ifa552j-ocaml5.5.2-imagelib-20221222 \
  /nix/store/4n7jd26axh37c2xibcmlx4czwc4cwflr-ocaml5.5.2-tar-eio-3.5.0-man \
  /nix/store/miwphc8a3wj9kcmidq0c23fqp43j8m66-ocaml5.5.2-git-3.19.0-dev \
  /nix/store/8vhba21czbhipqb671m9rq4zzkvc7nji-ocaml5.5.2-paf-cohttp-0.8.0-doc \
  /nix/store/6ns9hgfdvp2c3n3yr6d1pplrn9b5fj8r-ocaml5.5.2-conan-lwt-0.0.7-man \
  /nix/store/7h3m3aiy78xwp4m955j3jwa2bp7y4j99-ocaml5.5.2-httpcats-0.3.4-doc \
  /nix/store/yzd8y5dllfrdp8hqiq6j8kdr3hyvs219-ocaml5.5.2-docfd-12.3.2 \
  /nix/store/9s50jf6a12hnf506z3l6ii2wawyiavj3-ocaml5.5.2-bstr-0.1.3-doc \
  /nix/store/8pp8aj50g43akj1m5l6d2157181zxk7k-ocaml5.5.2-decompress-1.6.1-doc \
  /nix/store/cd0dll06yjfq39vdnysryxgn8iyzc4a5-ocaml5.5.2-opam-state-2.6.1-dev \
  /nix/store/mh88bw1v2z3pxhb9f171d9n2m9zabvdg-ocaml5.5.2-irmin-graphql-3.11.0-man \
  /nix/store/wyqzaff3aic0qih5pshkali6c836p2ih-ocaml5.5.2-irmin-mirage-git-3.11.0-dev \
  /nix/store/dlrbj9534v03lzcdh368b1f6601l8b6d-ocaml5.5.2-plotkicadsch-0.9.0-man \
  /nix/store/5r2r4idg13px0iy3q1zlksmaks967gx0-ocaml5.5.2-irmin-mirage-graphql-3.11.0-dev \
  /nix/store/9hxdkkcis1b7lz6zcwc68jwvrfw3w2mg-ocaml5.5.2-tar-3.5.0-man \
  /nix/store/jzjfskz8zj9fya99dmhsbch8vnkchgd9-ocaml5.5.2-opam-publish-3.0.1-dev \
  /nix/store/38dsmsk8acdfn60xmvp7iq0vdmpsp6a5-ocaml5.5.2-http-mirage-client-0.0.11-doc \
  /nix/store/qais3xnk1qaicry3fg3yzdxgc1i82a4h-ocaml5.5.2-git-unix-3.19.0 \
  /nix/store/zr56dnksqjv7j60syzkzb1n0j2rcws77-ocaml5.5.2-carton-0.7.0-man \
  /nix/store/prwnvc9p5lg4spis1aqm974l1hz3mkn7-ocaml5.5.2-oui-0-unstable-2025-12-02-doc \
  /nix/store/cgq594nax39is6vxq8ha33zb6gmaac5p-ocaml5.5.2-h1-1.1.1-dev \
  /nix/store/qngyq060fa3padhk3xli2shxspl2clr0-ocaml5.5.2-dune-release-2.2.1-doc \
  /nix/store/1p86w6hdg3gjmlw7rjq79wbkp74qyx2l-ocaml5.5.2-git-3.19.0 \
  /nix/store/2324a9cjh0c6jv4g517dq0m016g0ifpk-ocaml5.5.2-satyrographos-0.0.2.13-doc \
  /nix/store/n7a63nbzzahmpxfp3qgpg3pjzd85jcf4-ocaml5.5.2-paf-0.8.0-man \
  /nix/store/j1xkdp0qrmd1qymcwd0p0q8m12iiliyh-ocaml5.5.2-carton-git-0.7.0-man \
  /nix/store/dik8r5s7wyblpr2kwdfbc1vy2c1nlglf-ocaml5.5.2-opam-client-2.6.1-man \
  /nix/store/b2xh44684czsz5dw08aj01zkr9x4m8s9-ocaml5.5.2-imagelib-20221222-man \
  /nix/store/b1xsalci880jj6ba7fwr503bds0627xq-ocaml5.5.2-opam-repository-2.6.1-man \
  /nix/store/k63b7cs91bsfvmj284c9czjkm6wrarr0-ocaml5.5.2-satyrographos-0.0.2.13 \
  /nix/store/7fhspw8hhm7yiy3k2b02793lyhbcpasa-ocaml5.5.2-irmin-git-3.11.0-man \
  /nix/store/pnlh6wvi8mxqvm6k8hb2z81jkk1y2a9f-ocaml5.5.2-httpcats-0.3.4 \
  /nix/store/fmlfwk9j8fhzg0fxbnyh2bvg2qmwjln4-ocaml5.5.2-dune-release-2.2.1-dev \
  /nix/store/f8a7h0g4jywyaglv2d051sga3rryw9ci-ocaml5.5.2-paf-0.8.0 \
  /nix/store/nsyxjpywphq8d5ycv5b9xgqwizjysngx-ocaml5.5.2-git-unix-3.19.0-man \
  /nix/store/inwqc7y5adxagsr439g67j7xdy3cklxr-ocaml5.5.2-irmin-graphql-3.11.0 \
  /nix/store/68dbzr6xy7zyf6as22qxg0y09xvlszlr-ocaml5.5.2-h1-1.1.1-doc \
  /nix/store/yw3r8jlb6w894p0km3krvyia646ck8yj-ocaml5.5.2-oui-0-unstable-2025-12-02-dev \
  /nix/store/qb2nwy4bd9rg3n5y9s64si8djqpclcf5-ocaml5.5.2-carton-lwt-0.7.0-man \
  /nix/store/im4av9di4h6v547b2znwp974cdib5idl-ocaml5.5.2-git-paf-3.19.0 \
  /nix/store/3kry8csy0vr7vlmda4yjl9pbzx6fn5r8-ocaml5.5.2-satyrographos-0.0.2.13-dev \
  /nix/store/6m2805n21d6g6fa13k3ji3mh9xb2kccb-ocaml5.5.2-letsencrypt-mirage-2.1.1-man
```
---
### `x86_64-linux`

  :white_check_mark: 35 packages built:

- dune-release (ocamlPackages.dune-release, ocamlPackages_latest.dune-release)
- docfd
- ocamlPackages.bstr (ocamlPackages_latest.bstr)
- ocamlPackages.carton (ocamlPackages_latest.carton)
- ocamlPackages.carton-git (ocamlPackages_latest.carton-git)
- ocamlPackages.carton-lwt (ocamlPackages_latest.carton-lwt)
- ocamlPackages.conan-lwt (ocamlPackages_latest.conan-lwt)
- ocamlPackages.decompress (ocamlPackages_latest.decompress)
- ocamlPackages.git (ocamlPackages_latest.git)
- ocamlPackages.git-mirage (ocamlPackages_latest.git-mirage)
- ocamlPackages.git-paf (ocamlPackages_latest.git-paf)
- ocamlPackages.git-unix (ocamlPackages_latest.git-unix)
- ocamlPackages.h1 (ocamlPackages_latest.h1)
- ocamlPackages.http-mirage-client (ocamlPackages_latest.http-mirage-client)
- ocamlPackages.httpcats (ocamlPackages_latest.httpcats)
- ocamlPackages.imagelib (ocamlPackages_latest.imagelib)
- ocamlPackages.irmin-git (ocamlPackages_latest.irmin-git)
- ocamlPackages.irmin-graphql (ocamlPackages_latest.irmin-graphql)
- ocamlPackages.irmin-mirage-git (ocamlPackages_latest.irmin-mirage-git)
- ocamlPackages.irmin-mirage-graphql (ocamlPackages_latest.irmin-mirage-graphql)
- ocamlPackages.letsencrypt-mirage (ocamlPackages_latest.letsencrypt-mirage)
- ocamlPackages.opam-client (ocamlPackages_latest.opam-client)
- ocamlPackages.opam-repository (ocamlPackages_latest.opam-repository)
- ocamlPackages.opam-state (ocamlPackages_latest.opam-state)
- ocamlPackages.oui (ocamlPackages_latest.oui)
- ocamlPackages.paf (ocamlPackages_latest.paf)
- ocamlPackages.paf-cohttp (ocamlPackages_latest.paf-cohttp)
- dnsvizor
- ocamlPackages.tar (ocamlPackages_latest.tar)
- ocamlPackages.tar-eio (ocamlPackages_latest.tar-eio)
- ocamlPackages.tar-unix (ocamlPackages_latest.tar-unix)
- ocamlPackages.plotkicadsch (ocamlPackages_latest.plotkicadsch)
- opam-publish
- satyrographos
- liquidsoap

---
### `aarch64-linux`

  :white_check_mark: 34 packages built:

- dune-release (ocamlPackages.dune-release, ocamlPackages_latest.dune-release)
- ocamlPackages.bstr (ocamlPackages_latest.bstr)
- ocamlPackages.carton (ocamlPackages_latest.carton)
- ocamlPackages.carton-git (ocamlPackages_latest.carton-git)
- ocamlPackages.carton-lwt (ocamlPackages_latest.carton-lwt)
- ocamlPackages.conan-lwt (ocamlPackages_latest.conan-lwt)
- ocamlPackages.decompress (ocamlPackages_latest.decompress)
- ocamlPackages.git (ocamlPackages_latest.git)
- ocamlPackages.git-mirage (ocamlPackages_latest.git-mirage)
- ocamlPackages.git-paf (ocamlPackages_latest.git-paf)
- ocamlPackages.git-unix (ocamlPackages_latest.git-unix)
- ocamlPackages.h1 (ocamlPackages_latest.h1)
- ocamlPackages.http-mirage-client (ocamlPackages_latest.http-mirage-client)
- ocamlPackages.httpcats (ocamlPackages_latest.httpcats)
- ocamlPackages.imagelib (ocamlPackages_latest.imagelib)
- ocamlPackages.irmin-git (ocamlPackages_latest.irmin-git)
- ocamlPackages.irmin-graphql (ocamlPackages_latest.irmin-graphql)
- ocamlPackages.irmin-mirage-git (ocamlPackages_latest.irmin-mirage-git)
- ocamlPackages.irmin-mirage-graphql (ocamlPackages_latest.irmin-mirage-graphql)
- ocamlPackages.letsencrypt-mirage (ocamlPackages_latest.letsencrypt-mirage)
- ocamlPackages.opam-client (ocamlPackages_latest.opam-client)
- ocamlPackages.opam-repository (ocamlPackages_latest.opam-repository)
- ocamlPackages.opam-state (ocamlPackages_latest.opam-state)
- ocamlPackages.oui (ocamlPackages_latest.oui)
- ocamlPackages.paf (ocamlPackages_latest.paf)
- ocamlPackages.paf-cohttp (ocamlPackages_latest.paf-cohttp)
- ocamlPackages.plotkicadsch (ocamlPackages_latest.plotkicadsch)
- ocamlPackages.tar (ocamlPackages_latest.tar)
- ocamlPackages.tar-eio (ocamlPackages_latest.tar-eio)
- ocamlPackages.tar-unix (ocamlPackages_latest.tar-unix)
- opam-publish
- satyrographos
- docfd
- liquidsoap

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 33 packages built:

- docfd
- dune-release (ocamlPackages.dune-release, ocamlPackages_latest.dune-release)
- ocamlPackages.bstr (ocamlPackages_latest.bstr)
- ocamlPackages.carton (ocamlPackages_latest.carton)
- ocamlPackages.carton-git (ocamlPackages_latest.carton-git)
- ocamlPackages.carton-lwt (ocamlPackages_latest.carton-lwt)
- ocamlPackages.conan-lwt (ocamlPackages_latest.conan-lwt)
- ocamlPackages.decompress (ocamlPackages_latest.decompress)
- ocamlPackages.git (ocamlPackages_latest.git)
- ocamlPackages.git-mirage (ocamlPackages_latest.git-mirage)
- ocamlPackages.git-paf (ocamlPackages_latest.git-paf)
- ocamlPackages.git-unix (ocamlPackages_latest.git-unix)
- ocamlPackages.h1 (ocamlPackages_latest.h1)
- ocamlPackages.http-mirage-client (ocamlPackages_latest.http-mirage-client)
- ocamlPackages.httpcats (ocamlPackages_latest.httpcats)
- ocamlPackages.imagelib (ocamlPackages_latest.imagelib)
- ocamlPackages.irmin-git (ocamlPackages_latest.irmin-git)
- ocamlPackages.irmin-graphql (ocamlPackages_latest.irmin-graphql)
- ocamlPackages.irmin-mirage-git (ocamlPackages_latest.irmin-mirage-git)
- ocamlPackages.irmin-mirage-graphql (ocamlPackages_latest.irmin-mirage-graphql)
- ocamlPackages.letsencrypt-mirage (ocamlPackages_latest.letsencrypt-mirage)
- ocamlPackages.opam-client (ocamlPackages_latest.opam-client)
- ocamlPackages.opam-repository (ocamlPackages_latest.opam-repository)
- ocamlPackages.opam-state (ocamlPackages_latest.opam-state)
- ocamlPackages.oui (ocamlPackages_latest.oui)
- ocamlPackages.paf (ocamlPackages_latest.paf)
- ocamlPackages.paf-cohttp (ocamlPackages_latest.paf-cohttp)
- ocamlPackages.plotkicadsch (ocamlPackages_latest.plotkicadsch)
- ocamlPackages.tar (ocamlPackages_latest.tar)
- ocamlPackages.tar-eio (ocamlPackages_latest.tar-eio)
- ocamlPackages.tar-unix (ocamlPackages_latest.tar-unix)
- opam-publish
- satyrographos
