From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.trimesh: 5.2.1 -> 5.2.2
Date: Sun, 29 Nov 2026 06:52:47 +0000
Message-ID: <594840.c7252124779@nixpkgs.nixlore.dev>
In-Reply-To: <594840@nixpkgs.nixlore.dev>
References: <594840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594840#issuecomment-7252124779
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594840`
Commit: [`5359ca8795a405595d796eafced1619c956ed682`](https://github.com/NixOS/nixpkgs/commit/5359ca8795a405595d796eafced1619c956ed682) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5359ca8795a405595d796eafced1619c956ed682..pull/594840/head))
Merge: [`f5491f25f110f684450a88e1f4f56b596d2d1e29`](https://github.com/NixOS/nixpkgs/commit/f5491f25f110f684450a88e1f4f56b596d2d1e29)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46231407580/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x49q933i5zmzsswsxbyq6av5d5xnxxpw-python3.14-yourdfpy-0.0.60 \
  /nix/store/i438br3kqydjyqazzxisv63g4nsy6m2g-python3.14-brax-0.14.2 \
  /nix/store/lwvfhw80v6z7zz4flg1dkp4yaqwf2s6m-python3.13-manifold3d-3.5.5-dist \
  /nix/store/mzf4kf5lacgf330xfi0qcjff6apvl8k1-python3.13-emmiai-noether-2026.4.0 \
  /nix/store/blx7557fv5xirlrdzazdrgpmghfmrmlj-inkstitch-3.3.0 \
  /nix/store/70sgn2jii4r9iv9l1j2zg3ss8gfcy493-python3.13-viser-1.1.1 \
  /nix/store/5y80rciyzadlbpvfbwzx6k3d7xjp9dn7-python3.13-evosax-0.3.2-dist \
  /nix/store/4sw71zkqa8yi921l8q1ivb8j194mfiib-python3.13-mjviser-0.0.14-dist \
  /nix/store/0f663a61jjpxmgjy14n71d1pfa1pa6di-python3.14-yourdfpy-0.0.60-dist \
  /nix/store/3ay8h4hs4qh1bkwpwb1is1s0l35xylmy-python3.14-mujoco-mjx-4.0.1 \
  /nix/store/zyv0s585675vdj244kj58x1vink11rir-python3.13-mujoco-mjx-4.0.1 \
  /nix/store/4myfk4ncjjq4z5nrilhnfp8lvx6svsjf-python3.14-viser-1.1.1 \
  /nix/store/97swrb6rn3pplg7hjhia1hzdccckwjxq-bambuddy-1.3.1 \
  /nix/store/c58bd6j4nnsl590ird0p4wsqzfxbxn47-python3.13-alphashape-1.3.1-dist \
  /nix/store/6gz03lbqy0wvzpb331wvl8yhyn5s6yw9-python3.13-gdsfactory-9.45.0 \
  /nix/store/msansk3bhmnyq486h10gkybvqgaa8sw7-python3.13-gdsfactory-9.45.0-dist \
  /nix/store/x9b8bzgwcgzhba27qjknm607drg71bb4-python3.14-mjviser-0.0.14 \
  /nix/store/2c0p75472449l94vbixam6qhim1mk5hw-python3.14-manifold3d-3.5.5 \
  /nix/store/n3m2fxf5bs1wg9r443iih7r9vlwdr056-python3.14-trimesh-5.2.2-dist \
  /nix/store/r3crdc4bvzl7b6p9h93v1nks9vh152sr-python3.13-trimesh-5.2.2 \
  /nix/store/nm95qlrzwlzj7wq6ff53p5n7ssyfzxf1-python3.14-evosax-0.3.2-dist \
  /nix/store/lwg7s3yrwdz5a79xjk3v296wq3pwzvqi-python3.14-pyrender-0.1.45-dist \
  /nix/store/fx76ip5g3y80p0kvzykrd443kn8ywdnm-python3.14-brax-0.14.2-dist \
  /nix/store/qyn7fhck8x61a00mrz85gbcw2377327d-python3.14-trimesh-5.2.2 \
  /nix/store/8f616mnspdb8ng2xzslinb0nfacgi7gi-python3.13-pyrender-0.1.45-dist \
  /nix/store/rx6h7bpvy74fmy759i6424lycw1xpvac-python3.14-emmiai-noether-2026.4.0-dist \
  /nix/store/im7vsl08q9n85jc0fzlf8cqxbly8iknl-python3.13-fslpy-3.23.0-dist \
  /nix/store/4dnzbq9j9yiljvfmc8b8kx7ixd944xmy-python3.13-fslpy-3.23.0 \
  /nix/store/8j1avpc1jgxshaawksvx1vpspya1i4sn-python3.14-fslpy-3.23.0 \
  /nix/store/a7g91d6bmxvaslg94gkvlrvgjlf41a2i-python3.13-trimesh-5.2.2-dist \
  /nix/store/nxnyddpm04a3rkkld2p555b1cwpk9fwa-python3.13-pyrender-0.1.45 \
  /nix/store/kygmvg1ln5wx9fahhcrancv73rm5x0nq-python3.14-viser-1.1.1-dist \
  /nix/store/lc061g5rnqfn2j9h3zw44myx84k8fwkx-python3.14-alphashape-1.3.1-dist \
  /nix/store/vyg0g7awh1psyfq20xrhvm3ibb42pq63-python3.13-viser-1.1.1-dist \
  /nix/store/vwkx2vlgqwv3r715c38s88j5a1yv5625-python3.13-yourdfpy-0.0.60-dist \
  /nix/store/yg2ph0b7hhhdax69f1qb6345d1577jkg-python3.13-yourdfpy-0.0.60 \
  /nix/store/cy4aavl16rbnbvp8l2f2cg67h9v9qx7w-python3.14-pyrender-0.1.45 \
  /nix/store/lq2fm9wppcadjv9ax5nh1lsqcwaakx5y-python3.13-emmiai-noether-2026.4.0-dist \
  /nix/store/0izyk74jlwvdrlpmwgrh6cjv644hjbyb-python3.14-evosax-0.3.2 \
  /nix/store/ws6jc93nwnzy1jigb3nvjylqj8w9sk7f-python3.14-alphashape-1.3.1 \
  /nix/store/l290pvahhkq89nsh1d9wk8b8bvv6h0zb-python3.13-brax-0.14.2 \
  /nix/store/64y4sc2qbzjcfjac4ppd5pp92d1mvs72-python3.13-brax-0.14.2-dist \
  /nix/store/z54yaa7s7a3jhqh65ns736sns3ndx08d-python3.14-mjviser-0.0.14-dist \
  /nix/store/n7wd44wycln295vgi42j8573ajprpjx4-python3.14-fslpy-3.23.0-dist \
  /nix/store/qxw9phdmpadvnk9a4qcw4xy5bsl3mmdl-python3.13-mujoco-mjx-4.0.1-dist \
  /nix/store/2zkv230ajb2h63sd7xy2qbydn0j41qr9-python3.14-emmiai-noether-2026.4.0 \
  /nix/store/hsrqs7jrdq362mh594xhh447m35r4yj7-python3.13-mjviser-0.0.14 \
  /nix/store/j55d23jgyinjpjpglp5da5jlvy59m1px-python3.13-alphashape-1.3.1 \
  /nix/store/avcqvqcx14nh0jbknx980s6926l3dg1n-python3.13-evosax-0.3.2 \
  /nix/store/s920qnj50v8ig7y6jnf3rrivffz53d58-python3.13-manifold3d-3.5.5 \
  /nix/store/gi2nrrqdalr2zkga1w6hs6a3fzd0iqd0-python3.14-mujoco-mjx-4.0.1-dist \
  /nix/store/aayyn169lxa4jy9gwfhc67cdb7sgl6q3-python3.14-manifold3d-3.5.5-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z5g6k0kf1r16inp70j2j2bmhfiks6k2x-python3.14-pyrender-0.1.45-dist \
  /nix/store/24nlgdw53fr7r0f5k1sdsqhfn1716yc1-python3.13-emmiai-noether-2026.4.0 \
  /nix/store/m5z3pk52svvk90i19x47m8z8l886qc0n-python3.14-yourdfpy-0.0.60-dist \
  /nix/store/2p69jivkssb2g3nqbalhg32c4kbimx4k-python3.13-evosax-0.3.2 \
  /nix/store/3zvy4i1klvrddvlrlws96n5ayhlv0pd0-python3.14-mjviser-0.0.14-dist \
  /nix/store/g7ic1dlilbywmziaq4cxv7bgmix7x4ph-python3.13-brax-0.14.2 \
  /nix/store/44i2kr437c16nr4hbdjmqnrpd7chq4qy-python3.13-manifold3d-3.5.5 \
  /nix/store/05fyp15r1js4d31s2s8g6qyzlrdnnkqm-python3.14-mujoco-mjx-4.0.1 \
  /nix/store/lpnh06qrjkj2xjlj8vix3371dvc89n2y-python3.14-trimesh-5.2.2-dist \
  /nix/store/jj9xb7r239244plqkys9b38pzrwps0q6-python3.13-viser-1.1.1-dist \
  /nix/store/wdb0cc3ksnva3146q5wfr7qc1s7imk66-python3.13-mujoco-mjx-4.0.1 \
  /nix/store/ml46c14cd3px3fja0zi85v55fhqhs0z3-python3.14-pyrender-0.1.45 \
  /nix/store/fc84chd1flxv3028m7p6pbcn9gral01r-python3.13-gdsfactory-9.45.0 \
  /nix/store/ylccw3hl772zkpa2sspash2hsgpx5095-python3.13-evosax-0.3.2-dist \
  /nix/store/lw38mh5g60xmzgnzgjx3mswdy2iris1y-python3.14-brax-0.14.2-dist \
  /nix/store/0v3shk1wvah3y492vi5sf629d4by2r26-python3.14-evosax-0.3.2-dist \
  /nix/store/cpd14pnsb3zasxyfj6qxia9r4bzng0xl-python3.14-yourdfpy-0.0.60 \
  /nix/store/9d6pp7nbrk4s68jx1flq528n3ylbaxnw-inkstitch-3.3.0 \
  /nix/store/7lmmm3m64nvmm3yvczq28m3yl7inmhcr-python3.14-trimesh-5.2.2 \
  /nix/store/p3lpw1jylj91k07wli41nxq590d5jm3p-python3.14-viser-1.1.1 \
  /nix/store/d8jvg3wd5zqqw4bxfrwr3rb6r6q55pbb-python3.14-evosax-0.3.2 \
  /nix/store/6w4z7c3gn3m0fgm7bs4mz409vr8jhin3-python3.14-manifold3d-3.5.5-dist \
  /nix/store/hnb9vqnv94bm9vr2fsv08fa0d93ssx66-python3.14-fslpy-3.23.0-dist \
  /nix/store/z527z2aja5w6n733szmpjs3a7cw5wwqs-python3.13-viser-1.1.1 \
  /nix/store/l8affggkg9h2fxv1nmmsy3jl43y3g4ba-python3.13-mjviser-0.0.14 \
  /nix/store/nh93gn63vaw2nzypkxmkmbscj4xf0gxd-python3.14-mujoco-mjx-4.0.1-dist \
  /nix/store/ww7ix749l3hfhxsq88sl61mznylcv1i8-python3.13-trimesh-5.2.2-dist \
  /nix/store/lwswidzs03wsfj54sfqavk9h2cpd4ans-python3.13-brax-0.14.2-dist \
  /nix/store/3ylkjgcscdz264wbgx06xq4in64wh994-python3.14-fslpy-3.23.0 \
  /nix/store/2qd9za259a2cr5mkbxidgzkb2hjq986f-python3.13-pyrender-0.1.45-dist \
  /nix/store/vs9rhb1a7fb3xgblxd70ym00vg19h0gq-python3.14-viser-1.1.1-dist \
  /nix/store/xg5bbw8cffdvqv7a7a0kbi2lkcsyvph4-python3.13-pyrender-0.1.45 \
  /nix/store/b5k27x7xhdwk76150cb94irfirfkd6hg-python3.13-mjviser-0.0.14-dist \
  /nix/store/mmvhbql49is95m509rs49k803m57nmvl-python3.13-fslpy-3.23.0-dist \
  /nix/store/8mhv6rh7ij4jchyv9y5x8l4gsnlzns79-python3.13-manifold3d-3.5.5-dist \
  /nix/store/gvml5jglma56lmd6h9gzcwwhcwsz1lrj-python3.14-brax-0.14.2 \
  /nix/store/ss92rhbcqd489dlfdgpqgyp1qcr3w13k-python3.13-yourdfpy-0.0.60 \
  /nix/store/l8ga24sykc0469hp67p67dwbh5iw7qfm-python3.13-fslpy-3.23.0 \
  /nix/store/g1zbfb0qq59wpjdfiy5bi3ij3zbn09pn-python3.13-yourdfpy-0.0.60-dist \
  /nix/store/61nhdhl3mmfv2kxrcg74sa5vxiyyklmq-bambuddy-1.3.1 \
  /nix/store/68wm5nw5c5nmg8splj2zy8sxdbjmjs52-python3.13-gdsfactory-9.45.0-dist \
  /nix/store/263zbcxbi8xbpmg6gmfn77q4w5wwbpd0-python3.14-manifold3d-3.5.5 \
  /nix/store/d1w3v9zc3ag325w9llrjcriym979l5ag-python3.13-trimesh-5.2.2 \
  /nix/store/jzh1v0kpqj148ka9727xipm9lapkvjx4-python3.14-emmiai-noether-2026.4.0 \
  /nix/store/gvg8q07imbh0255aj460wflaa7hjd08y-python3.14-mjviser-0.0.14 \
  /nix/store/qnacrzmgjysyknmxgrqrglh9mg2z9hsa-python3.14-emmiai-noether-2026.4.0-dist \
  /nix/store/gx3k3hq565d4x4xxhwc2l9hvhvr89k0p-python3.13-emmiai-noether-2026.4.0-dist \
  /nix/store/xq1yjrj141w7n1sxg4c3jjf2c60sxsjg-python3.13-mujoco-mjx-4.0.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yiv47vmpj8kd9jlspigw0zn1ivfjkbcy-python3.13-viser-1.1.1 \
  /nix/store/jmvca6hs59a8hn7ndzw5xnqv30i4v1jp-python3.14-trimesh-5.2.2-dist \
  /nix/store/kzvqx2s6042v7vdc00cv3crjmnk1fg4l-python3.13-manifold3d-3.5.5 \
  /nix/store/gbanbwiwz69515xq94xq387djas4apnn-python3.13-alphashape-1.3.1-dist \
  /nix/store/86cjrykg71gmmf6yvpb0xi5sxb8l9c4j-python3.13-fslpy-3.23.0-dist \
  /nix/store/2wisbd0q9wi5539w48cidgivxycihkhy-python3.13-yourdfpy-0.0.60 \
  /nix/store/mgcay2vhznycy9xdc8jkj6m3069fxr3k-inkstitch-3.3.0 \
  /nix/store/ccdxxxi81pj1knsavcchxhcapf37yij8-python3.13-emmiai-noether-2026.4.0-dist \
  /nix/store/h2dk0q84aqzbn2aihlrnlsdi3j2dz0sq-python3.13-viser-1.1.1-dist \
  /nix/store/xyrdiy08mzbra05k5n2hgdkhh8mxbvh1-python3.13-gdsfactory-9.45.0-dist \
  /nix/store/cq2ilz0l0gdhl6mivzpfgs36wxgidsqf-python3.14-emmiai-noether-2026.4.0 \
  /nix/store/fjfnwnrh00p2qq9ywvf6pwxv27wfprg1-python3.13-alphashape-1.3.1 \
  /nix/store/mm8piddcnklqwv7j63bizz3ffmpyw1pz-python3.13-emmiai-noether-2026.4.0 \
  /nix/store/hlix4bs707q53qp0wrsc8fxnn1gm5fkl-python3.13-manifold3d-3.5.5-dist \
  /nix/store/9zyjvagadfzrhrah7z35h66qzfqq8qrc-python3.14-fslpy-3.23.0 \
  /nix/store/h9qjcr3i73z3xmzhrz5pq27d57h0xv4h-python3.14-viser-1.1.1 \
  /nix/store/s2dp6iiwbfx2kzxfjgpgi49918fq7kqy-python3.13-yourdfpy-0.0.60-dist \
  /nix/store/16fss9422vbjssmsib2pv09zqw59mrzb-python3.14-yourdfpy-0.0.60 \
  /nix/store/mr54jv2h77y4f3s8hwa5dwbp05lwq8ya-python3.14-yourdfpy-0.0.60-dist \
  /nix/store/0ny37abln5x803bjgdyd5flmnx5dbzb7-python3.14-fslpy-3.23.0-dist \
  /nix/store/l2vsgbbdccr0bcyvv3959r3m0gnmmsy4-python3.14-trimesh-5.2.2 \
  /nix/store/5sn12j02kfq9c3xgyygphczlgrg44gdj-python3.13-gdsfactory-9.45.0 \
  /nix/store/3wyahcw955217gqplmnpwny3rjd94g0x-python3.14-manifold3d-3.5.5 \
  /nix/store/63j451zc2aghyb0k73s6c4x6h4yl2q6f-python3.14-manifold3d-3.5.5-dist \
  /nix/store/5aszigs39srp94jzf1jcxyqjyqqs0mg6-python3.14-alphashape-1.3.1 \
  /nix/store/i46y9vsv898cmknjn39ixjf6lp3d02m6-bambuddy-1.3.1 \
  /nix/store/0ci0ngs1hm2mj2nbl46xaxpzyj0whcid-python3.13-trimesh-5.2.2-dist \
  /nix/store/4b80zmrdmn6s08bs2gjxh477mrxmc1rg-python3.13-trimesh-5.2.2 \
  /nix/store/ggy5766h5dh9s75wajqkpx68sbjh8hlp-python3.14-alphashape-1.3.1-dist \
  /nix/store/2blp63dnmghz7jq5jfq0yjslj14z96fc-python3.14-emmiai-noether-2026.4.0-dist \
  /nix/store/0xfw29x41n60xb6ppp5licvkswxpblq5-python3.14-viser-1.1.1-dist \
  /nix/store/73v4w8ihlx13ni0dd1mgz39l4qjz9shi-python3.13-fslpy-3.23.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- rayforge

  :white_check_mark: 27 packages built:

- python313Packages.alphashape
- inkscape-extensions.inkstitch
- bambuddy
- python313Packages.emmiai-noether
- python313Packages.fslpy
- python313Packages.brax
- python313Packages.manifold3d
- python313Packages.mjviser
- python313Packages.mujoco-mjx
- python313Packages.evosax
- python313Packages.trimesh
- python313Packages.viser
- python313Packages.yourdfpy
- python314Packages.alphashape
- python313Packages.gdsfactory
- python313Packages.pyrender
- python314Packages.emmiai-noether
- python314Packages.fslpy
- python314Packages.manifold3d
- python314Packages.brax
- python314Packages.mujoco-mjx
- python314Packages.mjviser
- python314Packages.trimesh
- python314Packages.viser
- python314Packages.yourdfpy
- python314Packages.pyrender
- python314Packages.evosax

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- python313Packages.alphashape
- python314Packages.alphashape
- rayforge

  :white_check_mark: 25 packages built:

- bambuddy
- inkscape-extensions.inkstitch
- python313Packages.emmiai-noether
- python313Packages.fslpy
- python313Packages.evosax
- python313Packages.manifold3d
- python313Packages.mjviser
- python313Packages.mujoco-mjx
- python313Packages.brax
- python313Packages.trimesh
- python313Packages.viser
- python313Packages.yourdfpy
- python313Packages.gdsfactory
- python313Packages.pyrender
- python314Packages.emmiai-noether
- python314Packages.evosax
- python314Packages.manifold3d
- python314Packages.mjviser
- python314Packages.mujoco-mjx
- python314Packages.pyrender
- python314Packages.trimesh
- python314Packages.viser
- python314Packages.yourdfpy
- python314Packages.brax
- python314Packages.fslpy

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 17 packages built:

- bambuddy
- inkscape-extensions.inkstitch
- python313Packages.alphashape
- python313Packages.emmiai-noether
- python313Packages.fslpy
- python313Packages.gdsfactory
- python313Packages.manifold3d
- python313Packages.trimesh
- python313Packages.viser
- python313Packages.yourdfpy
- python314Packages.alphashape
- python314Packages.emmiai-noether
- python314Packages.fslpy
- python314Packages.manifold3d
- python314Packages.trimesh
- python314Packages.viser
- python314Packages.yourdfpy
