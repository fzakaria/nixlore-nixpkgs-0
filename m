From: "Amronos" <Amronos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.colcon: 0.19.0 -> 0.20.1
Date: Sun, 08 Mar 2026 17:37:47 +0000
Message-ID: <497963.c4019633760@nixpkgs.nixlore.dev>
In-Reply-To: <497963@nixpkgs.nixlore.dev>
References: <497963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497963#issuecomment-4019633760
X-GitHub-Login: Amronos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 497963`
Commit: [`6daefb8c616a2c2a13671928d4f8e0508c359816`](https://github.com/NixOS/nixpkgs/commit/6daefb8c616a2c2a13671928d4f8e0508c359816) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6daefb8c616a2c2a13671928d4f8e0508c359816..pull/497963/head))
Merge: [`88e50de3be0cbbc27eb1f516c42b69f7a65897d0`](https://github.com/NixOS/nixpkgs/commit/88e50de3be0cbbc27eb1f516c42b69f7a65897d0)

Logs: https://github.com/Amronos/nixpkgs-review-gha/actions/runs/22826054386

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497963-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/6smfmfpkbhgzvs2mkncay08z66rqq8j0-python3.13-colcon-core-0.20.1 \
  /nix/store/kd7aivqdqacwinwi9r7sambc9998z85h-python3.13-colcon-core-0.20.1-dist \
  /nix/store/zh8s782455ph6gy3a4nqy74w4fzpbpym-python3.13-colcon-argcomplete-0.3.3 \
  /nix/store/g8632w420c8vanzv20yja11gp22njm8c-python3.13-colcon-argcomplete-0.3.3-dist \
  /nix/store/i8yliw847824n1yvki9j7zf84xrinnl0-python3.13-colcon-cd-0.2.1 \
  /nix/store/0pdr9fagr2gfn15l5s4r9kfdmdp9rvh4-python3.13-colcon-cd-0.2.1-dist \
  /nix/store/bwd7xvvb5bgrrvy5698c8540mlszl7w9-python3.13-colcon-coveragepy-result-0.0.8 \
  /nix/store/pgadhchw2zvf7cbz3l2y5g6flr0qfmap-python3.13-colcon-coveragepy-result-0.0.8-dist \
  /nix/store/kvr0ydrk0rv9s6h5mh573cpl3n9b9ic7-python3.13-colcon-defaults-0.2.9 \
  /nix/store/681qg55ljb2hzy52cj4i134wy38g03c9-python3.13-colcon-defaults-0.2.9-dist \
  /nix/store/kfsjm2pswyd3cnnx83ff1pjz6r5wzij4-python3.13-colcon-devtools-0.3.0 \
  /nix/store/m1pz6cfms7ykc4rczjdk4ccg9l360hza-python3.13-colcon-devtools-0.3.0-dist \
  /nix/store/4dds7yci1dw8dx5m5fn6j1c2xs7xy3k5-python3.13-colcon-hardware-acceleration-0.8.0 \
  /nix/store/mbvlm86i2ys7mv3xj7bm343mbp4zay90-python3.13-colcon-hardware-acceleration-0.8.0-dist \
  /nix/store/1ww2d4fg1jgids85qd36inh2lf2psr65-python3.13-colcon-installed-package-information-0.2.1 \
  /nix/store/1jiwjixgrmxqvin0j3wg0fr56nh41spc-python3.13-colcon-installed-package-information-0.2.1-dist \
  /nix/store/7h17pzsymvk312nn7wyvqhlsh4gqzydk-python3.13-colcon-library-path-0.2.1 \
  /nix/store/nbb6grjcrlqkgiqr32lx3i228yir04vk-python3.13-colcon-library-path-0.2.1-dist \
  /nix/store/2bl1rm5bf1d3pj5yvj8dlbprhcymas12-python3.13-colcon-metadata-0.2.5 \
  /nix/store/30zn8sg75z7scfq5la9h0809lanqwid7-python3.13-colcon-metadata-0.2.5-dist \
  /nix/store/k66nj5y3l4j52j179g9vhza22nll88lc-python3.13-colcon-mixin-0.2.3 \
  /nix/store/qscida9fdx7pdj7xs0hdpddwd41sy0lw-python3.13-colcon-mixin-0.2.3-dist \
  /nix/store/wkaynd2d7yh0mva5avch0wb21wm5s15k-python3.13-colcon-notification-0.3.0 \
  /nix/store/ilgm6322c27qa4w8hka62wh02k22y8xw-python3.13-colcon-notification-0.3.0-dist \
  /nix/store/0ysfj0bnr1371msmamcyf2r5qi72li3n-python3.13-colcon-output-0.2.13 \
  /nix/store/izivha23nv2jpx16fnyjr38a0jjg3nm5-python3.13-colcon-output-0.2.13-dist \
  /nix/store/mcz0lzn3an1482sd9g0xh236mijbjry8-python3.13-colcon-package-information-0.4.0 \
  /nix/store/pdx5s66la9k0phyfrgvfx2qr3lvqwcs9-python3.13-colcon-package-information-0.4.0-dist \
  /nix/store/m0wgsxgasd9xqa3a2vch44awkk8qnh17-python3.13-colcon-package-selection-0.2.10 \
  /nix/store/cqlc41bdi7fjv2hpvry3hijkzsdh2rn8-python3.13-colcon-package-selection-0.2.10-dist \
  /nix/store/n90kbfs95zzqd6h53h4i3if6jzfbnqic-python3.13-colcon-parallel-executor-0.4.0 \
  /nix/store/3c1gpbps8sv2bjjyddhhir668s08dzgc-python3.13-colcon-parallel-executor-0.4.0-dist \
  /nix/store/jq3ss2kzbn4rsjy2346yc0izpb8qd5lg-python3.13-colcon-python-setup-py-0.2.9 \
  /nix/store/fyvwrglilkfxdm1f6ghn4y8vbg9lzafr-python3.13-colcon-python-setup-py-0.2.9-dist \
  /nix/store/p8rp2m7lggnfglx0a0cabyfmcpzk5k8g-python3.13-colcon-recursive-crawl-0.2.3 \
  /nix/store/7pjri417h2zkngr6d4qawnxz6w9x1qma-python3.13-colcon-recursive-crawl-0.2.3-dist \
  /nix/store/bmjagfh32ir658aqkr22hbgm11mvyihc-python3.13-colcon-ros-domain-id-coordinator-0.2.4 \
  /nix/store/8gq7hyh7hczdyahsp4ypfq8716b82a6s-python3.13-colcon-ros-domain-id-coordinator-0.2.4-dist \
  /nix/store/sf9hq5j60v01d5f2bar61205ks2f8z8j-python3.13-colcon-test-result-0.3.8 \
  /nix/store/vcfkzg8jrvymwdg4q3r83z5h4vs4vs0n-python3.13-colcon-test-result-0.3.8-dist \
  /nix/store/kzsj4hy0iwwf3289ws8i8ph5f17srjjr-python3.13-colcon-zsh-0.5.0 \
  /nix/store/nk7rb74fdizrjvf3651x5gi5hgy1pd5f-python3.13-colcon-zsh-0.5.0-dist \
  /nix/store/isbbq4glw0k9mq0b00n5a681q3w718gq-python3.14-colcon-argcomplete-0.3.3 \
  /nix/store/pdqgqggsd4v4v85jp2fz56dcy4n8rlii-python3.14-colcon-argcomplete-0.3.3-dist \
  /nix/store/vyy1fqyn8qkw077z6bzx3hz28sdrq7xg-python3.14-colcon-cd-0.2.1 \
  /nix/store/b3iyhy9bmgzr7w7v74dawlhc8khn6dqb-python3.14-colcon-cd-0.2.1-dist \
  /nix/store/0jchgzna4ghhijjv9pnq1lvca52awv9w-python3.14-colcon-coveragepy-result-0.0.8 \
  /nix/store/f2d523cxc7jwv0bjnwhw29q88lxlnwlr-python3.14-colcon-coveragepy-result-0.0.8-dist \
  /nix/store/x648x80fyypycf7gs3imbxrkmpn0z5w2-python3.14-colcon-defaults-0.2.9 \
  /nix/store/ylkn6ws3aycw15cfqcvl15cnyybh2yvl-python3.14-colcon-defaults-0.2.9-dist \
  /nix/store/80j0dgw5mk73s2srld26sfjcilc47m4a-python3.14-colcon-devtools-0.3.0 \
  /nix/store/mpfj3s55vi16vxn75khz6pbdw82dw9c7-python3.14-colcon-devtools-0.3.0-dist \
  /nix/store/yzpqqwavjp56d5qpxwzkq9yi55gc3ziv-python3.14-colcon-hardware-acceleration-0.8.0 \
  /nix/store/sp3g9nh0576i75pls6as1ihnraq7lq9l-python3.14-colcon-hardware-acceleration-0.8.0-dist \
  /nix/store/hi5mlqzqsd729lah2swk4p0j7h4jpg67-python3.14-colcon-installed-package-information-0.2.1 \
  /nix/store/mimn9bay62jws1079gm9c5dsn2znvyrb-python3.14-colcon-installed-package-information-0.2.1-dist \
  /nix/store/5blzqjjql0zjsi22admb4q8j0mxk17g0-python3.14-colcon-library-path-0.2.1 \
  /nix/store/qbniq7mblss81b4rfsf9swvik7dgank5-python3.14-colcon-library-path-0.2.1-dist \
  /nix/store/l33r0qy4632f0vx377zvaklmv95cjwa1-python3.14-colcon-metadata-0.2.5 \
  /nix/store/2pcibx73q827gx35rz777dclzm2x0mmp-python3.14-colcon-metadata-0.2.5-dist \
  /nix/store/kq62cndl4h1f8n5pvch7vqnlr6w4a5j9-python3.14-colcon-mixin-0.2.3 \
  /nix/store/ycmmzizd9fl1ka60fs1vidmdchlk77lf-python3.14-colcon-mixin-0.2.3-dist \
  /nix/store/fnrk2zin7769g8i7iffdal7xs531rirm-python3.14-colcon-notification-0.3.0 \
  /nix/store/lvjgrgjpr008a2zqwlyiwmpabgs7jyph-python3.14-colcon-notification-0.3.0-dist \
  /nix/store/k2gl8fzcl5qrpps85j7f8h7ilp1vcwkv-python3.14-colcon-output-0.2.13 \
  /nix/store/hnk1vjkp5d66lbx43d587skngrmvr4a5-python3.14-colcon-output-0.2.13-dist \
  /nix/store/ld300n51q66x0zhlglwl33p33nm9vjw7-python3.14-colcon-package-information-0.4.0 \
  /nix/store/h5ddd63p2fdcfsw3k7c6h2j00zrq4wfw-python3.14-colcon-package-information-0.4.0-dist \
  /nix/store/9ypd62a2ylaa9gaa4yz0sw3g0sxkj9rd-python3.14-colcon-package-selection-0.2.10 \
  /nix/store/mnawfvjp8jfdhi0zi4svk3fr8r6zq3bx-python3.14-colcon-package-selection-0.2.10-dist \
  /nix/store/jppsi02hncqnf4i17fjwwrihayx1l4lr-python3.14-colcon-parallel-executor-0.4.0 \
  /nix/store/4k8kyb5n2fhy7gji9a27b4g1jcd7qiw6-python3.14-colcon-parallel-executor-0.4.0-dist \
  /nix/store/0mw616i87nx6gkh40p7vppwii2bwna4f-python3.14-colcon-python-setup-py-0.2.9 \
  /nix/store/bx8iy9zszdvwrd8hmf8is9k1s09qyylv-python3.14-colcon-python-setup-py-0.2.9-dist \
  /nix/store/znj4qwwrgrilib4iwzmygis2p3h18z0n-python3.14-colcon-recursive-crawl-0.2.3 \
  /nix/store/4l3hlj8j6rlaagz8rc9sk0z9d05v0783-python3.14-colcon-recursive-crawl-0.2.3-dist \
  /nix/store/hcwiv0j946x6sx5rcpva560xva4aj8d4-python3.14-colcon-ros-domain-id-coordinator-0.2.4 \
  /nix/store/l5civj3cq1w46mka620jazxysr0s73fv-python3.14-colcon-ros-domain-id-coordinator-0.2.4-dist \
  /nix/store/0x92fpgkqg3fyavrxb1r6a4wmvfcy0vd-python3.14-colcon-test-result-0.3.8 \
  /nix/store/hw9nbcqhsxajlp018mnj6d10rsap8a18-python3.14-colcon-test-result-0.3.8-dist \
  /nix/store/mnpddg03k49z5hvw3gnzi2jzzy8dlgqv-python3.14-colcon-core-0.20.1 \
  /nix/store/n41xb53p5hqvm1ipwddiri17kizv9hz4-python3.14-colcon-zsh-0.5.0 \
  /nix/store/0yvblgwbgm7p3zwan2gx3llmng1vlg9s-python3.14-colcon-zsh-0.5.0-dist \
  /nix/store/3dgq9qbsvkfz2q1xqlq8ignvg5zk34gf-python3.14-colcon-core-0.20.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-497963-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/8vklw2gyvi8x3a55nd211anvryypy2iq-python3.13-colcon-core-0.20.1 \
  /nix/store/zr8mffm3sh0qhvlna3wqr3481cm0qw3s-python3.13-colcon-core-0.20.1-dist \
  /nix/store/bdafmdr6fj7cbmfq69v6lhh6745f4hb3-python3.13-colcon-argcomplete-0.3.3 \
  /nix/store/gd7m3wjy5vy9wf858lg0p6xxqgparf4x-python3.13-colcon-argcomplete-0.3.3-dist \
  /nix/store/nkh973b698ixq4dkfsr2gx2n43j5i0vf-python3.13-colcon-cd-0.2.1 \
  /nix/store/faa6x5n8dq3nk6nikm8bhl8d78hbi75s-python3.13-colcon-cd-0.2.1-dist \
  /nix/store/r86wnl0yd2qv3ckziinnsgs91dk45i30-python3.13-colcon-coveragepy-result-0.0.8 \
  /nix/store/18czmawnl4fyfjrgmiakd824k3frl3vg-python3.13-colcon-coveragepy-result-0.0.8-dist \
  /nix/store/b0dwihcszykh09wkqxzapwng7m1864i1-python3.13-colcon-defaults-0.2.9 \
  /nix/store/bq2bxxh7fz93bdsgyzynfhgysbc0bbrg-python3.13-colcon-defaults-0.2.9-dist \
  /nix/store/smbi4gbmxdccsvvzyim93lkjalfvx2z5-python3.13-colcon-devtools-0.3.0 \
  /nix/store/zgjdm5nn0ph571zak2y5fpds4fiia728-python3.13-colcon-devtools-0.3.0-dist \
  /nix/store/s551i8dzwiagbi737wmylqrg3rhdy2ip-python3.13-colcon-hardware-acceleration-0.8.0 \
  /nix/store/w60drb3pqaawclywds0lw844lyjzj2z0-python3.13-colcon-hardware-acceleration-0.8.0-dist \
  /nix/store/yjbacbxnm6v90rgvd856iirzkp2873lj-python3.13-colcon-installed-package-information-0.2.1 \
  /nix/store/7hccky2vdab3iyvwx7alp355zd1xyqcj-python3.13-colcon-installed-package-information-0.2.1-dist \
  /nix/store/imk2z4vyzzcqfyimxhcaz46br3iby803-python3.13-colcon-library-path-0.2.1 \
  /nix/store/2rvm3yymmbq13q3kdakrrjvjzmrzm1rn-python3.13-colcon-library-path-0.2.1-dist \
  /nix/store/xx0z0bj0zz2hc6qbrfn2gc1xm08dh498-python3.13-colcon-metadata-0.2.5 \
  /nix/store/52g51grmkr4v56452pk6bhnk2mna8j7w-python3.13-colcon-metadata-0.2.5-dist \
  /nix/store/k8h62cfvbviyba2pbdsq97f5rr6j3jvd-python3.13-colcon-mixin-0.2.3 \
  /nix/store/lrp2ym2rq4k5vl4w0kx6zzszzp4g6736-python3.13-colcon-mixin-0.2.3-dist \
  /nix/store/8h8hqcm3d36ypz82jnvx6grhy7z3vfg5-python3.13-colcon-notification-0.3.0 \
  /nix/store/sx161qh5k31alcm962523p49226b20la-python3.13-colcon-notification-0.3.0-dist \
  /nix/store/95yvrqdbp96x28m7j7m2dvbr7z3pkycr-python3.13-colcon-output-0.2.13 \
  /nix/store/x6l1jhgq8l6gvfinc54n4x8ax5h1cdj7-python3.13-colcon-output-0.2.13-dist \
  /nix/store/hik8b1hjamckqw0v7sqrg7jsvl2l31pz-python3.13-colcon-package-information-0.4.0 \
  /nix/store/z09iyb3rk6xp3240klppg9j3bqni9vkw-python3.13-colcon-package-information-0.4.0-dist \
  /nix/store/nxrcqqkkafyzbnpx9bi6jf25ls1l55gg-python3.13-colcon-package-selection-0.2.10 \
  /nix/store/13qqm1mz8i8mccw60axv050qjgpv8qdn-python3.13-colcon-package-selection-0.2.10-dist \
  /nix/store/a0yf43180i8jav9b9vgp5k9y7m0vbzi7-python3.13-colcon-parallel-executor-0.4.0 \
  /nix/store/64xkzss0qr6blg78dw1i8a4jqlw0xkqg-python3.13-colcon-parallel-executor-0.4.0-dist \
  /nix/store/q98ks3qf6jlcsknri2lfr08i1xyh9fwy-python3.13-colcon-python-setup-py-0.2.9 \
  /nix/store/w7wbhpxszbcpwa2jwdybmp2j77vlxvbi-python3.13-colcon-python-setup-py-0.2.9-dist \
  /nix/store/pk79zp7nsy0l32vjx4g128v8lsgjcpyv-python3.13-colcon-recursive-crawl-0.2.3 \
  /nix/store/lrld8d3nj5yq2gpg60vk3dplckdarflq-python3.13-colcon-recursive-crawl-0.2.3-dist \
  /nix/store/bc6r2pfmxr5jnpddbz8mvs148nkiaay1-python3.13-colcon-ros-domain-id-coordinator-0.2.4 \
  /nix/store/95bcjv187jv0x1wfp5h3ikh57x9bfb7m-python3.13-colcon-ros-domain-id-coordinator-0.2.4-dist \
  /nix/store/rmyaya0b0pn8q8wk79d638xvhgfwm8kf-python3.13-colcon-test-result-0.3.8 \
  /nix/store/4lssyyqm8689csnzj29w429b19milxx9-python3.13-colcon-test-result-0.3.8-dist \
  /nix/store/1kay4964khba73g60ahdnn85yspg06xz-python3.13-colcon-zsh-0.5.0 \
  /nix/store/yqb0jw2lbgxbblbas1qv2vgnfi0m5l8i-python3.13-colcon-zsh-0.5.0-dist \
  /nix/store/jf6nnxp43x5ysjia8j5pdyw85ds49zvv-python3.14-colcon-core-0.20.1 \
  /nix/store/8fk5a20s9v8dra4v9vv9a9ygsxk6yypy-python3.14-colcon-argcomplete-0.3.3 \
  /nix/store/rkqr5djszvzmxilndmmb10lq19zvqqsi-python3.14-colcon-argcomplete-0.3.3-dist \
  /nix/store/abldckl2lfrf86b4yl39rkhp9202jr99-python3.14-colcon-cd-0.2.1 \
  /nix/store/k1vskg989g022n7q5jb8z2gbvhilbf9y-python3.14-colcon-cd-0.2.1-dist \
  /nix/store/p0j4f5hxqlrfcafzxypa1nhskyj5lpqw-python3.14-colcon-coveragepy-result-0.0.8 \
  /nix/store/vl1yqhwi8hwgb5hp54dy4ykwacvh2jzj-python3.14-colcon-coveragepy-result-0.0.8-dist \
  /nix/store/9c1rc4vqilzg8cx8nrffg6cbgjksifig-python3.14-colcon-defaults-0.2.9 \
  /nix/store/l0jnizmm31xlq420s2lpj4kzv8nf45xd-python3.14-colcon-defaults-0.2.9-dist \
  /nix/store/qqjjjkc43p3799bx8ici4pd7dczpxnrg-python3.14-colcon-devtools-0.3.0 \
  /nix/store/nizdx9vshq4jj9kq8b6bx31sjl6sqnrh-python3.14-colcon-devtools-0.3.0-dist \
  /nix/store/af0hay22wl1n1gkvakywxwsbdr46s7i0-python3.14-colcon-hardware-acceleration-0.8.0 \
  /nix/store/pdlhidncgr9hd2siah5sip0hyxa6x5rv-python3.14-colcon-hardware-acceleration-0.8.0-dist \
  /nix/store/zbbh7i5qrcdd048b94hajw3p44lpfxiq-python3.14-colcon-installed-package-information-0.2.1 \
  /nix/store/kx71lsx2y382fpjnds94v6rkx0y2n62n-python3.14-colcon-installed-package-information-0.2.1-dist \
  /nix/store/b4631x5bdqf490xx75vj9fjsy7qwcvsb-python3.14-colcon-library-path-0.2.1 \
  /nix/store/4p6hxyzrwrj60vsqb5dj2j25fpfhw4p3-python3.14-colcon-library-path-0.2.1-dist \
  /nix/store/icba9964sspd4kp9kxcv2nv83m6fx2rl-python3.14-colcon-metadata-0.2.5 \
  /nix/store/i80clk797fn3xkm6vlk4i5gix4nsnmz0-python3.14-colcon-metadata-0.2.5-dist \
  /nix/store/76f2m50qc00yh8vwf5hcl321dh7a95bb-python3.14-colcon-mixin-0.2.3 \
  /nix/store/py9p860yz3pbl2y4ai8pnq0m4p6ql9mr-python3.14-colcon-mixin-0.2.3-dist \
  /nix/store/bl24hkbnql495rbfq88wbfxjmxvnpyrn-python3.14-colcon-notification-0.3.0 \
  /nix/store/159nz5wqazif567clhkq2qlc87ajqcj1-python3.14-colcon-notification-0.3.0-dist \
  /nix/store/8yp57qlmzmbjpzk2r9ks3vnj00d1i09l-python3.14-colcon-output-0.2.13 \
  /nix/store/yadj62yvn2jv3hxssky26p8kmak79mjb-python3.14-colcon-output-0.2.13-dist \
  /nix/store/isyrr41r3f3706zmiryfksqb3kggjdlc-python3.14-colcon-package-information-0.4.0 \
  /nix/store/hywds7c5qwgjd515xa6yb7igsflwgbzs-python3.14-colcon-package-information-0.4.0-dist \
  /nix/store/wy8wvz3891jbnyi7n4mb93k9ycwvlggd-python3.14-colcon-package-selection-0.2.10 \
  /nix/store/78i3i923mgjka7v441camal851chc8ys-python3.14-colcon-package-selection-0.2.10-dist \
  /nix/store/lqvsx5fdi70knwjncrnnnx1h8619lym1-python3.14-colcon-parallel-executor-0.4.0 \
  /nix/store/xh265mgcz9p2b2c2s2yclq9rqsi2w7az-python3.14-colcon-parallel-executor-0.4.0-dist \
  /nix/store/0zsb1d64nwr4nfqzwjllqvs4pzjds1cr-python3.14-colcon-python-setup-py-0.2.9 \
  /nix/store/vfg16i27xx201ay7pcz4qf6fs2zqvsry-python3.14-colcon-python-setup-py-0.2.9-dist \
  /nix/store/s3qaaw2q8ani9l6xbm6wqlfzgmiwhack-python3.14-colcon-recursive-crawl-0.2.3 \
  /nix/store/1hmqk3pp6h067v6yadvhm586gmyqynks-python3.14-colcon-recursive-crawl-0.2.3-dist \
  /nix/store/2fpz2y0917jx81y8xmqn06v0khyfy9sb-python3.14-colcon-ros-domain-id-coordinator-0.2.4 \
  /nix/store/hvj08dzrc6k4vzjbh7d8vjzjkijpp9h4-python3.14-colcon-ros-domain-id-coordinator-0.2.4-dist \
  /nix/store/mhs0wrilhq4y7hdkar9ca5rjbfdr4hp0-python3.14-colcon-test-result-0.3.8 \
  /nix/store/lx9zg631d61vc0kdvbmlcn7xi4s5rmkg-python3.14-colcon-test-result-0.3.8-dist \
  /nix/store/2ffa38192j5kxxknq9gbwd56pld9dpw3-python3.14-colcon-zsh-0.5.0 \
  /nix/store/5ab5rkgicb138pj70m9ikv7j1x61d8s9-python3.14-colcon-zsh-0.5.0-dist \
  /nix/store/90w45w8a4cd155sb919avlar8h3pbmbq-python3.14-colcon-core-0.20.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-497963-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/9s6ljinszcj6546jmn8pkjx5dsw8m027-python3.13-colcon-core-0.20.1 \
  /nix/store/lb5gmzp9nb8f0k2p64d4p8i0516hrcsy-python3.13-colcon-core-0.20.1-dist \
  /nix/store/hpgvvxa7si3jkhvw50lpshfclxw7xbm8-python3.13-colcon-argcomplete-0.3.3 \
  /nix/store/ihn4cjx7qkn49x42a76f830ly3i18jqy-python3.13-colcon-argcomplete-0.3.3-dist \
  /nix/store/8b5mk9cg558bxazzwkx4nzi5l7iyg7mc-python3.13-colcon-cd-0.2.1 \
  /nix/store/mfj3frjcjwzwz8ypan5v8vsj8sydhvcn-python3.13-colcon-cd-0.2.1-dist \
  /nix/store/qkvb9dlm895gncw1a6a6kwd62dr4ppia-python3.13-colcon-coveragepy-result-0.0.8 \
  /nix/store/4ccc5d7by07d0yjap6260gy6181qhdpi-python3.13-colcon-coveragepy-result-0.0.8-dist \
  /nix/store/zis1v5lk2z7kj98swjsd1an0y17vbq4m-python3.13-colcon-defaults-0.2.9 \
  /nix/store/0zh7gs5sxb30nkjlwrwgly199nzsmfr1-python3.13-colcon-defaults-0.2.9-dist \
  /nix/store/c8vwkmjsajsm2xv4ljgvfgbxa582r8v0-python3.13-colcon-devtools-0.3.0 \
  /nix/store/4a29vri2vlbg55ih3gkc72hdqk72j0cl-python3.13-colcon-devtools-0.3.0-dist \
  /nix/store/xky62pqn8fax0fzjyavzlgk6kfsph4rf-python3.13-colcon-hardware-acceleration-0.8.0 \
  /nix/store/xwxrzsslam4pfz36m33mdj4higz6gm0v-python3.13-colcon-hardware-acceleration-0.8.0-dist \
  /nix/store/dbrfc7whkagrmqx1335vw8y3gc7f84zk-python3.13-colcon-installed-package-information-0.2.1 \
  /nix/store/in54idzfr1zrxbkw9zzhhcyyvaafhm80-python3.13-colcon-installed-package-information-0.2.1-dist \
  /nix/store/gfg6r6aa64v7vywgmmpln19gl15xbqkp-python3.13-colcon-library-path-0.2.1 \
  /nix/store/nb7v91hg9gkshdzld445p2jvzv5ha6hc-python3.13-colcon-library-path-0.2.1-dist \
  /nix/store/yz86lwqdfprxnwsy3zyybnrkbh696vnw-python3.13-colcon-metadata-0.2.5 \
  /nix/store/z3pcx2pbbax8bsvqn1vnahbcyr9habfp-python3.13-colcon-metadata-0.2.5-dist \
  /nix/store/dg5a4zv04xlxwh07qrmrfyp3lvj7wql5-python3.13-colcon-mixin-0.2.3 \
  /nix/store/m7ivap0dpbsd3scla3ghr5almidb5pj3-python3.13-colcon-mixin-0.2.3-dist \
  /nix/store/1dwrhfdl9q5cfiayaixwamdkwf2pb3dj-python3.13-colcon-notification-0.3.0 \
  /nix/store/2arjs3nz2kldgvlcz7ryj10bcnx3qfdr-python3.13-colcon-notification-0.3.0-dist \
  /nix/store/ns66wrgyqvzp6n9x4zf3az226iwh8hz9-python3.13-colcon-output-0.2.13 \
  /nix/store/dlilzklzi297c2x81n7gckpnzgkn8a73-python3.13-colcon-output-0.2.13-dist \
  /nix/store/bfz5c91xny7wgxjfb9kdsyip7ymyjpfy-python3.13-colcon-package-information-0.4.0 \
  /nix/store/i70lw2gar31ln57q0iw0qqianylvs2il-python3.13-colcon-package-information-0.4.0-dist \
  /nix/store/7h2z886g0r0yb1ba0g9jyszp2yx2c9f2-python3.13-colcon-package-selection-0.2.10 \
  /nix/store/kx5sfiih300ppzglp4z7bq20640bbwjn-python3.13-colcon-package-selection-0.2.10-dist \
  /nix/store/rjk6q0awr19q14gqjxzrrf5x8cqv2m8g-python3.13-colcon-parallel-executor-0.4.0 \
  /nix/store/znfnb9w58h3gkf320l3ymbw0psb3xmm5-python3.13-colcon-parallel-executor-0.4.0-dist \
  /nix/store/l2h5b0a75a5yd0wx2idzhqq6mb8x7j1f-python3.13-colcon-python-setup-py-0.2.9 \
  /nix/store/c7gnfsjfmhww45ffbvcvv5ci6ynca5x9-python3.13-colcon-python-setup-py-0.2.9-dist \
  /nix/store/469s0l1znd38cs74awwh3jfdw3ldfmqs-python3.13-colcon-recursive-crawl-0.2.3 \
  /nix/store/ldy52xjwwk67ncximgb2ad6xy5plbjp3-python3.13-colcon-recursive-crawl-0.2.3-dist \
  /nix/store/ldswfffxx32sw0h486a2bmqalkqzqrc0-python3.13-colcon-ros-domain-id-coordinator-0.2.4 \
  /nix/store/lsc98nihqyirznv5pdkd85r4dkba3r0w-python3.13-colcon-ros-domain-id-coordinator-0.2.4-dist \
  /nix/store/5hw6jyvsl9hfwxiwfss99nfk4gyhj0vy-python3.13-colcon-test-result-0.3.8 \
  /nix/store/0vax5qzxblv5llabdx4f6zzzp6hpglg3-python3.13-colcon-test-result-0.3.8-dist \
  /nix/store/j830pwxykb2n9c7pmncsn5b4920bziig-python3.13-colcon-zsh-0.5.0 \
  /nix/store/jx1k9rgyhx2nbhqjwi9zilvl5yg1dcvh-python3.13-colcon-zsh-0.5.0-dist \
  /nix/store/j3ky4b62gvim32wmn03mdc2r7hp11iy9-python3.14-colcon-argcomplete-0.3.3 \
  /nix/store/57m2k97n730lciyhija11p4pspk8zx9p-python3.14-colcon-argcomplete-0.3.3-dist \
  /nix/store/nnn08sdna6cq842ddy6q7v3jmgx5wr5z-python3.14-colcon-cd-0.2.1 \
  /nix/store/4f1fjsad06kswrr9zscaxphrz5qmxqg9-python3.14-colcon-cd-0.2.1-dist \
  /nix/store/1h98vlb48312psvvmw0p2s210layc7q5-python3.14-colcon-coveragepy-result-0.0.8 \
  /nix/store/01li02y6x83k7n2zahjbmycnma8gvfgz-python3.14-colcon-coveragepy-result-0.0.8-dist \
  /nix/store/v2yhanrhpkmdnzwwk4prg2ink0f88wm1-python3.14-colcon-defaults-0.2.9 \
  /nix/store/59kgcnk9bai01myfrbvjvjr69bp2d39g-python3.14-colcon-defaults-0.2.9-dist \
  /nix/store/6h61ap7khb01pf4bsqs2gp60nq2890rw-python3.14-colcon-devtools-0.3.0 \
  /nix/store/wayi5ng78g0qmmyaxrhvwk2qny67q5z4-python3.14-colcon-devtools-0.3.0-dist \
  /nix/store/r0f239mfgc8idifkcmy5n6yx6ga0krmj-python3.14-colcon-hardware-acceleration-0.8.0 \
  /nix/store/gmvc1w15dmf8iqmw14wyv1qigswcyfc2-python3.14-colcon-hardware-acceleration-0.8.0-dist \
  /nix/store/mn9fif882l3brj67gi7iv885wq8ah3ah-python3.14-colcon-installed-package-information-0.2.1 \
  /nix/store/xc1c8g70sgm43p50f84xdvq1vmd6s1iy-python3.14-colcon-installed-package-information-0.2.1-dist \
  /nix/store/3n1k7br7iibq3h53jn2v5ypx5wiwapz0-python3.14-colcon-library-path-0.2.1 \
  /nix/store/h9y5din2m57rnp3g1x0l5zv2j40c2q7y-python3.14-colcon-library-path-0.2.1-dist \
  /nix/store/0lsjhx5xv9h8jqrh3i4m66pgpdn8bwyj-python3.14-colcon-metadata-0.2.5 \
  /nix/store/y7p47llvp8q4wzjgj84f079qq853dhph-python3.14-colcon-metadata-0.2.5-dist \
  /nix/store/ljis5nlw9wlc6xffp84hfsn5xf1cdv0x-python3.14-colcon-mixin-0.2.3 \
  /nix/store/8qlzs01wqnf99bsyi2i0b4mcspsy0gna-python3.14-colcon-mixin-0.2.3-dist \
  /nix/store/ryjaj0hyb3llmi3asb29305785p3i174-python3.14-colcon-notification-0.3.0 \
  /nix/store/n9pm4wy21zkd28v0bllv23ka636rch09-python3.14-colcon-notification-0.3.0-dist \
  /nix/store/2avgh37jrwl9xbb4ssv7zid39ay1y7z0-python3.14-colcon-output-0.2.13 \
  /nix/store/i5y0gz9pnj4bbmwk49ycypy5h8f5drbm-python3.14-colcon-output-0.2.13-dist \
  /nix/store/djb6cdikybziwgakbg4ih59vhsx0qiw4-python3.14-colcon-package-information-0.4.0 \
  /nix/store/w22dmnsm88army07wsir5abqwxnvaarh-python3.14-colcon-package-information-0.4.0-dist \
  /nix/store/ny3d9jdwn3iks2n7drh7plwaxdcl8iw9-python3.14-colcon-package-selection-0.2.10 \
  /nix/store/mzcpvpmsi76lza2lb5ar1df5gq7jj54i-python3.14-colcon-package-selection-0.2.10-dist \
  /nix/store/5j8hhyv740vbrpapxccnrwrhjnnhcmpn-python3.14-colcon-parallel-executor-0.4.0 \
  /nix/store/qp9n8ji98hj0rll9blzdhql9vsgx2ib0-python3.14-colcon-parallel-executor-0.4.0-dist \
  /nix/store/fmwszwn147lp8yy4sw1dr28xc47g1ijf-python3.14-colcon-python-setup-py-0.2.9 \
  /nix/store/vz8cd9hp4mffx7byjv8zmwp60vjbyw1h-python3.14-colcon-python-setup-py-0.2.9-dist \
  /nix/store/39indgpc13v74k6w5k5jzfbsxcd3ixl9-python3.14-colcon-recursive-crawl-0.2.3 \
  /nix/store/38zm3laqb721yz19rwy880566xrb6zyx-python3.14-colcon-recursive-crawl-0.2.3-dist \
  /nix/store/554c586vgmsfkd1vlq9ixfx98w1jpri2-python3.14-colcon-ros-domain-id-coordinator-0.2.4 \
  /nix/store/04zy41205kw0gl5ylng0jfcanyj7mbmw-python3.14-colcon-ros-domain-id-coordinator-0.2.4-dist \
  /nix/store/fyfij8r30nlqzff3pa6iplpyfq8h6rv7-python3.14-colcon-test-result-0.3.8 \
  /nix/store/3c9rcygnv54xfmh510ns6yh77qg5kihn-python3.14-colcon-test-result-0.3.8-dist \
  /nix/store/nmarciq56nypc1pl4smbpzsmbjqcsj3b-python3.14-colcon-core-0.20.1 \
  /nix/store/5hhlycvaqyzd5kn0wkwh6n7zfw05sy92-python3.14-colcon-zsh-0.5.0 \
  /nix/store/6lg28ciiw84g944vfcb5wzk0hq60i1sw-python3.14-colcon-zsh-0.5.0-dist \
  /nix/store/w0czlm1pp4q9dmzapxz4xkgvz4g1r24d-python3.14-colcon-core-0.20.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-497963-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://amronos-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  amronos-nixpkgs-review-gha.cachix.org-1:Bq46H/mVBR/pqwGYVb2QY54AS8HdiLplaW1KqkAt5ik=
  ' \
  /nix/store/771rpqnrmgz85axswkc23yzqaw2prnsc-python3.13-colcon-core-0.20.1 \
  /nix/store/qkwgx9gh4zdr72i01cb6c01bdiisybq9-python3.13-colcon-core-0.20.1-dist \
  /nix/store/697hckw4dp4ygc101n7aqkzld42cjhb8-python3.13-colcon-argcomplete-0.3.3 \
  /nix/store/0ccg7g5wawypql4ah382sskwmirf37d6-python3.13-colcon-argcomplete-0.3.3-dist \
  /nix/store/28zd02rj4idc9nimdn688v1i1afnbidj-python3.13-colcon-cd-0.2.1 \
  /nix/store/7q8i9snml9d5c48ljzwn7p7bxhfbzwra-python3.13-colcon-cd-0.2.1-dist \
  /nix/store/b374h3dh83fpq9z3wfjlizla4nbzr9l1-python3.13-colcon-coveragepy-result-0.0.8 \
  /nix/store/pxnk617dgvj2c8lzdvspcf5xghl7l8sl-python3.13-colcon-coveragepy-result-0.0.8-dist \
  /nix/store/ra6rd0xlhmd0z382ic3xmigpn67zbaij-python3.13-colcon-defaults-0.2.9 \
  /nix/store/sr5rldv6k9i9smwz8jif482c6jhjbcrv-python3.13-colcon-defaults-0.2.9-dist \
  /nix/store/56x71m0kk3wyih1fziziwjzbmgglrfs8-python3.13-colcon-devtools-0.3.0 \
  /nix/store/nhb1j3kdq3ifcpb03wc2v5ga3z348xhz-python3.13-colcon-devtools-0.3.0-dist \
  /nix/store/v68zvq64gflnshryrwfrj6wipns306ja-python3.13-colcon-hardware-acceleration-0.8.0 \
  /nix/store/rw8zzwrarjr2i7chwcr4qmha3r5vakm0-python3.13-colcon-hardware-acceleration-0.8.0-dist \
  /nix/store/04yaky30md7b79jp9lqj3vxa8rmripfv-python3.13-colcon-installed-package-information-0.2.1 \
  /nix/store/7mc35cpm8svplk9xmynm1c040drx9a4j-python3.13-colcon-installed-package-information-0.2.1-dist \
  /nix/store/v076awjk3bnap1sschcj6rdarqhd7g32-python3.13-colcon-library-path-0.2.1 \
  /nix/store/x1xn0slrrfha3xrd8jd2hyp2vrqf9yw1-python3.13-colcon-library-path-0.2.1-dist \
  /nix/store/0kbwwpc759xn68dgsi9rwbd94h2mf9vc-python3.13-colcon-metadata-0.2.5 \
  /nix/store/jjx7ghjr60qmmz4byxhp9nk55h1lz7zz-python3.13-colcon-metadata-0.2.5-dist \
  /nix/store/j26jz217kzjrc086daqgsr1058lj1ypv-python3.13-colcon-mixin-0.2.3 \
  /nix/store/qnmrn3csw48sb30dmh1pfg6wpbhwvb3p-python3.13-colcon-mixin-0.2.3-dist \
  /nix/store/yb7l6lzmd69yra8fdf0zgw4h60nymbrg-python3.13-colcon-notification-0.3.0 \
  /nix/store/3inx8zca8krd38236c1lbpqd8lb63maz-python3.13-colcon-notification-0.3.0-dist \
  /nix/store/sqhzw45xikb6vdzy8n43vjxg59k8cwrl-python3.13-colcon-output-0.2.13 \
  /nix/store/s09k3l06v31h9ac401hrsw8amlhf5sfm-python3.13-colcon-output-0.2.13-dist \
  /nix/store/w989afwxlcfbpkn3bxpskmmy46myz4ip-python3.13-colcon-package-information-0.4.0 \
  /nix/store/sqvr1m1w71wmmmbp1cfi5pi4z15rsssz-python3.13-colcon-package-information-0.4.0-dist \
  /nix/store/wcrcy78m00498p4qmcgsg57382351c4g-python3.13-colcon-package-selection-0.2.10 \
  /nix/store/cgn5ii53f1y2agwf34dpxzbr4jq3jqa4-python3.13-colcon-package-selection-0.2.10-dist \
  /nix/store/izb82674n82nmjlrisg8p3ki64giycq5-python3.13-colcon-parallel-executor-0.4.0 \
  /nix/store/bgn1k5ax39zrwchf3ig3d4p98rm1cl12-python3.13-colcon-parallel-executor-0.4.0-dist \
  /nix/store/sfk0sqx4kz939mvgzafz92a0s1v6sz8r-python3.13-colcon-python-setup-py-0.2.9 \
  /nix/store/vi89f0d8h9nlmxls1ib8h8szczz2mkgq-python3.13-colcon-python-setup-py-0.2.9-dist \
  /nix/store/w926a80g5vhx75bslf0k4s5vgs1n8y7p-python3.13-colcon-recursive-crawl-0.2.3 \
  /nix/store/9f43xj4iacnxrknax31za7h7zpgrfskw-python3.13-colcon-recursive-crawl-0.2.3-dist \
  /nix/store/3k7hy2iglpy3i0y73ls1675qs2dyk1dz-python3.13-colcon-ros-domain-id-coordinator-0.2.4 \
  /nix/store/47yxcn5a7rl2wbgv1fzj1dh29cafknf7-python3.13-colcon-ros-domain-id-coordinator-0.2.4-dist \
  /nix/store/7vmimlcw3yg7hp78b4fn664s1m0vnhna-python3.13-colcon-test-result-0.3.8 \
  /nix/store/za1mahj2q3ns3wkwdmjvqk50p7miy2ls-python3.13-colcon-test-result-0.3.8-dist \
  /nix/store/7i7g90lrcs092lm4888w4j0is0pyrjsj-python3.13-colcon-zsh-0.5.0 \
  /nix/store/22l2ysgjkhqn64kvjy6j1pfh8vvn4k46-python3.13-colcon-zsh-0.5.0-dist \
  /nix/store/vfbxiwzbdmh0q2895m2gw4z7b2y204c0-python3.14-colcon-core-0.20.1 \
  /nix/store/idmi3iwj2l1n2p8rim73ih3ifg1q64bs-python3.14-colcon-argcomplete-0.3.3 \
  /nix/store/q9w17zsl77dsddpafnp4aafjhbimi25n-python3.14-colcon-argcomplete-0.3.3-dist \
  /nix/store/bqpkq0yrvdylhyg30xj5ljzdb9cq9766-python3.14-colcon-cd-0.2.1 \
  /nix/store/a62dfiqnmp9imh6yr5vh0infl15np7bb-python3.14-colcon-cd-0.2.1-dist \
  /nix/store/xg3d995mzh26x0jz0bpd9w7xa3zg8i77-python3.14-colcon-coveragepy-result-0.0.8 \
  /nix/store/d76wayf1y43zxrg3sih0k68dyay5yg47-python3.14-colcon-coveragepy-result-0.0.8-dist \
  /nix/store/9vkiz52h6liffp5zh18y2c108iin5vi5-python3.14-colcon-defaults-0.2.9 \
  /nix/store/cixi8kl88pbfbqgq1ah0aj845s2ddc6j-python3.14-colcon-defaults-0.2.9-dist \
  /nix/store/wbfilbb6iy2s2sgr2ms8ijxgjprb3pbf-python3.14-colcon-devtools-0.3.0 \
  /nix/store/mwlnv239g00c2qpc7s8ya78y6xxd8myi-python3.14-colcon-devtools-0.3.0-dist \
  /nix/store/9v3mjw62xl2yn1m1z9nbdpsj7cfbrjxh-python3.14-colcon-hardware-acceleration-0.8.0 \
  /nix/store/l41b4qgszw3ykd7g3f5gy1fxy40878lj-python3.14-colcon-hardware-acceleration-0.8.0-dist \
  /nix/store/xf1bj738ap43mzmz69dinx3lz749cknk-python3.14-colcon-installed-package-information-0.2.1 \
  /nix/store/0mp3gaffjk9fd4sjx46xjbmsp5j0az55-python3.14-colcon-installed-package-information-0.2.1-dist \
  /nix/store/qn5hqixhfbn2xdipcy2ziwa1bbk917ba-python3.14-colcon-library-path-0.2.1 \
  /nix/store/9izj26ma3wad6mcs345xjchjinmsq6p7-python3.14-colcon-library-path-0.2.1-dist \
  /nix/store/vnc1kzqzdnnd2pr2530lkziq60m3d4qf-python3.14-colcon-metadata-0.2.5 \
  /nix/store/8sd96qb51n4k0r8c6wsdrjd9hk4w2y8i-python3.14-colcon-metadata-0.2.5-dist \
  /nix/store/iyk1cn5j9nkdysnpjx2p0ryrx3lzsid7-python3.14-colcon-mixin-0.2.3 \
  /nix/store/98rb2sd72ns6x14cp5l6vrskha8vz67x-python3.14-colcon-mixin-0.2.3-dist \
  /nix/store/scdrr0f77fshyglp195894rfrgl26j21-python3.14-colcon-notification-0.3.0 \
  /nix/store/9p3h2sg3ywg2gjc220bfwrn4kzkpwnwv-python3.14-colcon-notification-0.3.0-dist \
  /nix/store/rx9c1r6080hhpm4g1r7d871dzpc14bav-python3.14-colcon-output-0.2.13 \
  /nix/store/g0cvdh5vz68shywrfdqccp0sjjihw964-python3.14-colcon-output-0.2.13-dist \
  /nix/store/g3gm7mhbl0z9a7pym12018q6x1533ir9-python3.14-colcon-package-information-0.4.0 \
  /nix/store/absv9xdwwkcj00kivrskc0l9rg6gjsn7-python3.14-colcon-package-information-0.4.0-dist \
  /nix/store/wsjxcv60virghy59gvfmgdbifarpw8cd-python3.14-colcon-package-selection-0.2.10 \
  /nix/store/5sr7d51x42nn539fg42k575l7sil224b-python3.14-colcon-package-selection-0.2.10-dist \
  /nix/store/10b05gnjb2k2ix3p91g9cxqm24f4b008-python3.14-colcon-parallel-executor-0.4.0 \
  /nix/store/76r7qri54bjpkv043jmi29kdw6y32z12-python3.14-colcon-parallel-executor-0.4.0-dist \
  /nix/store/a2iipr42a3rypj4an6xd55mwjcwcix1k-python3.14-colcon-python-setup-py-0.2.9 \
  /nix/store/mn62gjkz2wgyi9i50sdkjxi0ihdyc86s-python3.14-colcon-python-setup-py-0.2.9-dist \
  /nix/store/g8gjiqcvfk3l4ykgnhfqnksqsdr22z11-python3.14-colcon-recursive-crawl-0.2.3 \
  /nix/store/pvrjk0a93bzz50s10zwk6aj5cr4yya1p-python3.14-colcon-recursive-crawl-0.2.3-dist \
  /nix/store/xw9a9n1x7r28fb457w7r8h5af6yysdrp-python3.14-colcon-ros-domain-id-coordinator-0.2.4 \
  /nix/store/94g1pdc69fvzbzqwkgqjcl0fs6i7a7qp-python3.14-colcon-ros-domain-id-coordinator-0.2.4-dist \
  /nix/store/fh5lv0idnf7l80rs7xm59559iv999bkb-python3.14-colcon-test-result-0.3.8 \
  /nix/store/2xwql4fjy0dc0fqfplq6k6ylyqk53ng1-python3.14-colcon-test-result-0.3.8-dist \
  /nix/store/ggzabwa3jgb186jlmx3d573jjm8cwy1n-python3.14-colcon-zsh-0.5.0 \
  /nix/store/rilwa51jmq5pciqpmgyfq67mbac9zqj7-python3.14-colcon-zsh-0.5.0-dist \
  /nix/store/w7z1yhik860g8kqi3jzv5dv5sbp8ll4a-python3.14-colcon-core-0.20.1-dist
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.colcon-cargo
- python313Packages.colcon-cargo.dist
- python314Packages.colcon-cargo
- python314Packages.colcon-cargo.dist

  :white_check_mark: 84 packages built:

- colcon (python313Packages.colcon)
- colcon.dist (python313Packages.colcon.dist)
- python313Packages.colcon-argcomplete
- python313Packages.colcon-argcomplete.dist
- python313Packages.colcon-cd
- python313Packages.colcon-cd.dist
- python313Packages.colcon-coveragepy-result
- python313Packages.colcon-coveragepy-result.dist
- python313Packages.colcon-defaults
- python313Packages.colcon-defaults.dist
- python313Packages.colcon-devtools
- python313Packages.colcon-devtools.dist
- python313Packages.colcon-hardware-acceleration
- python313Packages.colcon-hardware-acceleration.dist
- python313Packages.colcon-installed-package-information
- python313Packages.colcon-installed-package-information.dist
- python313Packages.colcon-library-path
- python313Packages.colcon-library-path.dist
- python313Packages.colcon-metadata
- python313Packages.colcon-metadata.dist
- python313Packages.colcon-mixin
- python313Packages.colcon-mixin.dist
- python313Packages.colcon-notification
- python313Packages.colcon-notification.dist
- python313Packages.colcon-output
- python313Packages.colcon-output.dist
- python313Packages.colcon-package-information
- python313Packages.colcon-package-information.dist
- python313Packages.colcon-package-selection
- python313Packages.colcon-package-selection.dist
- python313Packages.colcon-parallel-executor
- python313Packages.colcon-parallel-executor.dist
- python313Packages.colcon-python-setup-py
- python313Packages.colcon-python-setup-py.dist
- python313Packages.colcon-recursive-crawl
- python313Packages.colcon-recursive-crawl.dist
- python313Packages.colcon-ros-domain-id-coordinator
- python313Packages.colcon-ros-domain-id-coordinator.dist
- python313Packages.colcon-test-result
- python313Packages.colcon-test-result.dist
- python313Packages.colcon-zsh
- python313Packages.colcon-zsh.dist
- python314Packages.colcon
- python314Packages.colcon-argcomplete
- python314Packages.colcon-argcomplete.dist
- python314Packages.colcon-cd
- python314Packages.colcon-cd.dist
- python314Packages.colcon-coveragepy-result
- python314Packages.colcon-coveragepy-result.dist
- python314Packages.colcon-defaults
- python314Packages.colcon-defaults.dist
- python314Packages.colcon-devtools
- python314Packages.colcon-devtools.dist
- python314Packages.colcon-hardware-acceleration
- python314Packages.colcon-hardware-acceleration.dist
- python314Packages.colcon-installed-package-information
- python314Packages.colcon-installed-package-information.dist
- python314Packages.colcon-library-path
- python314Packages.colcon-library-path.dist
- python314Packages.colcon-metadata
- python314Packages.colcon-metadata.dist
- python314Packages.colcon-mixin
- python314Packages.colcon-mixin.dist
- python314Packages.colcon-notification
- python314Packages.colcon-notification.dist
- python314Packages.colcon-output
- python314Packages.colcon-output.dist
- python314Packages.colcon-package-information
- python314Packages.colcon-package-information.dist
- python314Packages.colcon-package-selection
- python314Packages.colcon-package-selection.dist
- python314Packages.colcon-parallel-executor
- python314Packages.colcon-parallel-executor.dist
- python314Packages.colcon-python-setup-py
- python314Packages.colcon-python-setup-py.dist
- python314Packages.colcon-recursive-crawl
- python314Packages.colcon-recursive-crawl.dist
- python314Packages.colcon-ros-domain-id-coordinator
- python314Packages.colcon-ros-domain-id-coordinator.dist
- python314Packages.colcon-test-result
- python314Packages.colcon-test-result.dist
- python314Packages.colcon-zsh
- python314Packages.colcon-zsh.dist
- python314Packages.colcon.dist

---

Error logs: `x86_64-linux`

python313Packages.colcon-cargo
<pre>E               assert not 101

test/test_build.py:250: AssertionError
----------------------------- Captured stdout call -----------------------------
{&quot;packages&quot;:[{&quot;name&quot;:&quot;rust-pure-library&quot;,&quot;version&quot;:&quot;0.1.0&quot;,&quot;id&quot;:&quot;path+file:///build/source/test/rust-pure-library#0.1.0&quot;,&quot;license&quot;:null,&quot;license_file&quot;:null,&quot;description&quot;:null,&quot;source&quot;:null,&quot;dependencies&quot;:[{&quot;name&quot;:&quot;either&quot;,&quot;source&quot;:&quot;registry+https://github.com/rust-lang/crates.io-index&quot;,&quot;req&quot;:&quot;^1.13.0&quot;,&quot;kind&quot;:null,&quot;rename&quot;:null,&quot;optional&quot;:false,&quot;uses_default_features&quot;:true,&quot;features&quot;:[],&quot;target&quot;:null,&quot;registry&quot;:null}],&quot;targets&quot;:[{&quot;kind&quot;:[&quot;lib&quot;],&quot;crate_types&quot;:[&quot;lib&quot;],&quot;name&quot;:&quot;rust_pure_library&quot;,&quot;src_path&quot;:&quot;/build/source/test/rust-pure-library/src/lib.rs&quot;,&quot;edition&quot;:&quot;2018&quot;,&quot;doc&quot;:true,&quot;doctest&quot;:true,&quot;test&quot;:true},{&quot;kind&quot;:[&quot;bench&quot;],&quot;crate_types&quot;:[&quot;bin&quot;],&quot;name&quot;:&quot;bench&quot;,&quot;src_path&quot;:&quot;/build/source/test/rust-pure-library/benches/bench.rs&quot;,&quot;edition&quot;:&quot;2018&quot;,&quot;doc&quot;:false,&quot;doctest&quot;:false,&quot;test&quot;:false}],&quot;features&quot;:{},&quot;manifest_path&quot;:&quot;/build/source/test/rust-pure-library/Cargo.toml&quot;,&quot;metadata&quot;:null,&quot;publish&quot;:null,&quot;authors&quot;:[&quot;Test&lt;test@test.com&gt;&quot;],&quot;categories&quot;:[],&quot;keywords&quot;:[],&quot;readme&quot;:null,&quot;repository&quot;:null,&quot;homepage&quot;:null,&quot;documentation&quot;:null,&quot;edition&quot;:&quot;2018&quot;,&quot;links&quot;:null,&quot;default_run&quot;:null,&quot;rust_version&quot;:null}],&quot;workspace_members&quot;:[&quot;path+file:///build/source/test/rust-pure-library#0.1.0&quot;],&quot;workspace_default_members&quot;:[&quot;path+file:///build/source/test/rust-pure-library#0.1.0&quot;],&quot;resolve&quot;:null,&quot;target_directory&quot;:&quot;/build/source/test/rust-pure-library/target&quot;,&quot;build_directory&quot;:&quot;/build/source/test/rust-pure-library/target&quot;,&quot;version&quot;:1,&quot;workspace_root&quot;:&quot;/build/source/test/rust-pure-library&quot;,&quot;metadata&quot;:null}
----------------------------- Captured stderr call -----------------------------
error: failed to get `either` as a dependency of package `rust-pure-library v0.1.0 (/build/source/test/rust-pure-library)`

Caused by:
  download of config.json failed

Caused by:
  failed to download from `https://index.crates.io/config.json`

Caused by:
  [6] Could not resolve hostname (Could not resolve host: index.crates.io)
=========================== short test summary info ============================
FAILED test/test_build.py::test_build_and_test_package - assert not 101
FAILED test/test_build.py::test_skip_pure_library_package - assert not 101
========================= 2 failed, 9 passed in 23.86s =========================</pre>

python314Packages.colcon-cargo
<pre>E               assert not 101

test/test_build.py:250: AssertionError
----------------------------- Captured stdout call -----------------------------
{&quot;packages&quot;:[{&quot;name&quot;:&quot;rust-pure-library&quot;,&quot;version&quot;:&quot;0.1.0&quot;,&quot;id&quot;:&quot;path+file:///build/source/test/rust-pure-library#0.1.0&quot;,&quot;license&quot;:null,&quot;license_file&quot;:null,&quot;description&quot;:null,&quot;source&quot;:null,&quot;dependencies&quot;:[{&quot;name&quot;:&quot;either&quot;,&quot;source&quot;:&quot;registry+https://github.com/rust-lang/crates.io-index&quot;,&quot;req&quot;:&quot;^1.13.0&quot;,&quot;kind&quot;:null,&quot;rename&quot;:null,&quot;optional&quot;:false,&quot;uses_default_features&quot;:true,&quot;features&quot;:[],&quot;target&quot;:null,&quot;registry&quot;:null}],&quot;targets&quot;:[{&quot;kind&quot;:[&quot;lib&quot;],&quot;crate_types&quot;:[&quot;lib&quot;],&quot;name&quot;:&quot;rust_pure_library&quot;,&quot;src_path&quot;:&quot;/build/source/test/rust-pure-library/src/lib.rs&quot;,&quot;edition&quot;:&quot;2018&quot;,&quot;doc&quot;:true,&quot;doctest&quot;:true,&quot;test&quot;:true},{&quot;kind&quot;:[&quot;bench&quot;],&quot;crate_types&quot;:[&quot;bin&quot;],&quot;name&quot;:&quot;bench&quot;,&quot;src_path&quot;:&quot;/build/source/test/rust-pure-library/benches/bench.rs&quot;,&quot;edition&quot;:&quot;2018&quot;,&quot;doc&quot;:false,&quot;doctest&quot;:false,&quot;test&quot;:false}],&quot;features&quot;:{},&quot;manifest_path&quot;:&quot;/build/source/test/rust-pure-library/Cargo.toml&quot;,&quot;metadata&quot;:null,&quot;publish&quot;:null,&quot;authors&quot;:[&quot;Test&lt;test@test.com&gt;&quot;],&quot;categories&quot;:[],&quot;keywords&quot;:[],&quot;readme&quot;:null,&quot;repository&quot;:null,&quot;homepage&quot;:null,&quot;documentation&quot;:null,&quot;edition&quot;:&quot;2018&quot;,&quot;links&quot;:null,&quot;default_run&quot;:null,&quot;rust_version&quot;:null}],&quot;workspace_members&quot;:[&quot;path+file:///build/source/test/rust-pure-library#0.1.0&quot;],&quot;workspace_default_members&quot;:[&quot;path+file:///build/source/test/rust-pure-library#0.1.0&quot;],&quot;resolve&quot;:null,&quot;target_directory&quot;:&quot;/build/source/test/rust-pure-library/target&quot;,&quot;build_directory&quot;:&quot;/build/source/test/rust-pure-library/target&quot;,&quot;version&quot;:1,&quot;workspace_root&quot;:&quot;/build/source/test/rust-pure-library&quot;,&quot;metadata&quot;:null}
----------------------------- Captured stderr call -----------------------------
error: failed to get `either` as a dependency of package `rust-pure-library v0.1.0 (/build/source/test/rust-pure-library)`

Caused by:
  download of config.json failed

Caused by:
  failed to download from `https://index.crates.io/config.json`

Caused by:
  [6] Could not resolve hostname (Could not resolve host: index.crates.io)
=========================== short test summary info ============================
FAILED test/test_build.py::test_build_and_test_package - assert not 101
FAILED test/test_build.py::test_skip_pure_library_package - assert not 101
========================= 2 failed, 9 passed in 23.14s =========================</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.colcon-cargo
- python313Packages.colcon-cargo.dist
- python314Packages.colcon-cargo
- python314Packages.colcon-cargo.dist

  :white_check_mark: 84 packages built:

- colcon (python313Packages.colcon)
- colcon.dist (python313Packages.colcon.dist)
- python313Packages.colcon-argcomplete
- python313Packages.colcon-argcomplete.dist
- python313Packages.colcon-cd
- python313Packages.colcon-cd.dist
- python313Packages.colcon-coveragepy-result
- python313Packages.colcon-coveragepy-result.dist
- python313Packages.colcon-defaults
- python313Packages.colcon-defaults.dist
- python313Packages.colcon-devtools
- python313Packages.colcon-devtools.dist
- python313Packages.colcon-hardware-acceleration
- python313Packages.colcon-hardware-acceleration.dist
- python313Packages.colcon-installed-package-information
- python313Packages.colcon-installed-package-information.dist
- python313Packages.colcon-library-path
- python313Packages.colcon-library-path.dist
- python313Packages.colcon-metadata
- python313Packages.colcon-metadata.dist
- python313Packages.colcon-mixin
- python313Packages.colcon-mixin.dist
- python313Packages.colcon-notification
- python313Packages.colcon-notification.dist
- python313Packages.colcon-output
- python313Packages.colcon-output.dist
- python313Packages.colcon-package-information
- python313Packages.colcon-package-information.dist
- python313Packages.colcon-package-selection
- python313Packages.colcon-package-selection.dist
- python313Packages.colcon-parallel-executor
- python313Packages.colcon-parallel-executor.dist
- python313Packages.colcon-python-setup-py
- python313Packages.colcon-python-setup-py.dist
- python313Packages.colcon-recursive-crawl
- python313Packages.colcon-recursive-crawl.dist
- python313Packages.colcon-ros-domain-id-coordinator
- python313Packages.colcon-ros-domain-id-coordinator.dist
- python313Packages.colcon-test-result
- python313Packages.colcon-test-result.dist
- python313Packages.colcon-zsh
- python313Packages.colcon-zsh.dist
- python314Packages.colcon
- python314Packages.colcon-argcomplete
- python314Packages.colcon-argcomplete.dist
- python314Packages.colcon-cd
- python314Packages.colcon-cd.dist
- python314Packages.colcon-coveragepy-result
- python314Packages.colcon-coveragepy-result.dist
- python314Packages.colcon-defaults
- python314Packages.colcon-defaults.dist
- python314Packages.colcon-devtools
- python314Packages.colcon-devtools.dist
- python314Packages.colcon-hardware-acceleration
- python314Packages.colcon-hardware-acceleration.dist
- python314Packages.colcon-installed-package-information
- python314Packages.colcon-installed-package-information.dist
- python314Packages.colcon-library-path
- python314Packages.colcon-library-path.dist
- python314Packages.colcon-metadata
- python314Packages.colcon-metadata.dist
- python314Packages.colcon-mixin
- python314Packages.colcon-mixin.dist
- python314Packages.colcon-notification
- python314Packages.colcon-notification.dist
- python314Packages.colcon-output
- python314Packages.colcon-output.dist
- python314Packages.colcon-package-information
- python314Packages.colcon-package-information.dist
- python314Packages.colcon-package-selection
- python314Packages.colcon-package-selection.dist
- python314Packages.colcon-parallel-executor
- python314Packages.colcon-parallel-executor.dist
- python314Packages.colcon-python-setup-py
- python314Packages.colcon-python-setup-py.dist
- python314Packages.colcon-recursive-crawl
- python314Packages.colcon-recursive-crawl.dist
- python314Packages.colcon-ros-domain-id-coordinator
- python314Packages.colcon-ros-domain-id-coordinator.dist
- python314Packages.colcon-test-result
- python314Packages.colcon-test-result.dist
- python314Packages.colcon-zsh
- python314Packages.colcon-zsh.dist
- python314Packages.colcon.dist

---

Error logs: `aarch64-linux`

python313Packages.colcon-cargo
<pre>E               assert not 101

test/test_build.py:250: AssertionError
----------------------------- Captured stdout call -----------------------------
{&quot;packages&quot;:[{&quot;name&quot;:&quot;rust-pure-library&quot;,&quot;version&quot;:&quot;0.1.0&quot;,&quot;id&quot;:&quot;path+file:///build/source/test/rust-pure-library#0.1.0&quot;,&quot;license&quot;:null,&quot;license_file&quot;:null,&quot;description&quot;:null,&quot;source&quot;:null,&quot;dependencies&quot;:[{&quot;name&quot;:&quot;either&quot;,&quot;source&quot;:&quot;registry+https://github.com/rust-lang/crates.io-index&quot;,&quot;req&quot;:&quot;^1.13.0&quot;,&quot;kind&quot;:null,&quot;rename&quot;:null,&quot;optional&quot;:false,&quot;uses_default_features&quot;:true,&quot;features&quot;:[],&quot;target&quot;:null,&quot;registry&quot;:null}],&quot;targets&quot;:[{&quot;kind&quot;:[&quot;lib&quot;],&quot;crate_types&quot;:[&quot;lib&quot;],&quot;name&quot;:&quot;rust_pure_library&quot;,&quot;src_path&quot;:&quot;/build/source/test/rust-pure-library/src/lib.rs&quot;,&quot;edition&quot;:&quot;2018&quot;,&quot;doc&quot;:true,&quot;doctest&quot;:true,&quot;test&quot;:true},{&quot;kind&quot;:[&quot;bench&quot;],&quot;crate_types&quot;:[&quot;bin&quot;],&quot;name&quot;:&quot;bench&quot;,&quot;src_path&quot;:&quot;/build/source/test/rust-pure-library/benches/bench.rs&quot;,&quot;edition&quot;:&quot;2018&quot;,&quot;doc&quot;:false,&quot;doctest&quot;:false,&quot;test&quot;:false}],&quot;features&quot;:{},&quot;manifest_path&quot;:&quot;/build/source/test/rust-pure-library/Cargo.toml&quot;,&quot;metadata&quot;:null,&quot;publish&quot;:null,&quot;authors&quot;:[&quot;Test&lt;test@test.com&gt;&quot;],&quot;categories&quot;:[],&quot;keywords&quot;:[],&quot;readme&quot;:null,&quot;repository&quot;:null,&quot;homepage&quot;:null,&quot;documentation&quot;:null,&quot;edition&quot;:&quot;2018&quot;,&quot;links&quot;:null,&quot;default_run&quot;:null,&quot;rust_version&quot;:null}],&quot;workspace_members&quot;:[&quot;path+file:///build/source/test/rust-pure-library#0.1.0&quot;],&quot;workspace_default_members&quot;:[&quot;path+file:///build/source/test/rust-pure-library#0.1.0&quot;],&quot;resolve&quot;:null,&quot;target_directory&quot;:&quot;/build/source/test/rust-pure-library/target&quot;,&quot;build_directory&quot;:&quot;/build/source/test/rust-pure-library/target&quot;,&quot;version&quot;:1,&quot;workspace_root&quot;:&quot;/build/source/test/rust-pure-library&quot;,&quot;metadata&quot;:null}
----------------------------- Captured stderr call -----------------------------
error: failed to get `either` as a dependency of package `rust-pure-library v0.1.0 (/build/source/test/rust-pure-library)`

Caused by:
  download of config.json failed

Caused by:
  failed to download from `https://index.crates.io/config.json`

Caused by:
  [6] Could not resolve hostname (Could not resolve host: index.crates.io)
=========================== short test summary info ============================
FAILED test/test_build.py::test_build_and_test_package - assert not 101
FAILED test/test_build.py::test_skip_pure_library_package - assert not 101
========================= 2 failed, 9 passed in 22.75s =========================</pre>

python314Packages.colcon-cargo
<pre>E               assert not 101

test/test_build.py:250: AssertionError
----------------------------- Captured stdout call -----------------------------
{&quot;packages&quot;:[{&quot;name&quot;:&quot;rust-pure-library&quot;,&quot;version&quot;:&quot;0.1.0&quot;,&quot;id&quot;:&quot;path+file:///build/source/test/rust-pure-library#0.1.0&quot;,&quot;license&quot;:null,&quot;license_file&quot;:null,&quot;description&quot;:null,&quot;source&quot;:null,&quot;dependencies&quot;:[{&quot;name&quot;:&quot;either&quot;,&quot;source&quot;:&quot;registry+https://github.com/rust-lang/crates.io-index&quot;,&quot;req&quot;:&quot;^1.13.0&quot;,&quot;kind&quot;:null,&quot;rename&quot;:null,&quot;optional&quot;:false,&quot;uses_default_features&quot;:true,&quot;features&quot;:[],&quot;target&quot;:null,&quot;registry&quot;:null}],&quot;targets&quot;:[{&quot;kind&quot;:[&quot;lib&quot;],&quot;crate_types&quot;:[&quot;lib&quot;],&quot;name&quot;:&quot;rust_pure_library&quot;,&quot;src_path&quot;:&quot;/build/source/test/rust-pure-library/src/lib.rs&quot;,&quot;edition&quot;:&quot;2018&quot;,&quot;doc&quot;:true,&quot;doctest&quot;:true,&quot;test&quot;:true},{&quot;kind&quot;:[&quot;bench&quot;],&quot;crate_types&quot;:[&quot;bin&quot;],&quot;name&quot;:&quot;bench&quot;,&quot;src_path&quot;:&quot;/build/source/test/rust-pure-library/benches/bench.rs&quot;,&quot;edition&quot;:&quot;2018&quot;,&quot;doc&quot;:false,&quot;doctest&quot;:false,&quot;test&quot;:false}],&quot;features&quot;:{},&quot;manifest_path&quot;:&quot;/build/source/test/rust-pure-library/Cargo.toml&quot;,&quot;metadata&quot;:null,&quot;publish&quot;:null,&quot;authors&quot;:[&quot;Test&lt;test@test.com&gt;&quot;],&quot;categories&quot;:[],&quot;keywords&quot;:[],&quot;readme&quot;:null,&quot;repository&quot;:null,&quot;homepage&quot;:null,&quot;documentation&quot;:null,&quot;edition&quot;:&quot;2018&quot;,&quot;links&quot;:null,&quot;default_run&quot;:null,&quot;rust_version&quot;:null}],&quot;workspace_members&quot;:[&quot;path+file:///build/source/test/rust-pure-library#0.1.0&quot;],&quot;workspace_default_members&quot;:[&quot;path+file:///build/source/test/rust-pure-library#0.1.0&quot;],&quot;resolve&quot;:null,&quot;target_directory&quot;:&quot;/build/source/test/rust-pure-library/target&quot;,&quot;build_directory&quot;:&quot;/build/source/test/rust-pure-library/target&quot;,&quot;version&quot;:1,&quot;workspace_root&quot;:&quot;/build/source/test/rust-pure-library&quot;,&quot;metadata&quot;:null}
----------------------------- Captured stderr call -----------------------------
error: failed to get `either` as a dependency of package `rust-pure-library v0.1.0 (/build/source/test/rust-pure-library)`

Caused by:
  download of config.json failed

Caused by:
  failed to download from `https://index.crates.io/config.json`

Caused by:
  [6] Could not resolve hostname (Could not resolve host: index.crates.io)
=========================== short test summary info ============================
FAILED test/test_build.py::test_build_and_test_package - assert not 101
FAILED test/test_build.py::test_skip_pure_library_package - assert not 101
========================= 2 failed, 9 passed in 22.19s =========================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.colcon-cargo
- python313Packages.colcon-cargo.dist
- python314Packages.colcon-cargo
- python314Packages.colcon-cargo.dist

  :white_check_mark: 84 packages built:

- colcon (python313Packages.colcon)
- colcon.dist (python313Packages.colcon.dist)
- python313Packages.colcon-argcomplete
- python313Packages.colcon-argcomplete.dist
- python313Packages.colcon-cd
- python313Packages.colcon-cd.dist
- python313Packages.colcon-coveragepy-result
- python313Packages.colcon-coveragepy-result.dist
- python313Packages.colcon-defaults
- python313Packages.colcon-defaults.dist
- python313Packages.colcon-devtools
- python313Packages.colcon-devtools.dist
- python313Packages.colcon-hardware-acceleration
- python313Packages.colcon-hardware-acceleration.dist
- python313Packages.colcon-installed-package-information
- python313Packages.colcon-installed-package-information.dist
- python313Packages.colcon-library-path
- python313Packages.colcon-library-path.dist
- python313Packages.colcon-metadata
- python313Packages.colcon-metadata.dist
- python313Packages.colcon-mixin
- python313Packages.colcon-mixin.dist
- python313Packages.colcon-notification
- python313Packages.colcon-notification.dist
- python313Packages.colcon-output
- python313Packages.colcon-output.dist
- python313Packages.colcon-package-information
- python313Packages.colcon-package-information.dist
- python313Packages.colcon-package-selection
- python313Packages.colcon-package-selection.dist
- python313Packages.colcon-parallel-executor
- python313Packages.colcon-parallel-executor.dist
- python313Packages.colcon-python-setup-py
- python313Packages.colcon-python-setup-py.dist
- python313Packages.colcon-recursive-crawl
- python313Packages.colcon-recursive-crawl.dist
- python313Packages.colcon-ros-domain-id-coordinator
- python313Packages.colcon-ros-domain-id-coordinator.dist
- python313Packages.colcon-test-result
- python313Packages.colcon-test-result.dist
- python313Packages.colcon-zsh
- python313Packages.colcon-zsh.dist
- python314Packages.colcon
- python314Packages.colcon-argcomplete
- python314Packages.colcon-argcomplete.dist
- python314Packages.colcon-cd
- python314Packages.colcon-cd.dist
- python314Packages.colcon-coveragepy-result
- python314Packages.colcon-coveragepy-result.dist
- python314Packages.colcon-defaults
- python314Packages.colcon-defaults.dist
- python314Packages.colcon-devtools
- python314Packages.colcon-devtools.dist
- python314Packages.colcon-hardware-acceleration
- python314Packages.colcon-hardware-acceleration.dist
- python314Packages.colcon-installed-package-information
- python314Packages.colcon-installed-package-information.dist
- python314Packages.colcon-library-path
- python314Packages.colcon-library-path.dist
- python314Packages.colcon-metadata
- python314Packages.colcon-metadata.dist
- python314Packages.colcon-mixin
- python314Packages.colcon-mixin.dist
- python314Packages.colcon-notification
- python314Packages.colcon-notification.dist
- python314Packages.colcon-output
- python314Packages.colcon-output.dist
- python314Packages.colcon-package-information
- python314Packages.colcon-package-information.dist
- python314Packages.colcon-package-selection
- python314Packages.colcon-package-selection.dist
- python314Packages.colcon-parallel-executor
- python314Packages.colcon-parallel-executor.dist
- python314Packages.colcon-python-setup-py
- python314Packages.colcon-python-setup-py.dist
- python314Packages.colcon-recursive-crawl
- python314Packages.colcon-recursive-crawl.dist
- python314Packages.colcon-ros-domain-id-coordinator
- python314Packages.colcon-ros-domain-id-coordinator.dist
- python314Packages.colcon-test-result
- python314Packages.colcon-test-result.dist
- python314Packages.colcon-zsh
- python314Packages.colcon-zsh.dist
- python314Packages.colcon.dist

---

Error logs: `x86_64-darwin`

python313Packages.colcon-cargo
<pre>E               assert not 101

test/test_build.py:250: AssertionError
----------------------------- Captured stdout call -----------------------------
{&quot;packages&quot;:[{&quot;name&quot;:&quot;rust-pure-library&quot;,&quot;version&quot;:&quot;0.1.0&quot;,&quot;id&quot;:&quot;path+file:///nix/build/nix-18478-70543990/source/test/rust-pure-library#0.1.0&quot;,&quot;license&quot;:null,&quot;license_file&quot;:null,&quot;description&quot;:null,&quot;source&quot;:null,&quot;dependencies&quot;:[{&quot;name&quot;:&quot;either&quot;,&quot;source&quot;:&quot;registry+https://github.com/rust-lang/crates.io-index&quot;,&quot;req&quot;:&quot;^1.13.0&quot;,&quot;kind&quot;:null,&quot;rename&quot;:null,&quot;optional&quot;:false,&quot;uses_default_features&quot;:true,&quot;features&quot;:[],&quot;target&quot;:null,&quot;registry&quot;:null}],&quot;targets&quot;:[{&quot;kind&quot;:[&quot;lib&quot;],&quot;crate_types&quot;:[&quot;lib&quot;],&quot;name&quot;:&quot;rust_pure_library&quot;,&quot;src_path&quot;:&quot;/nix/build/nix-18478-70543990/source/test/rust-pure-library/src/lib.rs&quot;,&quot;edition&quot;:&quot;2018&quot;,&quot;doc&quot;:true,&quot;doctest&quot;:true,&quot;test&quot;:true},{&quot;kind&quot;:[&quot;bench&quot;],&quot;crate_types&quot;:[&quot;bin&quot;],&quot;name&quot;:&quot;bench&quot;,&quot;src_path&quot;:&quot;/nix/build/nix-18478-70543990/source/test/rust-pure-library/benches/bench.rs&quot;,&quot;edition&quot;:&quot;2018&quot;,&quot;doc&quot;:false,&quot;doctest&quot;:false,&quot;test&quot;:false}],&quot;features&quot;:{},&quot;manifest_path&quot;:&quot;/nix/build/nix-18478-70543990/source/test/rust-pure-library/Cargo.toml&quot;,&quot;metadata&quot;:null,&quot;publish&quot;:null,&quot;authors&quot;:[&quot;Test&lt;test@test.com&gt;&quot;],&quot;categories&quot;:[],&quot;keywords&quot;:[],&quot;readme&quot;:null,&quot;repository&quot;:null,&quot;homepage&quot;:null,&quot;documentation&quot;:null,&quot;edition&quot;:&quot;2018&quot;,&quot;links&quot;:null,&quot;default_run&quot;:null,&quot;rust_version&quot;:null}],&quot;workspace_members&quot;:[&quot;path+file:///nix/build/nix-18478-70543990/source/test/rust-pure-library#0.1.0&quot;],&quot;workspace_default_members&quot;:[&quot;path+file:///nix/build/nix-18478-70543990/source/test/rust-pure-library#0.1.0&quot;],&quot;resolve&quot;:null,&quot;target_directory&quot;:&quot;/nix/build/nix-18478-70543990/source/test/rust-pure-library/target&quot;,&quot;build_directory&quot;:&quot;/nix/build/nix-18478-70543990/source/test/rust-pure-library/target&quot;,&quot;version&quot;:1,&quot;workspace_root&quot;:&quot;/nix/build/nix-18478-70543990/source/test/rust-pure-library&quot;,&quot;metadata&quot;:null}
----------------------------- Captured stderr call -----------------------------
error: failed to get `either` as a dependency of package `rust-pure-library v0.1.0 (/nix/build/nix-18478-70543990/source/test/rust-pure-library)`

Caused by:
  download of config.json failed

Caused by:
  failed to download from `https://index.crates.io/config.json`

Caused by:
  [6] Could not resolve hostname (Could not resolve host: index.crates.io)
=========================== short test summary info ============================
FAILED test/test_build.py::test_build_and_test_package - assert not 101
FAILED test/test_build.py::test_skip_pure_library_package - assert not 101
========================= 2 failed, 9 passed in 53.35s =========================</pre>

python314Packages.colcon-cargo
<pre>E               assert not 101

test/test_build.py:250: AssertionError
----------------------------- Captured stdout call -----------------------------
{&quot;packages&quot;:[{&quot;name&quot;:&quot;rust-pure-library&quot;,&quot;version&quot;:&quot;0.1.0&quot;,&quot;id&quot;:&quot;path+file:///nix/build/nix-18478-70544011/source/test/rust-pure-library#0.1.0&quot;,&quot;license&quot;:null,&quot;license_file&quot;:null,&quot;description&quot;:null,&quot;source&quot;:null,&quot;dependencies&quot;:[{&quot;name&quot;:&quot;either&quot;,&quot;source&quot;:&quot;registry+https://github.com/rust-lang/crates.io-index&quot;,&quot;req&quot;:&quot;^1.13.0&quot;,&quot;kind&quot;:null,&quot;rename&quot;:null,&quot;optional&quot;:false,&quot;uses_default_features&quot;:true,&quot;features&quot;:[],&quot;target&quot;:null,&quot;registry&quot;:null}],&quot;targets&quot;:[{&quot;kind&quot;:[&quot;lib&quot;],&quot;crate_types&quot;:[&quot;lib&quot;],&quot;name&quot;:&quot;rust_pure_library&quot;,&quot;src_path&quot;:&quot;/nix/build/nix-18478-70544011/source/test/rust-pure-library/src/lib.rs&quot;,&quot;edition&quot;:&quot;2018&quot;,&quot;doc&quot;:true,&quot;doctest&quot;:true,&quot;test&quot;:true},{&quot;kind&quot;:[&quot;bench&quot;],&quot;crate_types&quot;:[&quot;bin&quot;],&quot;name&quot;:&quot;bench&quot;,&quot;src_path&quot;:&quot;/nix/build/nix-18478-70544011/source/test/rust-pure-library/benches/bench.rs&quot;,&quot;edition&quot;:&quot;2018&quot;,&quot;doc&quot;:false,&quot;doctest&quot;:false,&quot;test&quot;:false}],&quot;features&quot;:{},&quot;manifest_path&quot;:&quot;/nix/build/nix-18478-70544011/source/test/rust-pure-library/Cargo.toml&quot;,&quot;metadata&quot;:null,&quot;publish&quot;:null,&quot;authors&quot;:[&quot;Test&lt;test@test.com&gt;&quot;],&quot;categories&quot;:[],&quot;keywords&quot;:[],&quot;readme&quot;:null,&quot;repository&quot;:null,&quot;homepage&quot;:null,&quot;documentation&quot;:null,&quot;edition&quot;:&quot;2018&quot;,&quot;links&quot;:null,&quot;default_run&quot;:null,&quot;rust_version&quot;:null}],&quot;workspace_members&quot;:[&quot;path+file:///nix/build/nix-18478-70544011/source/test/rust-pure-library#0.1.0&quot;],&quot;workspace_default_members&quot;:[&quot;path+file:///nix/build/nix-18478-70544011/source/test/rust-pure-library#0.1.0&quot;],&quot;resolve&quot;:null,&quot;target_directory&quot;:&quot;/nix/build/nix-18478-70544011/source/test/rust-pure-library/target&quot;,&quot;build_directory&quot;:&quot;/nix/build/nix-18478-70544011/source/test/rust-pure-library/target&quot;,&quot;version&quot;:1,&quot;workspace_root&quot;:&quot;/nix/build/nix-18478-70544011/source/test/rust-pure-library&quot;,&quot;metadata&quot;:null}
----------------------------- Captured stderr call -----------------------------
error: failed to get `either` as a dependency of package `rust-pure-library v0.1.0 (/nix/build/nix-18478-70544011/source/test/rust-pure-library)`

Caused by:
  download of config.json failed

Caused by:
  failed to download from `https://index.crates.io/config.json`

Caused by:
  [6] Could not resolve hostname (Could not resolve host: index.crates.io)
=========================== short test summary info ============================
FAILED test/test_build.py::test_build_and_test_package - assert not 101
FAILED test/test_build.py::test_skip_pure_library_package - assert not 101
========================= 2 failed, 9 passed in 30.54s =========================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.colcon-cargo
- python313Packages.colcon-cargo.dist
- python314Packages.colcon-cargo
- python314Packages.colcon-cargo.dist

  :white_check_mark: 84 packages built:

- colcon (python313Packages.colcon)
- colcon.dist (python313Packages.colcon.dist)
- python313Packages.colcon-argcomplete
- python313Packages.colcon-argcomplete.dist
- python313Packages.colcon-cd
- python313Packages.colcon-cd.dist
- python313Packages.colcon-coveragepy-result
- python313Packages.colcon-coveragepy-result.dist
- python313Packages.colcon-defaults
- python313Packages.colcon-defaults.dist
- python313Packages.colcon-devtools
- python313Packages.colcon-devtools.dist
- python313Packages.colcon-hardware-acceleration
- python313Packages.colcon-hardware-acceleration.dist
- python313Packages.colcon-installed-package-information
- python313Packages.colcon-installed-package-information.dist
- python313Packages.colcon-library-path
- python313Packages.colcon-library-path.dist
- python313Packages.colcon-metadata
- python313Packages.colcon-metadata.dist
- python313Packages.colcon-mixin
- python313Packages.colcon-mixin.dist
- python313Packages.colcon-notification
- python313Packages.colcon-notification.dist
- python313Packages.colcon-output
- python313Packages.colcon-output.dist
- python313Packages.colcon-package-information
- python313Packages.colcon-package-information.dist
- python313Packages.colcon-package-selection
- python313Packages.colcon-package-selection.dist
- python313Packages.colcon-parallel-executor
- python313Packages.colcon-parallel-executor.dist
- python313Packages.colcon-python-setup-py
- python313Packages.colcon-python-setup-py.dist
- python313Packages.colcon-recursive-crawl
- python313Packages.colcon-recursive-crawl.dist
- python313Packages.colcon-ros-domain-id-coordinator
- python313Packages.colcon-ros-domain-id-coordinator.dist
- python313Packages.colcon-test-result
- python313Packages.colcon-test-result.dist
- python313Packages.colcon-zsh
- python313Packages.colcon-zsh.dist
- python314Packages.colcon
- python314Packages.colcon-argcomplete
- python314Packages.colcon-argcomplete.dist
- python314Packages.colcon-cd
- python314Packages.colcon-cd.dist
- python314Packages.colcon-coveragepy-result
- python314Packages.colcon-coveragepy-result.dist
- python314Packages.colcon-defaults
- python314Packages.colcon-defaults.dist
- python314Packages.colcon-devtools
- python314Packages.colcon-devtools.dist
- python314Packages.colcon-hardware-acceleration
- python314Packages.colcon-hardware-acceleration.dist
- python314Packages.colcon-installed-package-information
- python314Packages.colcon-installed-package-information.dist
- python314Packages.colcon-library-path
- python314Packages.colcon-library-path.dist
- python314Packages.colcon-metadata
- python314Packages.colcon-metadata.dist
- python314Packages.colcon-mixin
- python314Packages.colcon-mixin.dist
- python314Packages.colcon-notification
- python314Packages.colcon-notification.dist
- python314Packages.colcon-output
- python314Packages.colcon-output.dist
- python314Packages.colcon-package-information
- python314Packages.colcon-package-information.dist
- python314Packages.colcon-package-selection
- python314Packages.colcon-package-selection.dist
- python314Packages.colcon-parallel-executor
- python314Packages.colcon-parallel-executor.dist
- python314Packages.colcon-python-setup-py
- python314Packages.colcon-python-setup-py.dist
- python314Packages.colcon-recursive-crawl
- python314Packages.colcon-recursive-crawl.dist
- python314Packages.colcon-ros-domain-id-coordinator
- python314Packages.colcon-ros-domain-id-coordinator.dist
- python314Packages.colcon-test-result
- python314Packages.colcon-test-result.dist
- python314Packages.colcon-zsh
- python314Packages.colcon-zsh.dist
- python314Packages.colcon.dist

---

Error logs: `aarch64-darwin`

python313Packages.colcon-cargo
<pre>E               assert not 101

test/test_build.py:250: AssertionError
----------------------------- Captured stdout call -----------------------------
{&quot;packages&quot;:[{&quot;name&quot;:&quot;rust-pure-library&quot;,&quot;version&quot;:&quot;0.1.0&quot;,&quot;id&quot;:&quot;path+file:///nix/build/nix-3785-3362659183/source/test/rust-pure-library#0.1.0&quot;,&quot;license&quot;:null,&quot;license_file&quot;:null,&quot;description&quot;:null,&quot;source&quot;:null,&quot;dependencies&quot;:[{&quot;name&quot;:&quot;either&quot;,&quot;source&quot;:&quot;registry+https://github.com/rust-lang/crates.io-index&quot;,&quot;req&quot;:&quot;^1.13.0&quot;,&quot;kind&quot;:null,&quot;rename&quot;:null,&quot;optional&quot;:false,&quot;uses_default_features&quot;:true,&quot;features&quot;:[],&quot;target&quot;:null,&quot;registry&quot;:null}],&quot;targets&quot;:[{&quot;kind&quot;:[&quot;lib&quot;],&quot;crate_types&quot;:[&quot;lib&quot;],&quot;name&quot;:&quot;rust_pure_library&quot;,&quot;src_path&quot;:&quot;/nix/build/nix-3785-3362659183/source/test/rust-pure-library/src/lib.rs&quot;,&quot;edition&quot;:&quot;2018&quot;,&quot;doc&quot;:true,&quot;doctest&quot;:true,&quot;test&quot;:true},{&quot;kind&quot;:[&quot;bench&quot;],&quot;crate_types&quot;:[&quot;bin&quot;],&quot;name&quot;:&quot;bench&quot;,&quot;src_path&quot;:&quot;/nix/build/nix-3785-3362659183/source/test/rust-pure-library/benches/bench.rs&quot;,&quot;edition&quot;:&quot;2018&quot;,&quot;doc&quot;:false,&quot;doctest&quot;:false,&quot;test&quot;:false}],&quot;features&quot;:{},&quot;manifest_path&quot;:&quot;/nix/build/nix-3785-3362659183/source/test/rust-pure-library/Cargo.toml&quot;,&quot;metadata&quot;:null,&quot;publish&quot;:null,&quot;authors&quot;:[&quot;Test&lt;test@test.com&gt;&quot;],&quot;categories&quot;:[],&quot;keywords&quot;:[],&quot;readme&quot;:null,&quot;repository&quot;:null,&quot;homepage&quot;:null,&quot;documentation&quot;:null,&quot;edition&quot;:&quot;2018&quot;,&quot;links&quot;:null,&quot;default_run&quot;:null,&quot;rust_version&quot;:null}],&quot;workspace_members&quot;:[&quot;path+file:///nix/build/nix-3785-3362659183/source/test/rust-pure-library#0.1.0&quot;],&quot;workspace_default_members&quot;:[&quot;path+file:///nix/build/nix-3785-3362659183/source/test/rust-pure-library#0.1.0&quot;],&quot;resolve&quot;:null,&quot;target_directory&quot;:&quot;/nix/build/nix-3785-3362659183/source/test/rust-pure-library/target&quot;,&quot;build_directory&quot;:&quot;/nix/build/nix-3785-3362659183/source/test/rust-pure-library/target&quot;,&quot;version&quot;:1,&quot;workspace_root&quot;:&quot;/nix/build/nix-3785-3362659183/source/test/rust-pure-library&quot;,&quot;metadata&quot;:null}
----------------------------- Captured stderr call -----------------------------
error: failed to get `either` as a dependency of package `rust-pure-library v0.1.0 (/nix/build/nix-3785-3362659183/source/test/rust-pure-library)`

Caused by:
  download of config.json failed

Caused by:
  failed to download from `https://index.crates.io/config.json`

Caused by:
  [6] Could not resolve hostname (Could not resolve host: index.crates.io)
=========================== short test summary info ============================
FAILED test/test_build.py::test_build_and_test_package - assert not 101
FAILED test/test_build.py::test_skip_pure_library_package - assert not 101
========================= 2 failed, 9 passed in 25.22s =========================</pre>

python314Packages.colcon-cargo
<pre>E               assert not 101

test/test_build.py:250: AssertionError
----------------------------- Captured stdout call -----------------------------
{&quot;packages&quot;:[{&quot;name&quot;:&quot;rust-pure-library&quot;,&quot;version&quot;:&quot;0.1.0&quot;,&quot;id&quot;:&quot;path+file:///nix/build/nix-3785-3362659198/source/test/rust-pure-library#0.1.0&quot;,&quot;license&quot;:null,&quot;license_file&quot;:null,&quot;description&quot;:null,&quot;source&quot;:null,&quot;dependencies&quot;:[{&quot;name&quot;:&quot;either&quot;,&quot;source&quot;:&quot;registry+https://github.com/rust-lang/crates.io-index&quot;,&quot;req&quot;:&quot;^1.13.0&quot;,&quot;kind&quot;:null,&quot;rename&quot;:null,&quot;optional&quot;:false,&quot;uses_default_features&quot;:true,&quot;features&quot;:[],&quot;target&quot;:null,&quot;registry&quot;:null}],&quot;targets&quot;:[{&quot;kind&quot;:[&quot;lib&quot;],&quot;crate_types&quot;:[&quot;lib&quot;],&quot;name&quot;:&quot;rust_pure_library&quot;,&quot;src_path&quot;:&quot;/nix/build/nix-3785-3362659198/source/test/rust-pure-library/src/lib.rs&quot;,&quot;edition&quot;:&quot;2018&quot;,&quot;doc&quot;:true,&quot;doctest&quot;:true,&quot;test&quot;:true},{&quot;kind&quot;:[&quot;bench&quot;],&quot;crate_types&quot;:[&quot;bin&quot;],&quot;name&quot;:&quot;bench&quot;,&quot;src_path&quot;:&quot;/nix/build/nix-3785-3362659198/source/test/rust-pure-library/benches/bench.rs&quot;,&quot;edition&quot;:&quot;2018&quot;,&quot;doc&quot;:false,&quot;doctest&quot;:false,&quot;test&quot;:false}],&quot;features&quot;:{},&quot;manifest_path&quot;:&quot;/nix/build/nix-3785-3362659198/source/test/rust-pure-library/Cargo.toml&quot;,&quot;metadata&quot;:null,&quot;publish&quot;:null,&quot;authors&quot;:[&quot;Test&lt;test@test.com&gt;&quot;],&quot;categories&quot;:[],&quot;keywords&quot;:[],&quot;readme&quot;:null,&quot;repository&quot;:null,&quot;homepage&quot;:null,&quot;documentation&quot;:null,&quot;edition&quot;:&quot;2018&quot;,&quot;links&quot;:null,&quot;default_run&quot;:null,&quot;rust_version&quot;:null}],&quot;workspace_members&quot;:[&quot;path+file:///nix/build/nix-3785-3362659198/source/test/rust-pure-library#0.1.0&quot;],&quot;workspace_default_members&quot;:[&quot;path+file:///nix/build/nix-3785-3362659198/source/test/rust-pure-library#0.1.0&quot;],&quot;resolve&quot;:null,&quot;target_directory&quot;:&quot;/nix/build/nix-3785-3362659198/source/test/rust-pure-library/target&quot;,&quot;build_directory&quot;:&quot;/nix/build/nix-3785-3362659198/source/test/rust-pure-library/target&quot;,&quot;version&quot;:1,&quot;workspace_root&quot;:&quot;/nix/build/nix-3785-3362659198/source/test/rust-pure-library&quot;,&quot;metadata&quot;:null}
----------------------------- Captured stderr call -----------------------------
error: failed to get `either` as a dependency of package `rust-pure-library v0.1.0 (/nix/build/nix-3785-3362659198/source/test/rust-pure-library)`

Caused by:
  download of config.json failed

Caused by:
  failed to download from `https://index.crates.io/config.json`

Caused by:
  [6] Could not resolve hostname (Could not resolve host: index.crates.io)
=========================== short test summary info ============================
FAILED test/test_build.py::test_build_and_test_package - assert not 101
FAILED test/test_build.py::test_skip_pure_library_package - assert not 101
========================= 2 failed, 9 passed in 23.64s =========================</pre>
