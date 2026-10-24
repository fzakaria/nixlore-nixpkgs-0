From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.embreex: 4.4.0 -> 4.4.0.post1
Date: Sat, 24 Oct 2026 00:53:17 +0000
Message-ID: <577326.c6377790737@nixpkgs.nixlore.dev>
In-Reply-To: <577326@nixpkgs.nixlore.dev>
References: <577326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577326#issuecomment-6377790737
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577326`
Commit: [`078f0c14ed127c9fbff3e2400ccbe97f91fb742e`](https://github.com/NixOS/nixpkgs/commit/078f0c14ed127c9fbff3e2400ccbe97f91fb742e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/078f0c14ed127c9fbff3e2400ccbe97f91fb742e..pull/577326/head))
Merge: [`9ed73bae20efa3a9c252840687697df71438bd28`](https://github.com/NixOS/nixpkgs/commit/9ed73bae20efa3a9c252840687697df71438bd28)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40033513582/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8gfn46fpghdj799hxah863qhsm4zjh5v-python3.13-alphashape-1.3.1 \
  /nix/store/3mzdwyhg34j754daqs3h9267948pg33q-python3.14-alphashape-1.3.1-dist \
  /nix/store/bq8cysiqhckc535ayw21yi284cvd795w-python3.14-pyrender-0.1.45 \
  /nix/store/n5dak7ip5qdq1jqdx3bnk5p7ygk5r840-python3.13-trimesh-5.1.1-dist \
  /nix/store/j9zzs9wk2p9sx9zi7njm0gppr8323zv8-python3.14-manifold3d-3.5.4-dist \
  /nix/store/6crwpsamsy10h5qny3xq8lbjva9cja7v-python3.13-embreex-4.4.0.post1-dist \
  /nix/store/kqx5yml0ngmr317jiwgazl5ly5v9bb96-python3.13-gdsfactory-9.45.0-dist \
  /nix/store/4ksfnsi6za3ynw7n8lg295idcq54aahd-python3.14-mujoco-mjx-3.16.0-dist \
  /nix/store/ix2wzhnzblm5xvlm4lcli1xwh8hb7pb2-python3.13-mjviser-0.0.14 \
  /nix/store/v4q49pfkzqgj45lcs6wa4yhy9r8nvkz3-python3.14-manifold3d-3.5.4 \
  /nix/store/v6v289pvi0bdng1930c4h4x9gnw70nn8-python3.13-manifold3d-3.5.4 \
  /nix/store/9yd8gqwg19xd5xn6r8rrgdirf0pa221a-python3.13-brax-0.14.2-dist \
  /nix/store/7wnz0b6pjb6d6l4nn3h37g7bj466aqiw-python3.13-emmiai-noether-2026.4.0-dist \
  /nix/store/dny85dfyhy13hm3l1p9wcwwggaa5bmgl-python3.14-emmiai-noether-2026.4.0 \
  /nix/store/065livchfazkzm3wyys0im3lvdm725is-python3.13-gdsfactory-9.45.0 \
  /nix/store/l68k6hz9llcq8z8szih4i2p9wvibx75h-python3.13-fslpy-3.23.0 \
  /nix/store/jj03js5qw5jwr7lwr5v5lhgp0qb15svf-python3.13-trimesh-5.1.1 \
  /nix/store/r0h8qvmaf895m1ivdgdvj852dkg3ms7a-python3.14-embreex-4.4.0.post1-dist \
  /nix/store/m11qfshab00691bg11j2ahlk0zxggha4-python3.14-emmiai-noether-2026.4.0-dist \
  /nix/store/mhn276av2lmzzlj2kriay4w5sb9syv3w-python3.14-evosax-0.3.2 \
  /nix/store/pjqqd7gvv7yg8vb4fq92m5q2mw64j2hf-python3.14-viser-1.1.1-dist \
  /nix/store/mzb17kvip7ml7x1lys57ngpbglm21z79-rayforge-1.11.2 \
  /nix/store/35aymhwi0ql1mdjf94qp4asw2zlcq465-rayforge-1.11.2-dist \
  /nix/store/99z9nnpdjax0brv26rxmrb0pwrh4a9f1-python3.14-fslpy-3.23.0 \
  /nix/store/7s9d7nnbdgmkxqxxy7c8sgl7v4y15a18-python3.13-viser-1.1.1-dist \
  /nix/store/3f6ak9094sj5dgkkgcalkw4kqx4rlx8m-python3.13-pyrender-0.1.45 \
  /nix/store/cy9k5kdd3m8vk966ls5wrr33m9jgzmcf-python3.14-fslpy-3.23.0-dist \
  /nix/store/9knb7wn0pin0n5nipmsl7aga9wlrdwsb-bambuddy-1.2.5.1 \
  /nix/store/lv6y31fl0vjy4wzw6xs9piznc54wxy27-python3.13-yourdfpy-0.0.60-dist \
  /nix/store/cp9p9d0726c3x0i0f7bz2kddiq776ww2-python3.13-brax-0.14.2 \
  /nix/store/x9dmslbaiym5bm283kgqgchhh5x1w53q-python3.14-brax-0.14.2-dist \
  /nix/store/7yqp07azd2v1h695fv7pqcxd870vzf6z-python3.13-mjviser-0.0.14-dist \
  /nix/store/zyhdixpd7qm8cdfg0fdvc2p6sgmpiqsv-python3.14-alphashape-1.3.1 \
  /nix/store/f91ckn0v15rjkvrgvnxymk36xnqdhx11-python3.13-pyrender-0.1.45-dist \
  /nix/store/088zpa06424kd8xjhziiw9njr0hxp535-python3.14-pyrender-0.1.45-dist \
  /nix/store/sh7d95zyr6jpidc5b7qixdp222p6a59s-inkstitch-3.3.0 \
  /nix/store/gq64jk9mch4b7pw85ms4ww7wvin42l88-python3.14-trimesh-5.1.1-dist \
  /nix/store/dg8bf8j9imkywpmf4hfapfrs1b7rv3ng-python3.14-yourdfpy-0.0.60 \
  /nix/store/jbxkw2n5g5c113abx85ndlpdp6c9yasr-python3.13-alphashape-1.3.1-dist \
  /nix/store/cba7vqwfr5jvg9pjijppyks734nl4ks7-python3.13-emmiai-noether-2026.4.0 \
  /nix/store/4mn78kzfpqyv4m3gjary88fl3r05cg8z-python3.14-embreex-4.4.0.post1 \
  /nix/store/hcab4np6aj0nx29cai68q3cqifv5lah9-python3.13-evosax-0.3.2-dist \
  /nix/store/1a5qzia8fwpkvvgvyd4s3y8s8m3l1mwx-python3.13-embreex-4.4.0.post1 \
  /nix/store/an7yynq5ryar43xs21sk9fj85jvvvrlh-python3.14-mjviser-0.0.14 \
  /nix/store/cgq8kswc6rxddb4q07n04gix23xjld5x-python3.13-evosax-0.3.2 \
  /nix/store/sn4zjxhj8n1x62g6iw69g8pl8nylnjd0-python3.14-viser-1.1.1 \
  /nix/store/isfh5cnj09f8gxh8a5a4yckpqaxfvgjd-python3.14-yourdfpy-0.0.60-dist \
  /nix/store/4m8f6rck7lryhx86qi9s5abdjh072ndm-python3.14-brax-0.14.2 \
  /nix/store/qjxr36dd1llj12na6bdw4dgjlgw45jyx-python3.14-mujoco-mjx-3.16.0 \
  /nix/store/sng5cm8bgsw0frxfvy2wgykjb0sv53dj-python3.13-yourdfpy-0.0.60 \
  /nix/store/5qwgbhbapvrzky42qvqf30f9l7m7blby-python3.13-fslpy-3.23.0-dist \
  /nix/store/j0lyc70a108c5bbbrs8rv0zm67nb9zpn-python3.13-viser-1.1.1 \
  /nix/store/rwizla6kzf4384xj579779ncaf26mcfn-python3.13-manifold3d-3.5.4-dist \
  /nix/store/c2w6ikwvfm03pr3q4qj4y3rwlw8k9i02-python3.14-mjviser-0.0.14-dist \
  /nix/store/kiqbn8749cgfbw345rjnmn4qnsnmqcbc-python3.13-mujoco-mjx-3.16.0-dist \
  /nix/store/7jw1ig77f4nj0a33j0flixdva6d3k5xg-python3.14-evosax-0.3.2-dist \
  /nix/store/224agmqixszk87brniz4x2qi8s2rj1ga-python3.14-trimesh-5.1.1 \
  /nix/store/1jpidblj24h6n7i0gsq8ncmmq30wyiqf-python3.13-mujoco-mjx-3.16.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9vxl2mafcrc0a3agc3hqmb64h7vx8m9d-rayforge-1.11.2-dist \
  /nix/store/5ycmc9yx64w10q0d21gylp0m65i93va1-python3.14-embreex-4.4.0.post1 \
  /nix/store/ahh5x2sh5z1fl3r4icarzbxykwgr3wjb-inkstitch-3.3.0 \
  /nix/store/vrn4cqvwa7rkw3159c94xqxy77i17qg7-python3.13-pyrender-0.1.45 \
  /nix/store/4b8zgrlks01plbzrn20c6qkhm2nk2nq4-python3.14-emmiai-noether-2026.4.0-dist \
  /nix/store/9dw43lpk7940k6vj1n1ylbyl3pxqrcwn-python3.13-mujoco-mjx-3.16.0 \
  /nix/store/vr8jjbac9xp5qabc5f6807akvkfnxm7b-python3.14-trimesh-5.1.1-dist \
  /nix/store/7a6pyimnl98abkcbmaq03lvhi9c1snd2-python3.13-viser-1.1.1-dist \
  /nix/store/y2mksqyr9r33d30wkj36viy6gkaszihy-python3.13-fslpy-3.23.0 \
  /nix/store/hivk9bn19jbk6npdqk97gp6fv10b98k4-rayforge-1.11.2 \
  /nix/store/hfn9qwdi41ldr4va7aqzj3fxpbmyg047-python3.14-embreex-4.4.0.post1-dist \
  /nix/store/5rrss8m88s56pbcqlp211n9lk32i3rn8-python3.14-yourdfpy-0.0.60 \
  /nix/store/zfkblw4nzbqy0ymn4sskawnblh0h3l0c-python3.13-mjviser-0.0.14 \
  /nix/store/rsx0bmqikgv7lsvilfx5g9kv3gvcsvf1-python3.14-manifold3d-3.5.4 \
  /nix/store/477pzif8x5kic0ynkx4qz1ad285gy7rj-python3.14-mjviser-0.0.14-dist \
  /nix/store/qn40z23sgjw5r8kcxlrfyxmzya44bsa0-python3.14-brax-0.14.2 \
  /nix/store/0yy59b8n5nif3i9d7chgk99bpfzgfpaz-python3.13-brax-0.14.2-dist \
  /nix/store/zs7bl53bvy2p8fpg1hspm48lsw9nm4lg-python3.13-evosax-0.3.2-dist \
  /nix/store/dkjk8kv8fj85zprbsdai7a2gn9pzxbkj-python3.13-evosax-0.3.2 \
  /nix/store/5956zapmk895n4adbkl6gvjnk9x3mhqd-python3.14-evosax-0.3.2 \
  /nix/store/42ss52m0b2by3mnhvzfmmhlpxm0cq42v-python3.13-pyrender-0.1.45-dist \
  /nix/store/0didl51qhhcgy436w0izk324gmkqjw0g-python3.14-brax-0.14.2-dist \
  /nix/store/n7bklj2x7ny8xjhnv4yafkbjvc84s22x-python3.13-embreex-4.4.0.post1 \
  /nix/store/6q0h4h33xq41iqrk0vhgrs8gd4v925wk-python3.13-fslpy-3.23.0-dist \
  /nix/store/nwa7h2pkwd80dif0znnyzz8qmfyhky0h-python3.13-mjviser-0.0.14-dist \
  /nix/store/37f551vphwzbxh7ryrnf1xd1gqdkh8kh-python3.13-emmiai-noether-2026.4.0-dist \
  /nix/store/nkzzmj1xk80kalah3dlpmppcbs2nj1ji-python3.14-yourdfpy-0.0.60-dist \
  /nix/store/95qhkdnwrnvb39zlz73lsiyk1c5rb1nv-python3.13-manifold3d-3.5.4 \
  /nix/store/isj1g49hm86zb9j43185rg9ipfn69pwa-python3.13-gdsfactory-9.45.0 \
  /nix/store/jn16mxsxhg5h33s3chn2waiichmhhad5-python3.13-mujoco-mjx-3.16.0-dist \
  /nix/store/5k9spflc1lkfwl2412dy23hxxnzb39w1-python3.14-emmiai-noether-2026.4.0 \
  /nix/store/2ri9c4z9ci7iv7y552xw7l3niqg52hqg-python3.14-pyrender-0.1.45 \
  /nix/store/65lps5bf72skj1p0691l06n425m6sas5-python3.14-manifold3d-3.5.4-dist \
  /nix/store/j0m5jcnlz7ca95874c4ggx75w7p2vx4a-python3.14-fslpy-3.23.0-dist \
  /nix/store/z8a86jxxd6d12scpmjfp6cg7nndzfhj7-python3.14-mjviser-0.0.14 \
  /nix/store/55rpw3payvgjf0di713hvkrssnglar37-python3.13-trimesh-5.1.1-dist \
  /nix/store/ma04yx9jki4fs3acib74lar5cdb8cm13-python3.14-pyrender-0.1.45-dist \
  /nix/store/c90lifmbzg78h879l6ny08j4969pgsy1-python3.13-gdsfactory-9.45.0-dist \
  /nix/store/inkx2gyflxll0jgdp59pndj41lsyb455-python3.13-brax-0.14.2 \
  /nix/store/0yvhiph6mkbw22s8r346hdqlrzrk5fxi-python3.13-yourdfpy-0.0.60-dist \
  /nix/store/kya78xadqjqryfxk8g3ylck0jzcx9l7m-python3.14-viser-1.1.1-dist \
  /nix/store/8qwpg9sl0kj2givw8rd4k62gvmpq39lf-python3.13-yourdfpy-0.0.60 \
  /nix/store/6q26f8i1jnxkj4r25q95k9y2xqr8sia1-python3.13-emmiai-noether-2026.4.0 \
  /nix/store/a801jv5aw38lns0ki70zkg3iik7d38by-python3.13-embreex-4.4.0.post1-dist \
  /nix/store/maazq32w1spvdi4mki8g6ma5cldvz8yg-python3.14-trimesh-5.1.1 \
  /nix/store/cc00r1brg54j5awigj75qq639crh08mx-python3.13-manifold3d-3.5.4-dist \
  /nix/store/c9h4vjrwq9afcqdq5nw3ag7acr89g0in-bambuddy-1.2.5.1 \
  /nix/store/ryzyrfa6122dzn9j137ksxqa7fp3zi13-python3.13-viser-1.1.1 \
  /nix/store/5y2qdb3vc807ljxfqx77wm59r52ny4vc-python3.14-mujoco-mjx-3.16.0-dist \
  /nix/store/q0mk5vm6xpkhyia37cfa0jck8xmnlzkg-python3.14-evosax-0.3.2-dist \
  /nix/store/09x697simgwkc4ybg71zz3rv1br171is-python3.13-trimesh-5.1.1 \
  /nix/store/2glyj940x3ajy0ivsjwhpzh8ax7hy8ps-python3.14-fslpy-3.23.0 \
  /nix/store/y0ca9921fryy9y7g52rq8ns7g6m6h5v3-python3.14-viser-1.1.1 \
  /nix/store/hbn29fl8036dws2fg21kxmkzwbg5d6c4-python3.14-mujoco-mjx-3.16.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/akad3899n24pinxx9narf0r6f91x9anp-python3.13-viser-1.1.1 \
  /nix/store/33g4ypb22wkqqrk49bz4i7zivy35n39w-python3.14-trimesh-5.1.1-dist \
  /nix/store/wn330fi9k0pzsxi1aj66r2613fxjkxlb-python3.13-manifold3d-3.5.4 \
  /nix/store/6yfsrm16xd33ji0glcqn6hz2m6zmivvg-python3.13-yourdfpy-0.0.60 \
  /nix/store/lzjzphdb8xifjxsnrj5hmxfmqcfby379-inkstitch-3.3.0 \
  /nix/store/14sfmszc3zfx0vqi9lcc7n2mdsk3dgzv-python3.13-viser-1.1.1-dist \
  /nix/store/s3mmgq42jdii8d7flhvp16s5lw62c4mk-python3.13-embreex-4.4.0.post1-dist \
  /nix/store/h8yn6ff7xmj1jg1pz63qd6w0fdqagmjh-python3.13-manifold3d-3.5.4-dist \
  /nix/store/c1512rjm3vlw8a38n1520li9fzk4c49a-python3.14-viser-1.1.1 \
  /nix/store/rqy179grgrfw1krl8bqfy3y4k2ja2dvs-python3.13-yourdfpy-0.0.60-dist \
  /nix/store/jlapj5j0cjd4m8lnga046i7gnd9pq9hm-python3.14-yourdfpy-0.0.60 \
  /nix/store/ibcnyj6prbl7a1572nqhd021wia0zm18-python3.14-yourdfpy-0.0.60-dist \
  /nix/store/yx8l9dyj01b47yrsrd17j49bxq3slxj7-python3.14-trimesh-5.1.1 \
  /nix/store/05j5waifl32xxbz22y5v7r2b9hc5n34n-python3.14-embreex-4.4.0.post1-dist \
  /nix/store/zbpiy5yq98cj0l6wkwq9hyrslv57yl76-python3.14-manifold3d-3.5.4 \
  /nix/store/kwvc6hlk6a1zh2xz4h0gyfbnpbk2jvw3-python3.14-manifold3d-3.5.4-dist \
  /nix/store/jclbw420dmpvqcws8rf2dw64phjpshkg-python3.14-embreex-4.4.0.post1 \
  /nix/store/d4jn7rhfs8j7d95ra1v2mfjd77125d61-bambuddy-1.2.5.1 \
  /nix/store/zvbryyxwsrpgl0sg6xdqbzir6ybvdily-python3.13-trimesh-5.1.1-dist \
  /nix/store/rjq37psayg4lysv5yy02vs3dy3ykm5ac-python3.13-trimesh-5.1.1 \
  /nix/store/9gi6y1lnrs66sqzmrbivvlzbxsig75q8-python3.14-viser-1.1.1-dist \
  /nix/store/pvf5c70ymgnii8ar9jrnnfj3fsss0hgp-python3.13-embreex-4.4.0.post1
```
---
### `x86_64-linux`

  :white_check_mark: 30 packages built:

- inkscape-extensions.inkstitch
- bambuddy
- python313Packages.embreex
- python313Packages.alphashape
- python313Packages.emmiai-noether
- python313Packages.fslpy
- python313Packages.brax
- python313Packages.evosax
- python313Packages.mjviser
- python313Packages.mujoco-mjx
- python313Packages.manifold3d
- python313Packages.trimesh
- python313Packages.viser
- python313Packages.yourdfpy
- python313Packages.gdsfactory
- python313Packages.pyrender
- python314Packages.embreex
- python314Packages.emmiai-noether
- python314Packages.alphashape
- python314Packages.fslpy
- python314Packages.manifold3d
- python314Packages.brax
- python314Packages.mujoco-mjx
- python314Packages.evosax
- python314Packages.trimesh
- python314Packages.viser
- python314Packages.mjviser
- python314Packages.pyrender
- python314Packages.yourdfpy
- rayforge

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.alphashape
- python314Packages.alphashape

  :white_check_mark: 28 packages built:

- inkscape-extensions.inkstitch
- python313Packages.embreex
- bambuddy
- python313Packages.emmiai-noether
- python313Packages.fslpy
- python313Packages.gdsfactory
- python313Packages.manifold3d
- python313Packages.mjviser
- python313Packages.mujoco-mjx
- python313Packages.brax
- python313Packages.trimesh
- python313Packages.viser
- python313Packages.evosax
- python313Packages.yourdfpy
- python313Packages.pyrender
- python314Packages.embreex
- python314Packages.emmiai-noether
- python314Packages.fslpy
- python314Packages.manifold3d
- python314Packages.mjviser
- python314Packages.mujoco-mjx
- python314Packages.pyrender
- python314Packages.trimesh
- python314Packages.viser
- python314Packages.yourdfpy
- python314Packages.brax
- python314Packages.evosax
- rayforge

---
### `aarch64-darwin` (sandbox = true)

  :x: 7 packages failed to build:

- python313Packages.alphashape
- python313Packages.emmiai-noether
- python313Packages.fslpy
- python313Packages.gdsfactory
- python314Packages.alphashape
- python314Packages.emmiai-noether
- python314Packages.fslpy

  :white_check_mark: 12 packages built:

- bambuddy
- inkscape-extensions.inkstitch
- python313Packages.embreex
- python313Packages.manifold3d
- python313Packages.trimesh
- python313Packages.viser
- python313Packages.yourdfpy
- python314Packages.embreex
- python314Packages.manifold3d
- python314Packages.trimesh
- python314Packages.viser
- python314Packages.yourdfpy
