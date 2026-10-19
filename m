From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xeve: 0.7.0 -> 0.7.1
Date: Mon, 19 Oct 2026 12:30:10 +0000
Message-ID: <575857.c6267242862@nixpkgs.nixlore.dev>
In-Reply-To: <575857@nixpkgs.nixlore.dev>
References: <575857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575857#issuecomment-6267242862
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575857`
Commit: [`c2123b02e83da970e1751d39aa508e72060653ec`](https://github.com/NixOS/nixpkgs/commit/c2123b02e83da970e1751d39aa508e72060653ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c2123b02e83da970e1751d39aa508e72060653ec..pull/575857/head))
Merge: [`536167238cccbf76f3bff2ed3637dd8e0ec575c1`](https://github.com/NixOS/nixpkgs/commit/536167238cccbf76f3bff2ed3637dd8e0ec575c1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39230038668/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ls2lxi0y7vr8vq3irwbgrs2bsfvrs7k1-ffmpeg-full-8.1.3-lib \
  /nix/store/g4kxcxmj5b0jqwvifkws56k413fjc6yn-python3.14-pyglet-2.1.16-dist \
  /nix/store/069xmkjlrvyrmrlygpzydadckygjkgf0-python3.14-pyrender-0.1.45 \
  /nix/store/ljz12nv0cq0jkl5r87b315l3qmw8mr5l-ffmpeg-full-8.1.3-man \
  /nix/store/jna4i18vjw4n8zihypnl4gln5r1rc6j5-python3.14-manimgl-1.7.2 \
  /nix/store/9m008db5cw5r7xzb423smk55js8yj6vh-imagination-3.6 \
  /nix/store/ihwzqdssw436823rzpghz53z02163hm5-szurubooru-server-2.5-unstable-2026-07-25-dist \
  /nix/store/fk80npqzjbm9047byarxsmgvqvzc7309-python3.14-pytmx-3.32-dist \
  /nix/store/bfjihfbki2lzll86yh27xyr4sqfjb9kr-python3.14-moderngl-window-3.1.1 \
  /nix/store/9xc8y9r4ab60023rmfyw4jb12mk0ya0q-midivisualizer-7.3 \
  /nix/store/95qpmh98mh4xv5g52bz2m2yhq0vax6pj-python3.14-pytmx-3.32 \
  /nix/store/m9l7rjqb5d8dz1vqbsd25nzk2a2s1ih0-ffmpeg-full-9.0.2-man \
  /nix/store/7ldjagsplpm4md17favmjc9pwlmdifcy-immich-3.3.3 \
  /nix/store/7bnb2s4bl57n4i27c0y18bz5gx68bj6a-python3.13-gdsfactory-9.45.0-dist \
  /nix/store/hdgqkli45pwkcabjsya2yjgjamv1ibg0-ffmpeg-full-7.1.5-data \
  /nix/store/skvw3djyqlmnaal1ylkq7jgvnccjkwhv-displaycal-3.9.19-dist \
  /nix/store/l24kxp56g0ag5kda03angcvjhm0y3qyh-stremio-service-0.1.21 \
  /nix/store/4dczzbpxndgq6qpxy438hhkym166vab8-python3.14-manimgl-1.7.2-dist \
  /nix/store/10zdl27xlb66mspmrhcn28ah24pvq1zz-xeve-0.7.1-lib \
  /nix/store/li1w5a7rxg7jkl5m3gpndan40dk83ka5-ffmpeg-full-8.1.3-dev \
  /nix/store/f6aggc9vgjkc3cwhysyf3vy95s4ds84q-printrun-2.2.0-dist \
  /nix/store/adv529b0fqhynhams6ad9nlwyyhw9rlj-jellyfin-ffmpeg-8.1.3-1-bin \
  /nix/store/3gwgcpjppkn32xvb2hcg4gqz7xxav0sw-python3.13-pyglet-2.1.16 \
  /nix/store/iwch1wg939664kzyz96vrxm58pl7v0z9-ffmpeg-full-7.1.5-man \
  /nix/store/fsp7z6ijb7rj561c4drgvkdx79w9mp0l-python3.13-gdsfactory-9.45.0 \
  /nix/store/b8f43h02cwaw25q27jp2jaj3s0871fpa-jellyfin-ffmpeg-8.1.3-1-doc \
  /nix/store/hy8iqk4v7ich3dm2qxgvixbvir1xy746-peek-1.5.1 \
  /nix/store/gh4nw6vn2r7v137i01accczrm6xsppw0-printrun-2.2.0 \
  /nix/store/dydhn9h7g7d8c878vgm0i59bfc7djiv7-escrotum-1.0.1-unstable-2020-12-07-man \
  /nix/store/sm3804rayi523xh022pgwvjk8c4g9dg4-tone-0.2.5 \
  /nix/store/56i7h4dcc0ygmh6387fh2zzdia35h6vy-python3.13-manimgl-1.7.2 \
  /nix/store/41ym1w5ijl4pzyf5zcq5pgdg2f47gd38-ffmpeg-full-9.0.2-bin \
  /nix/store/das4bch7k5c0jsdzqphkm1bmpify2qz6-ffmpeg-full-9.0.2-doc \
  /nix/store/4dqfxcf409lb45h8sh74q15hahsfzfv7-python3.13-manimgl-1.7.2-dist \
  /nix/store/h5dqhyqfdgdyf3rrgdar03all7ppbbyk-ffmpeg-full-7.1.5 \
  /nix/store/mcw8qwhr0yhi5ff8ckwhxf9a91a6fslf-ffmpeg-full-8.1.3 \
  /nix/store/vg3lgh5g3h63gywk2qkji62sddz4laic-giph-1.1.1 \
  /nix/store/cm07jynxilr15phzbn1nkscj93k0rb6y-jellyfin-12.2 \
  /nix/store/1196vzgrfjj8jpa35r35fli0a45dvh2v-xeve-0.7.1-dev \
  /nix/store/4284rx0mzhnznnmh7sw8hpr42gi8blb9-audiobookshelf-2.37.1 \
  /nix/store/860481kyf2a708qmdjyc6bl9iijm82x2-kdenlive-26.08.2-debug \
  /nix/store/jn9c4lvpc45pgkbiy6j82x7fcl0nprrq-ffmpeg-full-8.1.3-bin \
  /nix/store/cfyiw014wls889avprngjw48r1z9s6kk-kdenlive-26.08.2-dev \
  /nix/store/5f7gf3bvmz75szfk09q6xjpb2ww1prcx-python3.13-pyrender-0.1.45 \
  /nix/store/y72n4s3qd4zxvp6y7cqqp3g9ylfq9qjy-jellyfin-ffmpeg-8.1.3-1-data \
  /nix/store/7w6df11qw1jqahp8y9z4wsh6l9vsg0qq-jellyfin-ffmpeg-8.1.3-1-man \
  /nix/store/z2if7kx2x0qijgkl6hm09m70alwb2l2v-ffmpeg-full-7.1.5-bin \
  /nix/store/m300459wn3x8l39jm8jrvqkmv38x78i6-ffmpeg-full-7.1.5-doc \
  /nix/store/2gh7gyka64d5731fyx6hwxkgy73qzs4x-python3.13-pyglet-2.1.16-dist \
  /nix/store/k8bscafwqqx3gin76wpsfv4bjgilx1qc-rofi-screenshot-2024-09-27 \
  /nix/store/4qvn1f9a4bf4ffhxas5vk36x7ymmgj79-ffmpeg-full-7.1.5-dev \
  /nix/store/285dk69priv61j15gvd0ds2n084w6q0c-python3.13-moderngl-window-3.1.1-dist \
  /nix/store/pacmwpzhy77gbmf00mmh2r4x1131xw74-escrotum-1.0.1-unstable-2020-12-07-dist \
  /nix/store/lfgpzf1k13ckli31dqfins234x3lldqb-kdenlive-26.08.2 \
  /nix/store/h55pf3529732cfb8bk52d15a20bjqjwv-wlr-layout-ui-2.1.0 \
  /nix/store/fk771xaxnv2yqkcsrgp6s72b9ix3l054-python3.14-moderngl-window-3.1.1-dist \
  /nix/store/38pbsbnng1zc9qc2bigvrr7j6jv9mc8b-python3.13-pyrender-0.1.45-dist \
  /nix/store/2pmdjmm4s93v9v0lb95q25x4arbzfyvm-restream-1.5.0 \
  /nix/store/a0shm8cnbl605n3j62saa6zqn7fl1r4p-ffmpeg-full-9.0.2-data \
  /nix/store/wl1bk11ck7599y55wcvlhfr6nk9aisib-python3.14-pyrender-0.1.45-dist \
  /nix/store/1zvjf1aprbk6fvraam9lyw0c2aq9x5nv-szurubooru-server-2.5-unstable-2026-07-25 \
  /nix/store/6m8rvnl1nfj53r9bq7yimqpiiqmx77h4-ffcast-2.5.1 \
  /nix/store/knzdwv6m6h4q2av4h4v1s56c0agphy0d-displaycal-3.9.19 \
  /nix/store/l05pk897kkfiri1j1q8yx8d7jw5v1mcs-python3.13-moderngl-window-3.1.1 \
  /nix/store/1ca2cnnp8q7dfydi2fv59ipspg4a6xrb-liquidsoap-2.4.6 \
  /nix/store/is7fc1gqyw5dpbq1mh77z7zgy5wn5zqd-jellyfin-ffmpeg-8.1.3-1 \
  /nix/store/n3n6ivn5ndz2qspv0pwcy0hbis1090xj-ffmpeg-full-8.1.3-doc \
  /nix/store/n9wdfvygay9mf89qfj5yp24mpwm0dq94-kdenlive-26.08.2-devtools \
  /nix/store/9kdny4w0i4xxhmrb3bsqxhm066qdmrxb-ffmpeg-full-8.1.3-data \
  /nix/store/kw1zzca2fjn1yga1fa5n6x6nv59h9zrm-ffmpeg-full-9.0.2-lib \
  /nix/store/v6yx68kbarzmxac9y796hmqi7g4yi8ig-wlr-layout-ui-2.1.0-dist \
  /nix/store/a5fyl0spp5a3ik6fb7y0nb9z3gqvbzlj-ffmpeg-full-9.0.2-dev \
  /nix/store/9fhzs3r9np9mn4hrslm9alh5rqnxnskv-auto-editor-31.6.0 \
  /nix/store/xwy5734160d62grb3zhrq8skrrqj776c-python3.14-pyglet-2.1.16 \
  /nix/store/n47pmjdbiw2kwgh749py9ygsq7d7wnb4-ffmpeg-full-7.1.5-lib \
  /nix/store/3w5p4mi5fjkmqmavrx3p9s5n0n3iarsy-xeve-0.7.1 \
  /nix/store/nkc5ixdn74qygwh3wl5m9bkm44ck5g5m-ffmpeg-full-9.0.2 \
  /nix/store/80rx2qkyrqh36bq5qcj3zk1q6khclq6s-jellyfin-ffmpeg-8.1.3-1-dev \
  /nix/store/szb7q8g6f2l5xlmhwzi6qxm1brxfw4mn-jellyfin-ffmpeg-8.1.3-1-lib \
  /nix/store/svgrk3imsknya0561k887mr4v56lj6h1-escrotum-1.0.1-unstable-2020-12-07
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v09x0nijmg58x5qraipqwrsb39x0ykkg-giph-1.1.1 \
  /nix/store/zk8382brm3y00ff7mvfd5ikrvbsd54bi-liquidsoap-2.4.6 \
  /nix/store/9nfnyz5ad7x15l1cxl7j4vmcwar6ga7v-python3.14-manimgl-1.7.2 \
  /nix/store/46i5k1zbylyzb89fpadlq0kfr4xswpcx-kdenlive-26.08.2 \
  /nix/store/bb2whqnar01y8aa5x4f8yaxq8d6hhfpv-python3.13-pyrender-0.1.45 \
  /nix/store/alpaxjizr5zkhgp65x0sp704ff5hgxr5-escrotum-1.0.1-unstable-2020-12-07 \
  /nix/store/m9fl9bd14cwa3gr2mwadxilgiy5n3zbg-ffmpeg-full-7.1.5 \
  /nix/store/2hy4hb6a087ygyym6lwh2c1sd8d1h8fq-xeve-0.7.1-lib \
  /nix/store/d9awjyx0wkpgzfcflva86aqsw2wnlpyr-python3.14-pytmx-3.32 \
  /nix/store/j130xb3ysrwxdr64mpcqm2aqyr80s4mg-kdenlive-26.08.2-debug \
  /nix/store/dfxv963gyj51pjzw2krr66ij3is2r182-python3.14-pyglet-2.1.16-dist \
  /nix/store/k3g75k0rhlp69vayprdn9gyzjfv1jv5a-rofi-screenshot-2024-09-27 \
  /nix/store/h73g3b5vbivp3p9adh4g405klj83hm4a-ffmpeg-full-7.1.5-bin \
  /nix/store/2wr3lxz1i7ngmy4jgyd3x8kd0kni7mfr-ffmpeg-full-8.1.3-lib \
  /nix/store/m0a7gay91wjdqzz2dwfkymhglpff84ss-python3.13-manimgl-1.7.2 \
  /nix/store/mah03w73c8gvj71dlhkx6xgicq02y8yq-printrun-2.2.0-dist \
  /nix/store/n392ris1n9qbwgnpkqhp6snn17adxkly-tone-0.2.5 \
  /nix/store/gaxx64a4529byyjm4qnn3p4ryzkbaj9x-imagination-3.6 \
  /nix/store/mbf8bzswi18kbvs4f0svhgx07v286i0i-immich-3.3.3 \
  /nix/store/ifqxcnr096f8zqwp5q4i0zy93n3ikib7-python3.13-moderngl-window-3.1.1-dist \
  /nix/store/s8ln33569nf03d04wn0gll0lvw1aadwk-python3.14-pytmx-3.32-dist \
  /nix/store/qsffcr93mq6cvf2xly3yhllhs8n8zx3c-ffmpeg-full-7.1.5-lib \
  /nix/store/ar6wvi24c6dwymsyk6z2hy4c8apdanbg-ffcast-2.5.1 \
  /nix/store/46pp76dgilmmza9hc4m28xfcbq17nwvm-jellyfin-ffmpeg-8.1.3-1-dev \
  /nix/store/0fhik85367z39czf9z7j5mx2pfbnk82s-python3.14-manimgl-1.7.2-dist \
  /nix/store/dp6majr79yp71f8y5hl8m61cqszgghir-ffmpeg-full-9.0.2-lib \
  /nix/store/vpwh4x0hxi5bagfisg3z9lr5hciw1lk0-xeve-0.7.1-dev \
  /nix/store/hj2hpsp5m7n5xdv2risqfsq4qi70rgqj-python3.13-pyglet-2.1.16 \
  /nix/store/avc3fhq3z2b7nd606qn5748hmkidzwkj-ffmpeg-full-9.0.2-data \
  /nix/store/fdicgng91lgclrxjxpa5vpy10f2riwbv-displaycal-3.9.19 \
  /nix/store/v1ydp9zqzfbjyn2v3b18zwfyvqnjnhj6-peek-1.5.1 \
  /nix/store/65jvajd33aglpsky472ls0jvzag0yn7v-ffmpeg-full-9.0.2 \
  /nix/store/bsvvahiak3d2wwbaq1c1wvy54y75smsj-ffmpeg-full-8.1.3 \
  /nix/store/mmdyw445xwh8dbdj55jc8n57942z4rkb-ffmpeg-full-8.1.3-bin \
  /nix/store/6jp0893x7m9czn04p9cmn25s9kdahf2i-auto-editor-31.6.0 \
  /nix/store/lsxn0fzvmhqvcqair2wswha16sb27bbk-szurubooru-server-2.5-unstable-2026-07-25 \
  /nix/store/jc689rxfap7ncs22z7n2v8vlpxjh5h65-python3.13-pyrender-0.1.45-dist \
  /nix/store/iybn9wq9cihij5ak7h4y9h1sd6mjr3y1-jellyfin-12.2 \
  /nix/store/nf5xgxi1ipbq1ayqxrbq58afywsjxb0z-ffmpeg-full-9.0.2-doc \
  /nix/store/fafhyp3fngm6dca8glsmb9lbjszk0bhz-ffmpeg-full-7.1.5-data \
  /nix/store/9b9fjhz6388h6m9am3zvi7xj2ndvvl46-kdenlive-26.08.2-dev \
  /nix/store/h4j8xavf5rq1k3c8nvs2q133dbi2mkcj-ffmpeg-full-7.1.5-man \
  /nix/store/wps4pdsh8k5qnblyznsyc4ylinrx0jpm-python3.14-moderngl-window-3.1.1-dist \
  /nix/store/m8c27df3pgrpbfydf44fq7f118yb4002-jellyfin-ffmpeg-8.1.3-1-doc \
  /nix/store/qv0l29iigb75qvhbkgf21v3j4dsrj8j3-printrun-2.2.0 \
  /nix/store/ksy6ri8lsvp10jj4glxharvisac4qvmy-python3.13-manimgl-1.7.2-dist \
  /nix/store/as1w7h2bkihgqghn2iff9i4b6mcxbq0j-kdenlive-26.08.2-devtools \
  /nix/store/ybdpk06zxb53a1b29xd1rdcni80403rx-ffmpeg-full-7.1.5-doc \
  /nix/store/9xngkrp3s6vxcbincbxw5wlqxpb3k4fp-ffmpeg-full-9.0.2-dev \
  /nix/store/q6kqvs29alk7ksv1xf9mdih2asmkd05x-jellyfin-ffmpeg-8.1.3-1-bin \
  /nix/store/4247a2bx0pbhc7qsfnyb7278ffx12l63-audiobookshelf-2.37.1 \
  /nix/store/5kyskqram0c6c8hq0mvb2lkl4lsh17i2-python3.13-gdsfactory-9.45.0 \
  /nix/store/7fw9dzh5wk8a1mqfj9zp0mng306gkgdy-python3.13-pyglet-2.1.16-dist \
  /nix/store/yrl8110cirs9zas79xyy399y4b93jfa8-ffmpeg-full-7.1.5-dev \
  /nix/store/d825lpz863ljciqah413wrgh51v3hkaj-python3.13-moderngl-window-3.1.1 \
  /nix/store/5l5dbj6pqyfbyq27d2p0kmg0hxlbxlm4-jellyfin-ffmpeg-8.1.3-1-man \
  /nix/store/9rlrkyqq45y5hfpyhvggfqbf9svy21gv-szurubooru-server-2.5-unstable-2026-07-25-dist \
  /nix/store/g06d3k9hmsq772pwcj523x25dv2lwgv3-xeve-0.7.1 \
  /nix/store/saxr63rn11g1cpqp01v1zxphhv18jjbn-python3.14-pyrender-0.1.45 \
  /nix/store/7f3yxjqh5y6sqdfbvwjsf21g924hfag0-wlr-layout-ui-2.1.0-dist \
  /nix/store/ilw01637w9j6nsrf7rf7czvvar0g88g7-python3.14-moderngl-window-3.1.1 \
  /nix/store/gc826pw1qxq3qxl9vcw8hx79ddz2859f-ffmpeg-full-8.1.3-data \
  /nix/store/3qssby3q2sii8pkkqpmvssd95h7xzc21-escrotum-1.0.1-unstable-2020-12-07-man \
  /nix/store/79r1nndsmraaff97crv81zxxvvz4k2jz-jellyfin-ffmpeg-8.1.3-1 \
  /nix/store/1p3k2490dwcnzzxynhdaka2jjg9waaj6-python3.14-pyrender-0.1.45-dist \
  /nix/store/w4d7a5m6n0dw61gfxp47ir183mcvczdq-displaycal-3.9.19-dist \
  /nix/store/0zjw2jy0cprkxflxmz60v4v68grghzk3-jellyfin-ffmpeg-8.1.3-1-data \
  /nix/store/gaa65sdh28yqxhqxx1163pdkbmnqnis0-ffmpeg-full-9.0.2-man \
  /nix/store/s9jb7g2zhyaqy9c9m2s1hx5f7yrc8pyb-python3.13-gdsfactory-9.45.0-dist \
  /nix/store/kgj9ikq8nc8kk503fr6q6rqvyzfq58v0-python3.14-pyglet-2.1.16 \
  /nix/store/7rr5j8n56b88q6iyj9sq4wi24wpkpxkg-ffmpeg-full-8.1.3-dev \
  /nix/store/xs10nakbz6f1dhy2v8kvgdc8pcwgdd4n-midivisualizer-7.3 \
  /nix/store/9adpfrpka4kzjyv132magq7sxrkmdvkm-wlr-layout-ui-2.1.0 \
  /nix/store/2kbhg3qr6m4hc3j7pi1wjc4hmch0kpqh-stremio-service-0.1.21 \
  /nix/store/09577871nn937i759rgcph6j96g8z995-restream-1.5.0 \
  /nix/store/pgq4fnbj3dslqi7wn8g4v39l5mb494bl-jellyfin-ffmpeg-8.1.3-1-lib \
  /nix/store/v0i7jyg0ry6lyg1011w5vlpa9cc6mihg-ffmpeg-full-8.1.3-doc \
  /nix/store/xnn0788h858gaaky2k65fv1adaq031jx-ffmpeg-full-9.0.2-bin \
  /nix/store/x102zfwq0dmy7l73c2xc2gjmn28mpcxw-ffmpeg-full-8.1.3-man \
  /nix/store/4jpl73mvfr57n9amag559adhcapq2fcf-escrotum-1.0.1-unstable-2020-12-07-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/36jp0qn4q1cizc1wg95csmkkb8iqkb3i-xeve-0.7.1 \
  /nix/store/0396zq74yqf8knh3c40kxjh5g6fpbdl7-ffmpeg-full-8.1.3-data \
  /nix/store/p3650jfaq15rly85hbq0sp1f0wzffq8w-ffmpeg-full-8.1.3 \
  /nix/store/hd600rmd8h4ssm5d72gr9nd1cdn8pfb9-ffmpeg-full-7.1.5 \
  /nix/store/p8f9h3w2rsd4d7m3y9pblj3wm76n1h50-ffmpeg-full-8.1.3-doc \
  /nix/store/1f97vhi5bsqsackjyd84174dy7m3aq84-ffmpeg-full-7.1.5-doc \
  /nix/store/4klz0nxfpb51jfrhr39k2gvax8695aca-ffmpeg-full-8.1.3-dev \
  /nix/store/wf74d3xjmzakfxr1mcgbjlzdv7nypm26-ffmpeg-full-7.1.5-dev \
  /nix/store/r27w3iv8sw6hs6rcz88kk0knky2zfabf-xeve-0.7.1-lib \
  /nix/store/c7zh626rlcx1drs1q8frrjgri2247ihn-ffmpeg-full-7.1.5-data \
  /nix/store/3aq7mkmmm8phssambh5i73rl1hwk61dn-ffmpeg-full-8.1.3-bin \
  /nix/store/gzciz2jbn0sxch6xj3ypdk88n2xy0l8d-ffmpeg-full-7.1.5-man \
  /nix/store/yck3vbis6aws1a1n8060ra53k1lz4q5m-ffmpeg-full-8.1.3-man \
  /nix/store/k99cip6a2a03k4hhraj6i7gn1mpdr30n-ffmpeg-full-7.1.5-bin \
  /nix/store/zlkf08s2s6fd94avkd3lrkraj2s90mjw-ffmpeg-full-8.1.3-lib \
  /nix/store/rznbg9jbwv0g0h7vr6h0p1ffpa30idxc-ffmpeg-full-7.1.5-lib \
  /nix/store/0xl9xbggg0xgcdf713vvr82jhagnd0g6-xeve-0.7.1-dev
```
---
### `x86_64-linux`

  :x: 12 packages failed to build:

- handbrake
- git-sim
- manim
- manim-slides
- python313Packages.manim
- python313Packages.pytmx
- python314Packages.manim
- tdarr
- tdarr-node
- tdarr-server
- python313Packages.vmas
- python314Packages.vmas

  :white_check_mark: 35 packages built:

- displaycal
- escrotum
- ffcast
- ffmpeg-full (ffmpeg_9-full)
- audiobookshelf
- ffmpeg_8-full
- ffmpeg_7-full
- giph
- imagination
- auto-editor
- jellyfin-ffmpeg
- immich
- jellyfin
- kdePackages.kdenlive
- midivisualizer
- peek
- printrun
- liquidsoap
- python313Packages.moderngl-window
- python313Packages.pyglet
- python313Packages.pyrender
- python313Packages.gdsfactory
- python313Packages.manimgl
- python314Packages.moderngl-window
- python314Packages.pyglet
- python314Packages.manimgl
- python314Packages.pytmx
- python314Packages.pyrender
- restream
- rofi-screenshot
- stremio-service
- szurubooru.server
- tone
- wlr-layout-ui
- xeve

---
### `aarch64-linux`

  :x: 12 packages failed to build:

- handbrake
- git-sim
- manim
- manim-slides
- python313Packages.manim
- python313Packages.pytmx
- python314Packages.manim
- tdarr
- tdarr-node
- tdarr-server
- python313Packages.vmas
- python314Packages.vmas

  :white_check_mark: 35 packages built:

- displaycal
- audiobookshelf
- escrotum
- ffmpeg-full (ffmpeg_9-full)
- ffmpeg_7-full
- ffmpeg_8-full
- ffcast
- giph
- imagination
- immich
- auto-editor
- jellyfin-ffmpeg
- jellyfin
- midivisualizer
- peek
- printrun
- kdePackages.kdenlive
- liquidsoap
- python313Packages.moderngl-window
- python313Packages.pyglet
- python313Packages.manimgl
- python313Packages.pyrender
- python314Packages.manimgl
- python314Packages.moderngl-window
- python314Packages.pyglet
- python314Packages.pyrender
- python313Packages.gdsfactory
- python314Packages.pytmx
- restream
- rofi-screenshot
- stremio-service
- szurubooru.server
- tone
- wlr-layout-ui
- xeve

---
### `aarch64-darwin` (sandbox = true)

  :x: 26 packages failed to build:

- auto-editor
- ffmpeg-full (ffmpeg_9-full)
- git-sim
- jellyfin
- jellyfin-ffmpeg
- manim
- manim-slides
- printrun
- python313Packages.gdsfactory
- python313Packages.manim
- python313Packages.manimgl
- python313Packages.moderngl-window
- python313Packages.pyglet
- python313Packages.pytmx
- python314Packages.manim
- python314Packages.manimgl
- python314Packages.moderngl-window
- python314Packages.pyglet
- python314Packages.pytmx
- restream
- stremio-service
- szurubooru.server
- tdarr
- tdarr-node
- tdarr-server
- tone

  :white_check_mark: 3 packages built:

- ffmpeg_7-full
- ffmpeg_8-full
- xeve
