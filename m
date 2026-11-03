From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avisynthplus: 3.7.5 -> 3.7.6
Date: Tue, 03 Nov 2026 11:19:17 +0000
Message-ID: <581824.c6602442821@nixpkgs.nixlore.dev>
In-Reply-To: <581824@nixpkgs.nixlore.dev>
References: <581824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581824#issuecomment-6602442821
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581824`
Commit: [`ff72b274b7a1e37585819276629c66b6995c0f71`](https://github.com/NixOS/nixpkgs/commit/ff72b274b7a1e37585819276629c66b6995c0f71) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff72b274b7a1e37585819276629c66b6995c0f71..pull/581824/head))
Merge: [`f00d0ad5efaaf5380eb13cabd3a17f5c9b625773`](https://github.com/NixOS/nixpkgs/commit/f00d0ad5efaaf5380eb13cabd3a17f5c9b625773)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41599651529/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nsag04sbm5zw7af6lhc8hdzn550kmnq9-jellyfin-ffmpeg-8.1.3-1-dev \
  /nix/store/ijvzdwgc84d5rragsbyzrvhanwn1wjf3-ffmpeg-full-7.1.5-lib \
  /nix/store/4zwnaxriwdiflb8skdizr69b69rsddj2-ffmpeg-full-7.1.5 \
  /nix/store/hg5l7q3fhsf8w3zq32y2zc560qv1hzg4-escrotum-1.0.1-unstable-2020-12-07-man \
  /nix/store/3vhbm61wh0jiiqz8fywn66m1c1yfascx-python3.13-pyglet-2.1.16-dist \
  /nix/store/pmjm2fbjk1lcy6bswdwjxr3f6fpxaq54-python3.13-manimgl-1.7.2-dist \
  /nix/store/w2wfh9kgnzgrhm3ij86v8skf91i70fs7-ffmpeg-full-8.1.3-doc \
  /nix/store/r1pgqfzhs7qx2zf67kn544dd3f2awyjd-python3.14-moderngl-window-3.1.1-dist \
  /nix/store/dniqv96l4vpmlyhsb10b9kv3jz9y5spj-tone-0.2.5 \
  /nix/store/jp54vcn3gak6lshmh72xv4q5chqffasj-immich-3.3.5 \
  /nix/store/jwfxhmmnj64mn598rrqyhj8alwp99a6r-printrun-2.2.0-dist \
  /nix/store/5y989dla98n0nfc3yr026hf81j2c954s-ffmpeg-full-6.1.6-man \
  /nix/store/lj8lp8yjz82pfxf2q3ywci3cpsh42wla-avisynthplus-3.7.6 \
  /nix/store/gs18z1ryig77p9lf1bgwsx3j7rpajx0w-ffmpeg-full-8.1.3-lib \
  /nix/store/3z7ysgp6ns4c24qjb9nwa5vhcpv9791k-git-sim-0.3.5-dist \
  /nix/store/qzc415yq3bw6vivi430zdrp8bwvdh98g-ffmpeg-full-9.0.2-dev \
  /nix/store/1y9hy5yff2bcqc8y6gh76yhy8k8agihp-python3.13-pytmx-3.32 \
  /nix/store/iidql5ykgh4c2yvm12q5gg2kfzvv2vxj-ffmpeg-full-7.1.5-bin \
  /nix/store/lmnq77rji0jm8lrvbf1c23ws1w0rjbc7-jellyfin-ffmpeg-8.1.3-1-doc \
  /nix/store/bg55ymfqzlj4km7qm54i0f33347pb4sb-python3.13-moderngl-window-3.1.1-dist \
  /nix/store/d1plqy934db0qz4ik7r9hl879csr0bky-python3.14-vmas-1.5.2-dist \
  /nix/store/w14pihqqbsaybbdya2dpik4mmysc9x7f-displaycal-3.9.19-dist \
  /nix/store/5vxjgifbrpjsiivw4mxk47ss5f4pjz67-ffmpeg-full-6.1.6-dev \
  /nix/store/8j1clw9f8cnvqpqkfhfh6hkq1a097h5k-python3.14-pyglet-2.1.16-dist \
  /nix/store/8v5cwj9ij172yxj47icfbsck00pc60hy-ffmpeg-full-9.0.2-data \
  /nix/store/8gkwnkysd7nrkv68fpj6rcy0rxkbw3q8-python3.14-manimgl-1.7.2-dist \
  /nix/store/jav0g6bldg028c1pyv8ck11wbmk81sky-kdenlive-26.08.2-debug \
  /nix/store/v2xm678ad1a318wbhr7gga505vmianj9-python3.14-pyglet-2.1.16 \
  /nix/store/b54z3v4ihgw3l8v3ql2imxni9z05v6jm-imagination-3.6 \
  /nix/store/d864n4hjyzygbj1dr003lbcg09wc9193-jellyfin-ffmpeg-8.1.3-1-lib \
  /nix/store/k4hh8i5dbgcp3sf8n0a0i3s3g7b614r9-peek-1.5.1 \
  /nix/store/8hfxhw123rpypnv86ns0g713winryv8q-escrotum-1.0.1-unstable-2020-12-07-dist \
  /nix/store/wwkiiw1xl3ymd8k9pgdvmnx3kx0awapd-stremio-service-0.1.21 \
  /nix/store/aqkfhh0cgrpmlf2cfnwmn8480jx0i41l-python3.14-vmas-1.5.2 \
  /nix/store/lq5wcvnwpxfvdr57ljf99n87z4p166dq-python3.14-manim-0.22.1 \
  /nix/store/m8w4islafzwn0lbjwng6d6jqwyi38kn9-python3.13-gdsfactory-9.45.0-dist \
  /nix/store/nfk6i9ilg6kq0rhlswvb2hcwgd3n0p2w-jellyfin-ffmpeg-8.1.3-1-man \
  /nix/store/imm14j8crfjwsffc9qg45kna39nr71wf-ffmpeg-full-9.0.2-man \
  /nix/store/r4i6im3zpysa634k2l5zjywx3l0f2754-liquidsoap-2.4.6 \
  /nix/store/apafb5h831fdjzy1khqb9578iwdin6jm-python3.13-pyglet-2.1.16 \
  /nix/store/j8b040sd4j8rsmpkdg5719fi8vqvv3fh-handbrake-1.11.2 \
  /nix/store/lxrf1ifw5gb6rabd3l6ggvk1f11xl6i8-restream-1.5.0 \
  /nix/store/fl107gd7v1aznl16qngnd78167v9qwg5-ffmpeg-full-8.1.3 \
  /nix/store/xa6dngh230jyc0qc317srpsqzqwqh54w-ffmpeg-full-4.4.8-lib \
  /nix/store/axb93m64h1wl5lncn80nlv44pc1vfnrw-ffmpeg-full-6.1.6 \
  /nix/store/2jxhwbhdqhg05fk6hq0nbpfdgy9ap29n-ffmpeg-full-6.1.6-doc \
  /nix/store/ixpwzkm5mnxskh71zqrv3vwlxkfd6p95-tdarr-node-2.87.01 \
  /nix/store/svs551mr6c53kg0xqr6bm5yw65zh0r22-python3.13-pyrender-0.1.45 \
  /nix/store/07wmb5arkvn6n5ik16q9nhlwfirk6hzs-ffmpeg-full-4.4.8-data \
  /nix/store/lq4blwarfim655h915ks0df6ldbxz94y-ffmpeg-full-7.1.5-man \
  /nix/store/ga76853fblc2ll066fwjrxhhdiys1wg4-python3.14-pyrender-0.1.45-dist \
  /nix/store/z806j31d6x6kh52n1hjfy3d918sdrgfj-python3.14-manim-0.22.1-dist \
  /nix/store/9fry3bxkh6g81ra7wnj674qcrniy16xl-jellyfin-12.4 \
  /nix/store/n3q9sp637a4kd0h7330s8kjj17a889si-auto-editor-31.7.2 \
  /nix/store/g5yyhxqvx3bkww2004lxajgalxp2lqsj-midivisualizer-7.3 \
  /nix/store/4y3pvqr4vl3k8h2ckjwcc00skj90b8p5-python3.13-gdsfactory-9.45.0 \
  /nix/store/v2vgx7md7p739mvsfnxc2gg1wh6agqwa-szurubooru-server-2.5-unstable-2026-07-25 \
  /nix/store/mchpxcyvlrx0y3jcs6d5crck4m6908k4-kdenlive-26.08.2 \
  /nix/store/6zakjzd16kankdjchzzi73dfd13kzksy-jellyfin-ffmpeg-8.1.3-1-data \
  /nix/store/wxyxpnp9w7kgryipj4w9dbl8bk5a7p51-python3.13-pytmx-3.32-dist \
  /nix/store/66fgwb9wv1s8hj0q1s0ajcnpbqdgypb5-avisynthplus-3.7.6-dev \
  /nix/store/dg8g7v1h367l1rlvpli57knydm64j1fd-python3.13-pyrender-0.1.45-dist \
  /nix/store/9rq6jyrvhrbvgldypb9bc96bq8jshm17-python3.14-manimgl-1.7.2 \
  /nix/store/b6hr9jmksqkhbdcq2z06zl2jy2kbsn8h-python3.14-pyrender-0.1.45 \
  /nix/store/kpb786r6bkfrk9zzpjibj5a48mg88i0x-python3.13-manimgl-1.7.2 \
  /nix/store/g10ljj4785bxd9askfzdjcw4kar4r363-ffmpeg-full-8.1.3-dev \
  /nix/store/cc4dhfwmvmy514sqxccx73p7rq4kvql3-ffmpeg-full-7.1.5-doc \
  /nix/store/2ypih1x1fixjkawlf57v4bngirw7wy2f-python3.13-manim-0.22.1 \
  /nix/store/b4y4c7y4v0bwc189fkynxq0hbn20cc5p-python3.13-vmas-1.5.2 \
  /nix/store/ziwq4kfhv1195cy4f0q8h1qknw9r4a5j-tdarr-server-2.87.01 \
  /nix/store/a9narr2z96zyshldh6fxa290qw378gnv-python3.14-pytmx-3.32 \
  /nix/store/p68d5i94jcnl9db1iqypd7bk5mvm3c66-jellyfin-ffmpeg-8.1.3-1-bin \
  /nix/store/v3x18lzzwq92wkl0j89qfm7bki7vqm7m-ffmpeg-full-9.0.2-lib \
  /nix/store/h1l0v4kqsj26g7n9ihxq6g1vnzj0l3n9-ffmpeg-full-6.1.6-data \
  /nix/store/57zfvndwn63s8lxach2swwhn4gcjwl2z-python3.14-pytmx-3.32-dist \
  /nix/store/h8cxr397g8fkn128vpbafb428z1igl77-ffmpeg-full-7.1.5-dev \
  /nix/store/h9rpcha1b1a2vhjyr9a2ypwb8asq2sgj-ffmpeg-full-4.4.8-dev \
  /nix/store/gv31nhj815ljj6870ibhsnrryn43b670-git-sim-0.3.5 \
  /nix/store/gg1i0pnjkdrmc82pfznvgmy9gw70grvg-jellyfin-ffmpeg-8.1.3-1 \
  /nix/store/mls3zi70wr6mpqdg9mjr57kxvzfx21f1-kdenlive-26.08.2-devtools \
  /nix/store/0szddy6wybabcn58780z9bbv2nn7nh04-python3.13-manim-0.22.1-dist \
  /nix/store/kfnyzsyxxphgq0j62frsg7kn158ksxnw-ffmpeg-full-9.0.2-bin \
  /nix/store/32vq6v84qdsfhn8fllara3s109gyjadr-wlr-layout-ui-2.2.0-dist \
  /nix/store/43kx0m026pjlj5b7lgj9nhkjg9d2c28y-ffmpeg-full-9.0.2 \
  /nix/store/3h3vdjb6zg4yvmhplwz8ssb9dx2bhn69-kdenlive-26.08.2-dev \
  /nix/store/2bcn875kyjkix93yz7j60yl01pn72nnq-ffmpeg-full-8.1.3-man \
  /nix/store/q89ncrcp7lcrn26w8fx37d1iql0pzf9s-python3.14-manim-0.22.1 \
  /nix/store/yd56gpxr12blw6ny973q1l7zric4hx24-wlr-layout-ui-2.2.0 \
  /nix/store/x83nfz8w1an62pd64wl5giq0r04sy34s-ffmpeg-full-8.1.3-data \
  /nix/store/jzsxj648kgn0c30262qhfr4ri41l5aqg-python3.13-moderngl-window-3.1.1 \
  /nix/store/k2sv7svm3b40np8kh32xizhxkddivsjr-escrotum-1.0.1-unstable-2020-12-07 \
  /nix/store/gksvaq1xn6y0b63wrqr5zbzyrf007z72-python3.14-manim-slides-5.6.0-dist \
  /nix/store/2ac4pzg0cqvl3xmm39il8487fiddq3jb-ffmpeg-full-9.0.2-doc \
  /nix/store/nn4kdggl5rlc6mmc32z5140kgx540hj8-ffmpeg-full-8.1.3-bin \
  /nix/store/w5pi5bd2fr29nvaz7y6617kwrkmhv2q9-printrun-2.2.0 \
  /nix/store/kc96lprkh7dld3g8v2f7vlqwnf1bxcq5-tdarr-2.87.01 \
  /nix/store/8vyxigwyy8l7lsdbm45g5hz9rr89cxh7-ffcast-2.5.1 \
  /nix/store/pzbwx9frmjsmq0i2i8j82kzwp30iryp1-python3.14-manim-slides-5.6.0 \
  /nix/store/grkvgw5k6sxd5wmqlw4yzdrjbrkapcjg-ffmpeg-full-4.4.8 \
  /nix/store/2n6aippacvfsw7j7xfxcxd3pk4nic1ly-python3.14-manim-0.22.1-dist \
  /nix/store/iqzdcz9pjfxvzjp60y3fladn2slfzxyp-python3.14-moderngl-window-3.1.1 \
  /nix/store/knm3gv8mdi9l31gpfyc4amjs1wlrj91b-ffmpeg-full-6.1.6-bin \
  /nix/store/fvgmalp6vagc682c6c91md1nq73glwcd-ffmpeg-full-6.1.6-lib \
  /nix/store/925x6qya6vw8nbf9b1pg3hycgdfcsr2x-giph-1.1.1 \
  /nix/store/0k2hvg6jz2wjjwnrfk1vj6j6nkird2ln-rofi-screenshot-2024-09-27 \
  /nix/store/q58fx8gkabzqhngkgs0cbbz1azpn1rz3-python3.13-vmas-1.5.2-dist \
  /nix/store/9xf6lsp2bppavqyc8g5qzi3g45sw094k-szurubooru-server-2.5-unstable-2026-07-25-dist \
  /nix/store/w83ghh2mand02n189m8m2wyh77mpna7v-ffmpeg-full-7.1.5-data \
  /nix/store/nm5l29al2csai7m3fl3dv136c7ky0p51-ffmpeg-full-4.4.8-bin \
  /nix/store/mxcsmdypvh10px8v04ixaa2v07p3sd6i-displaycal-3.9.19
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p39f4hggb48jw28lgp8ga66441rdxxl5-ffmpeg-full-9.0.2 \
  /nix/store/p0l0c1ymzljviwcxavzgbazac9998qsz-python3.13-manim-0.22.1 \
  /nix/store/byd52iq09ayhypj3wif8j28hwx1m2ni3-python3.14-manim-slides-5.6.0 \
  /nix/store/80bbm9jksj115qr9k9dc3fk4dfl955jp-ffmpeg-full-6.1.6-bin \
  /nix/store/6hpak3makxff96p3frizpdp26rsxqwcr-ffmpeg-full-6.1.6-dev \
  /nix/store/7q4qgjf3sn60a8wwb49wbc9qkjfa0566-python3.13-pytmx-3.32-dist \
  /nix/store/i8n418dqjq5j9n72dxjkpwlaidilk3xr-printrun-2.2.0-dist \
  /nix/store/gvgwhxlsmmfsgfzfgs7aahy6jflx1qqi-tdarr-2.87.01 \
  /nix/store/w1c828c0zfilv4xq36bmcxj1yy0ymlpq-ffmpeg-full-7.1.5-dev \
  /nix/store/8sbaqnk6wpj9i3r6g5r56gb3r6jggjvm-python3.14-manimgl-1.7.2-dist \
  /nix/store/ypsrlfp38bysn0h23rg7viv9kpfyrhgf-szurubooru-server-2.5-unstable-2026-07-25-dist \
  /nix/store/nx355066nsw4syjb4sm4hvjdha999l2v-python3.14-pyglet-2.1.16 \
  /nix/store/la0di6rbcmdi08i787z8ix0l0920zss3-ffmpeg-full-8.1.3-man \
  /nix/store/alxir0f5d1zxpvkn6br1r7mx2358x70r-tone-0.2.5 \
  /nix/store/wa3m51ibj4kn459xlx4z5inxlyf72y9y-avisynthplus-3.7.6 \
  /nix/store/sw9zwx70l3a4xpwynlklrh34v23hvnkd-wlr-layout-ui-2.2.0-dist \
  /nix/store/kml5xq92m6lg3npqki6lxyhpc8jjv26v-ffmpeg-full-4.4.8 \
  /nix/store/kixi2z1bchmsd038hsbckhhzczxiaw0j-printrun-2.2.0 \
  /nix/store/rgbxvpwdarcvc981a9ckbswv0pg9jyn6-ffmpeg-full-7.1.5 \
  /nix/store/gd3gyg7svb21lfpqyb72avi7q8xmqviq-python3.13-manimgl-1.7.2-dist \
  /nix/store/mq04427cg4c3yiwjnnv397y2220qdaxj-ffmpeg-full-9.0.2-man \
  /nix/store/cibplvpdavx6ylgr5cp8h2ir71v88av5-ffmpeg-full-7.1.5-lib \
  /nix/store/px19nxizij1b6f4l5kiy524y9w7a661g-jellyfin-ffmpeg-8.1.3-1-doc \
  /nix/store/pg5jncgl6scvh3xrd7r48xn8dyyr7bz1-ffmpeg-full-8.1.3-doc \
  /nix/store/7pir3wn8zgv1s4zkna4mdv9sdxjka4ni-tdarr-server-2.87.01 \
  /nix/store/b6lax7k6q79g8kwwf2msy5c18f6k841v-ffmpeg-full-8.1.3-lib \
  /nix/store/l4v95hc0yfqj3m3x9vhabjv3q50z5qh7-jellyfin-ffmpeg-8.1.3-1-bin \
  /nix/store/zzgqnrrj3dd7y6h948vbd2h6sss8adfr-python3.13-pyglet-2.1.16-dist \
  /nix/store/szxmgw5i1axh1fgs9qbxwskyac079vrc-displaycal-3.9.19 \
  /nix/store/5cr8i56klsbhqjaxcm2326hcbkyzcwn3-ffmpeg-full-7.1.5-man \
  /nix/store/896pdrix2xha17kfrx5zx53nzdcfsvnw-escrotum-1.0.1-unstable-2020-12-07-man \
  /nix/store/9bv7ck815v53a632s2h61gib8q1fm5vi-ffcast-2.5.1 \
  /nix/store/x4mswdslmfqzzz5bdacvqgpyh5an61j8-ffmpeg-full-8.1.3-bin \
  /nix/store/5c0ll3gddysgwvwyv9y4zs4piawqbf51-ffmpeg-full-4.4.8-lib \
  /nix/store/izq0gg2c824k528mlhgingzyagbxw6m5-ffmpeg-full-9.0.2-bin \
  /nix/store/al2mzhz6y5l1slkdy9jnmkvdhd286hkj-ffmpeg-full-8.1.3-data \
  /nix/store/35zv8j9j2nr9idy81pg11ivjqiaxjxjg-handbrake-1.11.2 \
  /nix/store/7wpdaj5bjwikck8i08405xgjl557gp7s-escrotum-1.0.1-unstable-2020-12-07 \
  /nix/store/ck5dxnabw3z77vgxm1vj8510wybfh436-jellyfin-ffmpeg-8.1.3-1-dev \
  /nix/store/44m0dn4rrhdpfdhdljq1yq6i9y0pmmns-kdenlive-26.08.2-dev \
  /nix/store/v8hg1j68180ln5ffqfq888cnrmvq5ghz-stremio-service-0.1.21 \
  /nix/store/k0vbh6c0c4kgm6y0mdiig77vj07f35al-python3.14-manimgl-1.7.2 \
  /nix/store/sm1m4bj12894b65qjkqmr6qjhal32haa-imagination-3.6 \
  /nix/store/9f3vy6j829k77v31g3zac4fngi4mfica-restream-1.5.0 \
  /nix/store/ypaw1qv0f0z6f2bxzk18ab9n8fgaap47-ffmpeg-full-6.1.6-data \
  /nix/store/3csraf3y99ghk8qc4j70h3gg8czva0rp-liquidsoap-2.4.6 \
  /nix/store/8b4c3m81bxi4cxp45qsyxgx39yzafkn0-python3.13-manim-0.22.1-dist \
  /nix/store/zkwpwm4b67ncjf7i308f6036n74y0nh0-immich-3.3.5 \
  /nix/store/n9gn2qlf5v0rsb5lbcin1s8m0x890837-python3.14-moderngl-window-3.1.1 \
  /nix/store/04lqbw1mg4w43pqnf8fh17acgi1k727b-python3.13-pyglet-2.1.16 \
  /nix/store/7h5xi1qn9shvajlda2yv2fx0igafca49-python3.14-manim-0.22.1 \
  /nix/store/y75b9ciqjij058kcms59hm7s8ya30awl-python3.13-pyrender-0.1.45 \
  /nix/store/xlaia5ik2gw7fkqy7gb9g4iy6p8727y4-python3.13-vmas-1.5.2 \
  /nix/store/zdilfrqh4pszma8fhy1qg5zyp1yr4fjm-kdenlive-26.08.2-devtools \
  /nix/store/r9g0z7krxysbrnsyldwi4n3hah22kim2-python3.14-pyglet-2.1.16-dist \
  /nix/store/fz2839blikkj9vfdfsqnzj3kb95rkhbg-python3.14-vmas-1.5.2-dist \
  /nix/store/vg3dj8j9j6s60smsahjr6ybbpq0jjg9a-displaycal-3.9.19-dist \
  /nix/store/xmcacxr022kg5gx6r30gi9b040shni0s-ffmpeg-full-7.1.5-doc \
  /nix/store/ak59gcm7pb91r0q9iaqnkym3zh5bfr9f-jellyfin-ffmpeg-8.1.3-1 \
  /nix/store/f34r3aq49k758a7lhn3yjmfy01i5jd54-jellyfin-ffmpeg-8.1.3-1-lib \
  /nix/store/sh0mjkmrb6s2q7paby1dv0fp6p2yi682-ffmpeg-full-6.1.6 \
  /nix/store/s481vgfy56bn89lhh7sygapv3mphmsys-ffmpeg-full-6.1.6-lib \
  /nix/store/g0rhhzm1mp9l3pg31528sv5hcrgdysbh-git-sim-0.3.5 \
  /nix/store/17abgfy8qy5n0fxkqaxaw85pyi67299j-python3.14-manim-0.22.1-dist \
  /nix/store/lgnmfk974mrqn6z4a7s3bbw6ijwcn9z3-midivisualizer-7.3 \
  /nix/store/677ws9kj5ghy5wn5z1r84ybjxzfi617w-ffmpeg-full-8.1.3 \
  /nix/store/xa4kfznhawdiwhf8h9hil3m9whw8cj51-python3.13-manimgl-1.7.2 \
  /nix/store/qa0jny8s0rm57qxlvzfakpc0lsfyl23n-python3.14-pytmx-3.32-dist \
  /nix/store/mhj3j9inkqfi8vky0hc6akff39lc6x64-escrotum-1.0.1-unstable-2020-12-07-dist \
  /nix/store/92wlrcva67srg7n0gvqc6apyk5h0z8qs-ffmpeg-full-4.4.8-bin \
  /nix/store/z1493kf8dh4hjv57df70q5lxbc4rnzd6-python3.13-vmas-1.5.2-dist \
  /nix/store/nm6d8ps0asz7njnc142gd0mj2zmq22ja-szurubooru-server-2.5-unstable-2026-07-25 \
  /nix/store/ydip3zw7ak3gj45vv1wkmxli429kfcjr-jellyfin-ffmpeg-8.1.3-1-data \
  /nix/store/grciaksm10c22cb7fxr6wh2q8sckdyfi-python3.14-pyrender-0.1.45 \
  /nix/store/x13072538pi49r245w0nklvznirm9fqj-kdenlive-26.08.2-debug \
  /nix/store/m344ml94lzsz5akkriw6g7mjv061diyz-jellyfin-ffmpeg-8.1.3-1-man \
  /nix/store/6x8hnh1109ri5nz0ynaybcgqn40vwcwx-ffmpeg-full-6.1.6-doc \
  /nix/store/202zlg5xpvb4dijy289vka5y2l4idn3k-ffmpeg-full-4.4.8-data \
  /nix/store/b1l45dqsi3xmdmz7dq6543nbb0bswf70-rofi-screenshot-2024-09-27 \
  /nix/store/mvlfc297vdc27qw1f3r3qz9y1k5ww9sy-ffmpeg-full-8.1.3-dev \
  /nix/store/594y3xgnmbazy79zam4v6wijdyz3aavr-ffmpeg-full-9.0.2-lib \
  /nix/store/2xbs5b3ldw0n0jrpby9gfyx07ldryq9q-auto-editor-31.7.2 \
  /nix/store/q6aksgg5bmvbcb2kxzk4k1i7alhkpf3k-python3.14-manim-slides-5.6.0-dist \
  /nix/store/38x0964yzlx5hadcfzsrb8kbnr5nd864-ffmpeg-full-9.0.2-dev \
  /nix/store/90w9iz8c28gi76436fxw6jdnw7x8d3n3-jellyfin-12.4 \
  /nix/store/jbaghpf0i2picv4rmx7pbxq27kpwdf3j-python3.13-pytmx-3.32 \
  /nix/store/bg9sr4xpb5y5pl57zakmmndy619pzn6q-python3.14-manim-0.22.1 \
  /nix/store/h161qiydljidz9945n8r9l22brm56wx7-python3.13-gdsfactory-9.45.0-dist \
  /nix/store/28vkv91s9fi9pyx5867yjikvx2gamikw-peek-1.5.1 \
  /nix/store/q25bwkzipl49n51vrkyip10dzn1p7hpz-wlr-layout-ui-2.2.0 \
  /nix/store/98x372jl31bcpck8jha2ng48v5m02wn2-git-sim-0.3.5-dist \
  /nix/store/iyb6n5227sjfay5016dgppkz7f6xcw57-ffmpeg-full-9.0.2-doc \
  /nix/store/pxvygm6jvz4wikasvcpr428pq1hzllfs-python3.13-pyrender-0.1.45-dist \
  /nix/store/ciiw1bbax6wvnbqw0fnzd8kaxk1i9m1b-python3.14-vmas-1.5.2 \
  /nix/store/c6lzizqfg4vicmj6ygnbys40pcn6d9r8-ffmpeg-full-9.0.2-data \
  /nix/store/dq7pxb0sb04ydh9vw6piyawddm16vcz9-python3.14-moderngl-window-3.1.1-dist \
  /nix/store/7k66j7lyp9d82n4jmhqgqc6bzzjh2hb3-python3.14-pyrender-0.1.45-dist \
  /nix/store/hy6ldzzpq2p5j4nf3yrfyx13gwiljjza-ffmpeg-full-7.1.5-data \
  /nix/store/vzdannpcpn9zv7hcy6sa3q7hml3i5agz-python3.13-moderngl-window-3.1.1-dist \
  /nix/store/5w5rh7nhq1j925shgs72h1a8aypbjip2-giph-1.1.1 \
  /nix/store/wmhhhlrw117jinwgxmfrbm0hw8wqyfc8-python3.14-pytmx-3.32 \
  /nix/store/m007ijmvyyxn2z8jcd2as2j36hnk2v1d-ffmpeg-full-4.4.8-dev \
  /nix/store/wlrxjhlc248kffzl3nb4f0l5xchc1hfb-avisynthplus-3.7.6-dev \
  /nix/store/kpzq8c0rfhpax4197n5xvais5f07xmah-python3.13-moderngl-window-3.1.1 \
  /nix/store/k8g4pca5qfzfx6i6di8nsh08irv3sb49-python3.13-gdsfactory-9.45.0 \
  /nix/store/vrpg6dfj9ccxrw9k6zv1a3crs4rrcdw6-kdenlive-26.08.2 \
  /nix/store/i0n72asm00yly06abd83jh27qyajl1cp-python3.14-manim-0.22.1-dist \
  /nix/store/lybh14k6z08fy9x5aw17b7346xvx83j6-ffmpeg-full-6.1.6-man \
  /nix/store/vq8hibr0nrz6lmmsq8jvaqipgkambd29-ffmpeg-full-7.1.5-bin \
  /nix/store/a6xzjn1h95ss6dw9h24gz9r8k8p2hkyk-tdarr-node-2.87.01
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9722x1jkgjvjim7xfyqf3pj5cgmpjv9q-ffmpeg-full-4.4.8-dev \
  /nix/store/izn6ybz17p7gszyyh5l9x95zcmp3ayca-ffmpeg-full-8.1.3-data \
  /nix/store/p7v80f232bixx60rm9zk9xa7pqy8mxq9-avisynthplus-3.7.6 \
  /nix/store/3phs45y2pmjbzsqqicgc9w0inxjca63n-ffmpeg-full-8.1.3 \
  /nix/store/nvlhq3zgwbb8jra3p4wjmml9blj790ir-ffmpeg-full-4.4.8-data \
  /nix/store/wjyi1ahilz53j0bxzsji4hyn0mh4hp38-ffmpeg-full-6.1.6-lib \
  /nix/store/ji12cddsk6qabak95hc3jvcq17bssnsm-ffmpeg-full-7.1.5 \
  /nix/store/lkg1vvsyn9py99jiis6hm2qfiak7zjlq-ffmpeg-full-6.1.6 \
  /nix/store/hzwql74b8xcnyzvvav8rpw3r5crnx6cf-ffmpeg-full-8.1.3-doc \
  /nix/store/g8q3bn1ky05wr7ac7r6cbynkhzn4z08z-ffmpeg-full-7.1.5-doc \
  /nix/store/36f0dvjzgjmniil2yh4kcc16mbl2352k-ffmpeg-full-4.4.8 \
  /nix/store/rr782v0v5cwk4n04dxyyghyxhp5jdbbf-ffmpeg-full-8.1.3-dev \
  /nix/store/9zqz6k1v0fcmmm07ig66mz0xkpj6glp5-ffmpeg-full-6.1.6-bin \
  /nix/store/s7h9456mwhsk6h33q0rz9n4343nc1am1-ffmpeg-full-6.1.6-man \
  /nix/store/26fh45rj849rv4nmp0xz1qy9kljymnz3-ffmpeg-full-7.1.5-dev \
  /nix/store/37f4qm9ln3x690758pjkir7maa9r0k9r-ffmpeg-full-7.1.5-data \
  /nix/store/02gmrprz1zadabxhzw15v0f3n9a5phlc-ffmpeg-full-4.4.8-lib \
  /nix/store/w5iqnayw4bds1xfgm7w82fa0dh0sw547-avisynthplus-3.7.6-dev \
  /nix/store/s78985zrjrkvhpq3vx26yrcgz7h2zzx4-ffmpeg-full-4.4.8-bin \
  /nix/store/jbrbkqb1fd441m8k53x2ijnmfay6zna5-ffmpeg-full-6.1.6-dev \
  /nix/store/lkfvars84cabswjdfqwywnngh1d2zc7b-ffmpeg-full-8.1.3-bin \
  /nix/store/imqhsbk1lkqzs2ag1yh0gmmjr6mnn3m4-ffmpeg-full-7.1.5-man \
  /nix/store/gy7ix2linijvk79m1ds4vqlr2d7apjdm-ffmpeg-full-8.1.3-man \
  /nix/store/v33lw9ij57xj6dljkl7f7fznvpyk8fba-ffmpeg-full-7.1.5-bin \
  /nix/store/ry8jfhd0syzxxybbbn6skp9fvcarrn5s-ffmpeg-full-6.1.6-data \
  /nix/store/yn23sgmkkrgmrd6pnz30qv0r8c9iaq7a-ffmpeg-full-6.1.6-doc \
  /nix/store/1hi0nwbgarw5pm47av6a0mhh29b3fqmm-ffmpeg-full-8.1.3-lib \
  /nix/store/8dblcqx6n7qi51zj8vasiq0kyl1b9g86-ffmpeg-full-7.1.5-lib
```
---
### `x86_64-linux`

  :white_check_mark: 48 packages built:

- avisynthplus
- escrotum
- displaycal
- ffmpeg-full (ffmpeg_9-full)
- ffmpeg_4-full
- ffmpeg_6-full
- ffmpeg_7-full
- ffmpeg_8-full
- giph
- ffcast
- handbrake
- imagination
- auto-editor
- immich
- jellyfin-ffmpeg
- git-sim
- jellyfin
- kdePackages.kdenlive
- manim
- midivisualizer
- liquidsoap
- printrun
- peek
- manim-slides
- python313Packages.manim
- python313Packages.moderngl-window
- python313Packages.pyglet
- python313Packages.manimgl
- python313Packages.pytmx
- python313Packages.pyrender
- python314Packages.manim
- python314Packages.manimgl
- python314Packages.moderngl-window
- python314Packages.pyglet
- python314Packages.pyrender
- python314Packages.pytmx
- python313Packages.gdsfactory
- restream
- rofi-screenshot
- stremio-service
- szurubooru.server
- tdarr
- tdarr-node
- tdarr-server
- tone
- wlr-layout-ui
- python314Packages.vmas
- python313Packages.vmas

---
### `aarch64-linux`

  :white_check_mark: 48 packages built:

- avisynthplus
- escrotum
- ffcast
- ffmpeg-full (ffmpeg_9-full)
- ffmpeg_4-full
- displaycal
- ffmpeg_7-full
- ffmpeg_8-full
- giph
- ffmpeg_6-full
- handbrake
- imagination
- auto-editor
- immich
- jellyfin-ffmpeg
- git-sim
- jellyfin
- kdePackages.kdenlive
- manim
- midivisualizer
- peek
- printrun
- manim-slides
- liquidsoap
- python313Packages.manim
- python313Packages.moderngl-window
- python313Packages.pyglet
- python313Packages.manimgl
- python313Packages.pyrender
- python313Packages.gdsfactory
- python313Packages.pytmx
- python314Packages.manim
- python314Packages.moderngl-window
- python314Packages.pyglet
- python314Packages.pyrender
- python314Packages.pytmx
- python314Packages.manimgl
- restream
- rofi-screenshot
- stremio-service
- szurubooru.server
- tdarr
- tdarr-node
- tdarr-server
- tone
- wlr-layout-ui
- python313Packages.vmas
- python314Packages.vmas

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

  :white_check_mark: 5 packages built:

- avisynthplus
- ffmpeg_4-full
- ffmpeg_6-full
- ffmpeg_7-full
- ffmpeg_8-full
