From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkmm3: 3.24.10 -> 3.24.11
Date: Fri, 30 Oct 2026 22:31:39 +0000
Message-ID: <561522.c6534884120@nixpkgs.nixlore.dev>
In-Reply-To: <561522@nixpkgs.nixlore.dev>
References: <561522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561522#issuecomment-6534884120
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 561522`
Commit: [`0ff60dce5c6923c73e498801890cea8295357562`](https://github.com/NixOS/nixpkgs/commit/0ff60dce5c6923c73e498801890cea8295357562) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0ff60dce5c6923c73e498801890cea8295357562..pull/561522/head))
Merge: [`fbe9bb0c33dc31a1a0832f4bdc19e0bc5b4ce52e`](https://github.com/NixOS/nixpkgs/commit/fbe9bb0c33dc31a1a0832f4bdc19e0bc5b4ce52e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41113327712/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8v4xl1v236y6wkiz3qind3x3spv5wv56-inkscape-1.4.4-man \
  /nix/store/0543vgbri5g25g43vv833vm5ifj70fjr-gmetronome-0.4.2 \
  /nix/store/cqiygv1xd0lb1z66385xwnq92894haip-asciidoc-full-with-plugins-10.2.1 \
  /nix/store/3sag868zbdn54ia9q64ib9mw6h7xr31b-clevis-22-man \
  /nix/store/avd3iqpcbqzf4klpvv17f6lyz1203j44-cpu-x-5.4.0 \
  /nix/store/k91yrvd9bb4hgq8a59g54d9v6721na7m-catppuccin-cursors-2.0.0-mochaDark \
  /nix/store/vslfpbhbp2kafg9031gjkg8y9s72lvjk-python3.14-diagrams-0.25.1 \
  /nix/store/2h5w8drr5xasdml673lrl4qyg4a36nx3-trillian-im-6.3.0.2 \
  /nix/store/grj62hg0axsq06bynbrqm3lqlp0kcf44-art-1.26.9 \
  /nix/store/g95shwszy0389pv7wjdrymhi89zl548m-hypr-1.1.3-unstable-2023-01-26 \
  /nix/store/3gzc9m7vsm7axhm2b3gl01cqgczspnvg-catppuccin-cursors-2.0.0-latteLight \
  /nix/store/ccf1xm75z11dbfxsb703lawwaw0y16b9-astroid-0.17 \
  /nix/store/gfkspnici8k01zy8bb81f5lk12sk7awq-catppuccin-cursors-2.0.0-latteRed \
  /nix/store/j88645l9v5gabmysdq9qgqffaxka70vb-catppuccin-cursors-2.0.0-mochaSapphire \
  /nix/store/ll1080bj2s3hh93y70wrvc0nyw8a3pnn-numix-cursor-theme-1.2 \
  /nix/store/k68zqw88awa0h0fd6sr3q98ry7zasff5-wf-shell-0.10.0-man \
  /nix/store/agg225f32r4k5bgbv9aqnq013fy4vpxf-pdftowrite-2021.05.03 \
  /nix/store/2py9s71h4cy66yi3kywpb96cdkx3x6ly-jstest-gtk-0.1.1-unstable-2025-04-03 \
  /nix/store/ihpbq865zamzxh50giyavpm2k669ps7c-tang-15-man \
  /nix/store/y51d7dj8qigrf940sn9knw15ds89hnv1-horizon-eda-2.7.2 \
  /nix/store/dzjc1k285ynrxsk38flwgc7gyc5h6hk8-asciidoc-full-10.2.1-dist \
  /nix/store/9cf08p8rkxia3hdfxip72pri3fgp383a-catppuccin-cursors-2.0.0-mochaRed \
  /nix/store/8fc9xxd79640by613rqvsp59jkcdfxkn-catppuccin-cursors-2.0.0-macchiatoTeal \
  /nix/store/64sxrvs7k75654b898cmiba7rd6svhjb-catppuccin-cursors-2.0.0-latteLavender \
  /nix/store/6paic3pxzjj9gvhwz2acn4pfwk6xjb1k-catppuccin-cursors-2.0.0-mochaBlue \
  /nix/store/amsvn1cnzkvm8frdj5yswlgcn6d6xswv-catppuccin-cursors-2.0.0-frappeMauve \
  /nix/store/b02pszswcr46n07ay70jp03jh3047251-hackneyed-0.9.3 \
  /nix/store/lx1npjmpnpz586wmza4xwk3wm53wcgc1-catppuccin-cursors-2.0.0-latteTeal \
  /nix/store/ly2fhhz62v5iw9v3hdbzyvjfqys636l3-paprefs-1.2 \
  /nix/store/cfbwfdpac50rp93rrpglxv6c81vqpi30-fim-0.7 \
  /nix/store/plsjj0fjvzrd6hrv1rfxidk42b80cf77-wpa_gui-2.12 \
  /nix/store/8v4xl1v236y6wkiz3qind3x3spv5wv56-inkscape-1.4.4-man \
  /nix/store/ci1f0y62ipj0fdi1m7gi1wdhv1jzymgx-gparted-1.8.1 \
  /nix/store/inclkijg9kx575can6gl363b1wpivay9-lyra-cursors-0-unstable-2021-12-04 \
  /nix/store/wan06i0pf2s0jk66y9p1qcr9nd5za8nj-dblatex-full-0.3.12 \
  /nix/store/ijhxjp9fwsgqir615d1kqnawbk1x9zvh-python3.13-osc-diagram-unstable-2023-08-07-dist \
  /nix/store/iigsnf54jrkww8dzlynqap0hxh8y7wd3-mate-system-monitor-1.28.1 \
  /nix/store/dcg19pk8chqk27i8hlz9c3jqkxvz4b8s-litebrowser-0-unstable-2024-02-25 \
  /nix/store/19ikch5si8by1py0d64zzj86152xvn7m-k40-whisperer-0.71 \
  /nix/store/a8l9n3zk6vam5n52zfx66w5skbik5y55-inkscape-1.4.4 \
  /nix/store/jm2mqc2w1pq9ikbhwm5v01agdklszns8-catppuccin-cursors-2.0.0-macchiatoGreen \
  /nix/store/lzivdpzjl5izaivzjmk1l2b5nj5dm7c1-workrave-1.10.54 \
  /nix/store/w7zbpmrlzzs29bqd3xk43bwrh7zsmm1b-python3.13-osc-diagram-unstable-2023-08-07 \
  /nix/store/f8rma7izvlfyh2j474b2sfglb1fghm1v-catppuccin-cursors-2.0.0-latteFlamingo \
  /nix/store/v3pvdfga57iairvamsfi2vqlhb2b1jsb-catppuccin-cursors-2.0.0-frappeRosewater \
  /nix/store/m99j8is1caipp1ipd80yw5k3hicy5vrz-uhhyou-plugins-0.71.0 \
  /nix/store/n9n1bhglw4kacx6xx8j4828n2m3j72wm-catppuccin-cursors-2.0.0-frappeYellow \
  /nix/store/ww98qygm6xm500p7788knjg5r6fv2bap-catppuccin-cursors-2.0.0-latteSapphire \
  /nix/store/2c5ab7y1586ffvh3gf0j21371d1g3789-gimagereader-3.4.4 \
  /nix/store/6i6ya3yp4fd95idsfcv9350ifgkyc0w5-catppuccin-cursors-2.0.0-macchiatoYellow \
  /nix/store/h8kwhfm4dayrn07n6as0iz5fi0ayjbm3-catppuccin-cursors-2.0.0-macchiatoLight \
  /nix/store/d4xmg80cqqk25hb0wribq5pqgqjfhwcy-gsmartcontrol-2.0.2 \
  /nix/store/c6nlkww8rsih0j1bcvwakbs1id9yz6kh-catppuccin-cursors-2.0.0-mochaTeal \
  /nix/store/iy4jwjqkvbmrzzl65n4j3cmjhz483mg6-mate-utils-1.28.3-man \
  /nix/store/grjwrzmqxxcavhcc28mdb7dr1nsnvfq6-catppuccin-cursors-2.0.0-frappeDark \
  /nix/store/af9bsbpfnkhakjprax1b2rkncfzpxvm6-catppuccin-cursors-2.0.0-latteMaroon \
  /nix/store/1fxwd88r1jchasx6cvj6k1gbig0nkmwx-adapta-gtk-theme-3.95.0.11 \
  /nix/store/70x3b7xv1730xy4wnibs8nav60h7621a-mate-panel-with-applets-1.28.7 \
  /nix/store/lma3n7gb71jva71x3m3jgs7yyqzk0pl9-catppuccin-cursors-2.0.0-frappeLavender \
  /nix/store/fbwhwfhzlwlkjmyz601kqi1snln64zvy-catppuccin-cursors-2.0.0-frappeMaroon \
  /nix/store/b5hss1ph2vrar7xxxp8w63ix2xm6y0pb-arx-libertatis-1.2.1 \
  /nix/store/3r4wspw2xr3mdni7qdagkrrv7b388pfg-usbkvm-0.3.1 \
  /nix/store/vpm2y31zga81l7mvjvx92qbzqwlszlf2-find-billy-1.1.0 \
  /nix/store/j607p58rsw6d94ngizh90qq6rpjjgbny-mate-panel-with-applets-1.28.7-man \
  /nix/store/9jmfks8lzr0jgbdlglix86pf30f0y282-catppuccin-cursors-2.0.0-latteMauve \
  /nix/store/rzjy6zds8azs16c88k3a8f6p3ga6032j-catppuccin-cursors-2.0.0-macchiatoPeach \
  /nix/store/3wi0c0lgx4y6rqjkwv2vdy00jfdcnn6w-catppuccin-cursors-2.0.0-mochaMaroon \
  /nix/store/kxyjckh3z7va9gljjyc1jvlfpy6aqzq3-python3.14-osc-diagram-unstable-2023-08-07 \
  /nix/store/mqv2iamwzkvpg5z5fi8gq7ddi740wlwk-open-vm-tools-13.1.0-dev \
  /nix/store/xw50dd5dlibkpdbg5w0mjxaav5ijbcsq-gobby-0.6.0 \
  /nix/store/z4ay859byf105q9zgmxi6msrcj48ad8y-powermode-indicator-0-unstable-2024-07-13 \
  /nix/store/0pq4mllr575sdnb3lsly94wd116rpnzr-volantes-cursors-2022-08-27 \
  /nix/store/pmd1g1dgrq0kzl861mb1p1jk7d8vlfy3-textext-1.13.0-dist \
  /nix/store/7f19wlznw2pqqlb9zqh6hdxm64rcw9pf-python3.13-diagrams-0.25.1-dist \
  /nix/store/lw43ln3p2qbcddvc7k90prvi4iw0vyn5-catppuccin-cursors-2.0.0-frappePeach \
  /nix/store/s6pri63xfj6wby1fxn88by2d3wsf3yw1-catppuccin-cursors-2.0.0-mochaRosewater \
  /nix/store/kxkp8vgac0cakj8ld2ws1lkdx688qhni-iso-flags-0-unstable-2020-01-18 \
  /nix/store/3wjcc1qishsbqgmb7f7d569syx63kyry-catppuccin-cursors-2.0.0-frappeTeal \
  /nix/store/s78ja79p5aaa8svkhgzldxfjv3i9gmnw-pulseeffects-4.8.7-unstable-2024-09-17 \
  /nix/store/qn8imimxbfyqfyfz5r9bzdiahy4hx7bd-rawtherapee-5.13 \
  /nix/store/jkha58v44h1slcn09wg4sbp5mh26pjcw-gparted-1.8.1 \
  /nix/store/xm8cmb8isf52a0v5j69lcgghzkz764p1-catppuccin-cursors-2.0.0-frappePink \
  /nix/store/zlazkf7vgbg27x3d9hpaabgz1nlr4080-gimagereader-3.4.4 \
  /nix/store/789g8a1x8h16v6mx3982l48w9gl6hsk0-disorderfs-0.7.0 \
  /nix/store/iqr0sqglgqibmqvxv7zhxv1yrnggzka4-convertx-0.20.0 \
  /nix/store/w6hsglpsb4p87m1hp2dfya7nvhg4jl34-python3.14-osc-diagram-unstable-2023-08-07-dist \
  /nix/store/g71gifq8py9rf7vws447q950hw53484x-catppuccin-cursors-2.0.0-frappeLight \
  /nix/store/gvc90088kr474zrxbm4qvm6zzk9hhsba-gtkmm-3.24.11-dev \
  /nix/store/9maiy1d7gxppg7j3g14zd0faz5v4svb7-breeze-hacked-cursor-theme-0-unstable-2024-01-28 \
  /nix/store/jggr11anwksx3bk01p58kslrfzcj3whk-catppuccin-cursors-2.0.0-mochaSky \
  /nix/store/yd372zdmwwc9fip35d58qzm4pj7far7d-wcm-0.10.0 \
  /nix/store/z7i3dyc7zmr5dnm0zy705ysw6mvilvyj-catppuccin-cursors-2.0.0-frappeRed \
  /nix/store/xwfxz7lpj8s5nvihjj59h6jrj3a9mc9g-catppuccin-cursors-2.0.0-macchiatoMaroon \
  /nix/store/835j5jcn3aay9p7qn0gpdm0f3wx9lk90-photoprism-261007-65faaae5d \
  /nix/store/ri8n0i20i7f1fn7rm7mzacwa7969j8w9-catppuccin-cursors-2.0.0-lattePeach \
  /nix/store/fq4k237jna4m3jhq72nqvhq8b1hlvyv5-catppuccin-cursors-2.0.0-macchiatoDark \
  /nix/store/130lkjrkm986lx2wjvm7q7ynjnyp31qj-cinnamon-screensaver-6.6.1 \
  /nix/store/3hx7g5g08z67q6bh8wasz81s7d30xjkz-python3.13-diagrams-0.25.1 \
  /nix/store/fz74cqsx53g1xjf4d8ln7cljzppwz1ni-catppuccin-cursors-2.0.0-mochaLight \
  /nix/store/ryrggvy8rxr02jdvrlx9853il1cb4hpi-mate-utils-1.28.3 \
  /nix/store/li64lhii6ypkhyn4dnpxdlackz0yp9wq-catppuccin-cursors-2.0.0-mochaFlamingo \
  /nix/store/f5sg5r4qz1a39njqv2dkgap7qr1v6nx2-mysql-workbench-8.0.46 \
  /nix/store/cvbpal2gxy67rmajhzlhyypq519aa274-pdftowrite-2021.05.03-dist \
  /nix/store/gpr4rvhj01xhk89h2rvwzjcnz9m3gi0a-litemdview-0.0.32 \
  /nix/store/qlbcxkkby6vqzcbmj4cb786aysw5z6mz-wf-shell-0.10.0 \
  /nix/store/fbp9grxyrz1ij5bp2bnqphbfj4dn3l0f-synfigstudio-1.5.5 \
  /nix/store/43bgmswgik7610vawxj14vl1hbp2rqyk-catppuccin-cursors-2.0.0-mochaMauve \
  /nix/store/x33pjrwacykjp9iapcrcsd4xlazwz7i7-python3.14-horizon-eda-2.7.2 \
  /nix/store/00x2mlzi95cva670fzwrdi5dj6bq0rgj-catppuccin-cursors-2.0.0-mochaPink \
  /nix/store/5hmz6f2k9zs1filp3vygcivnmf3bp8hy-gtkspellmm-3.0.5 \
  /nix/store/wwqi4mnqlbk1sp4s3zv382svyk03xnv1-rep-0.2.2 \
  /nix/store/7dnfr88i993dhpvsgqdhhsnhsw7dhdm6-catppuccin-cursors-2.0.0-lattePink \
  /nix/store/8rz29lzp8wlggxn8n7zkq7vhj2n3rnbn-catppuccin-cursors-2.0.0-frappeBlue \
  /nix/store/kv7ysxybzk330rfjgkpixzr2pvh1hx8z-catppuccin-cursors-2.0.0-macchiatoMauve \
  /nix/store/8z3g3hkicm6sk2byd2pa1hprlzfb30h9-catppuccin-cursors-2.0.0-mochaYellow \
  /nix/store/9430qnfkrrfda644jdnk03djy6ggppid-catppuccin-cursors-2.0.0-latteSky \
  /nix/store/6bm7f7z5gn74lmbnhfplfhksph2spnnq-catppuccin-cursors-2.0.0-macchiatoPink \
  /nix/store/kcj4skwbs7hgc2cpjl7b1zmmlnq6lkfi-catppuccin-cursors-2.0.0-latteYellow \
  /nix/store/1qj641xmnm5891jpqiz5sm1c2g72f5aw-subtitleeditor-0.56.2 \
  /nix/store/mfzpybm1n6887l1by67bl10q9z7n4xr5-pdfchain-0.4.4.2 \
  /nix/store/ky6vdvwnl1m5m1w80g6y1xw0mgplcrdv-abaddon-0.2.4 \
  /nix/store/fp171v406vq983pxmcj52dx6sfp8dj5x-python3.14-diagrams-as-code-0.0.4 \
  /nix/store/kby7yhn95pxsf6smdi58iwq5l1z25if7-solvespace-3.2 \
  /nix/store/6jwqs8rrdmvk83l2gmbdy6fpsxbj6xqq-gtksourceviewmm-3.21.3 \
  /nix/store/yfkv6zgv7k6vxq02234h4rrgmysyp9br-python3.14-diagrams-as-code-0.0.4-dist \
  /nix/store/fm6xy0y2pmawlyskm7r2008bfwnyjg04-clevis-22 \
  /nix/store/ghaj5vk8wx3rry4sc16vv9da0zqwfziy-dablin-1.16.1 \
  /nix/store/5rwg3spdvs4lgdk13ng4g2ag7b19xxrz-nwg-launchers-0.7.1.1 \
  /nix/store/am21m1gmfjy1ajv0a0ylgrv7bz1mydp0-catppuccin-cursors-2.0.0-frappeGreen \
  /nix/store/zy48vlk5rbppgak5pykgdcpagjn32i19-catppuccin-cursors-2.0.0-macchiatoSky \
  /nix/store/dick51b7sc39wyjr611ryy82jxd3cpbm-snes9x-gtk-1.63 \
  /nix/store/jkxk35gmx1cfy74br62g2qhvl8p38q45-catppuccin-cursors-2.0.0-macchiatoFlamingo \
  /nix/store/fpa2w30g7a19a1wff81sbrlzc0338vqk-tang-15 \
  /nix/store/7a9z7cvw129fhg8157q5aad466aa5q90-capitaine-cursors-4 \
  /nix/store/qzcl5x5xaa4shqbqwd333di06dy7q00l-catppuccin-cursors-2.0.0-latteDark \
  /nix/store/9bhic3c4zyir3xxh3m1jhqa1na6gfdgn-iso-flags-0-unstable-2020-01-18 \
  /nix/store/ycq4k0p43b6bfdyg51hshswbl0qacmjf-asciidoc-full-10.2.1 \
  /nix/store/k55spdc17qwp3r847giaz2n0w3mmmc98-catppuccin-cursors-2.0.0-frappeSapphire \
  /nix/store/rqgchd51yvqhbl2s26fvhm4fs5rswcvi-open-vm-tools-13.1.0 \
  /nix/store/9zqdc52r9i3abw8021ryd8i1ghj3d1ng-waybar-0.15.0 \
  /nix/store/p7j7yaqwmy9bbs6a20gs9p5jl49ayr5b-python3.14-diagrams-0.25.1-dist \
  /nix/store/x7vqafkk0cvlqx29psskwn7v5wsa9bxp-gtkmm-3.24.11 \
  /nix/store/xas8ds0nq3kh9ibf5p4xdl0wsvziyw70-gigedit-1.2.1 \
  /nix/store/6spk4djpgf84nyvlbw0mbglk49nn1pd2-catppuccin-cursors-2.0.0-macchiatoBlue \
  /nix/store/w8r1asscgl83d8918j749h7hlnq28x00-hikounomizu-1.1 \
  /nix/store/67byqa2f0wdp9g4s1q8ggyx37bvmwkah-guitarix-0.47.0 \
  /nix/store/k185rzgrkhjlhxfqxvh0f263pqf383jc-catppuccin-cursors-2.0.0-latteRosewater \
  /nix/store/bagz7nr01ams49phpfqqlwxr695m6g3q-deadbeef-lyricbar-plugin-0.1-unstable-2019-01-29 \
  /nix/store/dflpg5l4cl6gndww79bmvym24al97ip2-wayfire-plugins-extra-0.10.0 \
  /nix/store/2s771jv8r9ns37ja14d2k7vfg98nw3sc-catppuccin-cursors-2.0.0 \
  /nix/store/hc3h6xyjy7m34pf2h8v0y68aja1xj2ch-catppuccin-cursors-2.0.0-mochaPeach \
  /nix/store/k9kdy6ls6bas7k05bx65zb2wxz8344yf-catppuccin-cursors-2.0.0-frappeFlamingo \
  /nix/store/hy7xp6c6l4g0dm9c9j62qq0j17i05flq-catppuccin-cursors-2.0.0-latteBlue \
  /nix/store/bi4mpmkzcd2vnjj3zf3djh2i70p52y58-goocanvasmm-1.90.11 \
  /nix/store/wkw4nmadg9vl5f246rwy9imrryawcvp7-python3.13-horizon-eda-2.7.2 \
  /nix/store/njvfdnblzd7g5z74pjbgg0vzxdhik59q-textext-1.13.0 \
  /nix/store/7qw85g8sjjny7129nhizhfzalykm749r-inkscape-with-extensions-1.4.4 \
  /nix/store/87ap7ik58wgapwh5lmzziidzz06glnpa-material-cursors-0-unstable-2023-11-30 \
  /nix/store/yc32q262x8073hp5wwkf09sd5hshbw1v-catppuccin-cursors-2.0.0-macchiatoRed \
  /nix/store/pgwk69c8hsqk34jzdc1lb2qgq8sm307y-asciidoc-full-with-plugins-10.2.1-dist \
  /nix/store/nigy0d6b0iak4zj2f0wgbfm7a8l0rnk8-wsysmon-0.1.0 \
  /nix/store/fgc58acs2sf1cr37phg65c4lvg7diy37-cherrytree-1.7.2 \
  /nix/store/2v9mzvha53m6dij970vmhd707glmfpq7-arc-theme-20221218-unstable-2025-10-18 \
  /nix/store/w0lm1xcls868ds346q5d558jpimw61vc-luksmeta-10 \
  /nix/store/vyw9859yzhbmig3c035k96iijyysm6xr-catppuccin-cursors-2.0.0-mochaGreen \
  /nix/store/k745xipkb674jkrjx8730sn09jg8hynh-catppuccin-cursors-2.0.0-macchiatoLavender \
  /nix/store/95wbim36b6hjfsgpxcj3z5pwhy906wki-catppuccin-cursors-2.0.0-latteGreen \
  /nix/store/8lpfy93jsj5iqra79wdsx3adn6nd6xnf-vimix-cursors-2020-02-24-unstable-2021-09-18 \
  /nix/store/9qi8zq1ywyjjfb269iwjsibh3c74haqw-catppuccin-cursors-2.0.0-macchiatoSapphire \
  /nix/store/1vkp2vgqdi9x1mzp73l79i65xr25jn13-catppuccin-cursors-2.0.0-macchiatoRosewater \
  /nix/store/frx42970cy6hvyk792j13kzxh9xxmpbx-catppuccin-cursors-2.0.0-mochaLavender \
  /nix/store/kilv6xig3kcil30n5l47728f4lfg2ync-fontforge-20251009 \
  /nix/store/43dnbv7s590154v1shwpnrwh8wqlahpi-catppuccin-cursors-2.0.0-frappeSky \
  /nix/store/h45lrqj1d9qglvc61zd96xspqhys85p7-goocanvasmm-1.90.11-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2n64sfqhn81l9zw35pld1rgs5bwz879n-find-billy-1.1.0 \
  /nix/store/fy92a3zh54g2pldpnid5mk1g5nyw9k4g-numix-cursor-theme-1.2 \
  /nix/store/mipbfwx54knzmgfr7vxs4rjw40vkvyhj-adapta-gtk-theme-3.95.0.11 \
  /nix/store/7vg8fdz5b2dvsyr8kgg83r0lb4g5769y-wf-shell-0.10.0-man \
  /nix/store/rvdqd1kax7cnca0i5hmcgxc8d2wig204-catppuccin-cursors-2.0.0-latteTeal \
  /nix/store/g5m5l7h8jxakg4a0vafzqp784jyg92pr-powermode-indicator-0-unstable-2024-07-13 \
  /nix/store/8aj8bkgvimh1zmfpl48plw60kl6sxy0v-abaddon-0.2.4 \
  /nix/store/k5630crwlv7ngnnhlaanmx083w46cnhd-iso-flags-0-unstable-2020-01-18 \
  /nix/store/jh2qp2p3hw7k9vk0p7z5a24n0v3rsw82-catppuccin-cursors-2.0.0-mochaSky \
  /nix/store/cbma15xi226v8f2mn1dbhy2csd2q0g0f-catppuccin-cursors-2.0.0-frappeYellow \
  /nix/store/nxax05a86jas55i732v7idqmfg6z6sdc-gsmartcontrol-2.0.2 \
  /nix/store/nbwqxvwk531xwd53wiiyvj8cvfwkx2j2-photoprism-261007-65faaae5d \
  /nix/store/h4vpxpilnz0ilfn0prds2knyvkf8k227-catppuccin-cursors-2.0.0-mochaDark \
  /nix/store/mllja13gbya2g00qfn0vxhvqsv54ld54-cinnamon-screensaver-6.6.1 \
  /nix/store/gk6sksjvvs46zkhjm2r87xwa4i8klvhb-fim-0.7 \
  /nix/store/5pff78jjncani6jjn12mck9vm0p8vqk9-mate-panel-with-applets-1.28.7 \
  /nix/store/2z6m92bj1kpn91g9yx8spp4x3dz4i2gh-catppuccin-cursors-2.0.0-latteLight \
  /nix/store/ddjnrxizlnqxg8wipsa7bw80igb798rk-catppuccin-cursors-2.0.0-macchiatoGreen \
  /nix/store/9p5kla63hpgi8fv6vn7qk7af73xmbb00-catppuccin-cursors-2.0.0-frappeSky \
  /nix/store/0y0rymrv5r3zx39b3snwy9yq0n3rfrdr-jstest-gtk-0.1.1-unstable-2025-04-03 \
  /nix/store/jbccn96lks0lspniqrpd7rblkgpy43lp-catppuccin-cursors-2.0.0-frappeDark \
  /nix/store/kr3qgw0dr670f2b3fym9rayvra81jq7n-arc-theme-20221218-unstable-2025-10-18 \
  /nix/store/z2l8c99q2c79xfq3819yvmqzpbdzmjs0-catppuccin-cursors-2.0.0-mochaLavender \
  /nix/store/fpi46749fjhy177f5bybrjrsnwv0f3j9-catppuccin-cursors-2.0.0-latteBlue \
  /nix/store/w5b6wnd82cnv5l9pnbbs2sjm1h23cn4f-art-1.26.9 \
  /nix/store/fkb7hxb3zcf8kvjh87k6q7m8bmf93bx5-material-cursors-0-unstable-2023-11-30 \
  /nix/store/my5jbhakrl70sh82aqpl2s4rqjaahlid-catppuccin-cursors-2.0.0-latteRosewater \
  /nix/store/apmcawjzzjzpw8nlpa5zw2daxcxzdkb1-hikounomizu-1.1 \
  /nix/store/01vnm20bx4a3haxg8v0f097k3nlp6n9r-open-vm-tools-13.1.0-dev \
  /nix/store/5mg3vdwmanvgkx8dxsi0dhiilkr94mkj-catppuccin-cursors-2.0.0-macchiatoSky \
  /nix/store/vq1wpr0pddrhhnyvpc7h4i1y5qggr1fh-clevis-22-man \
  /nix/store/c5k9lwz4fsqlih5ddf9rswhfdz575gbn-catppuccin-cursors-2.0.0-latteFlamingo \
  /nix/store/7f9xp6hd4k7piydvh5gx0j85irncbyac-vimix-cursors-2020-02-24-unstable-2021-09-18 \
  /nix/store/g0j0jxm7l4f7fla5qf0x4yb85q66qj3r-catppuccin-cursors-2.0.0-mochaLight \
  /nix/store/0y15mymk1yffhxl4s6gsayap7mpxchnj-catppuccin-cursors-2.0.0-latteGreen \
  /nix/store/pbwanbh5ngs9lh9j9yn5h27pafjra4v7-gtkspellmm-3.0.5 \
  /nix/store/fqn333jq6g3gnynwb9012n8vzaly5phq-python3.13-horizon-eda-2.7.2 \
  /nix/store/ly22ryssb735bx5qif4wy28lgjcsz7li-pdfchain-0.4.4.2 \
  /nix/store/47wn2p8ywl3p7vg4lrcjbg78kdgs26yy-inkscape-with-extensions-1.4.4 \
  /nix/store/0v9qdyk2p8ga0w4xdca3k8dyvvfzjq4m-catppuccin-cursors-2.0.0-mochaPeach \
  /nix/store/p85505a23xs4b7w5mz9b6vj8mk5i7ahs-catppuccin-cursors-2.0.0-mochaGreen \
  /nix/store/r6qrxk8gn2fd4746gncswss6z11i1rk3-catppuccin-cursors-2.0.0-lattePink \
  /nix/store/fz3cni5p8ld1nafpzafy5ixxqsfq6qv2-mysql-workbench-8.0.46 \
  /nix/store/l6s5j21sb3c6v09calcn6bbmxdlc7zq8-python3.13-diagrams-0.25.1 \
  /nix/store/21vhj8gsrs0964g6lmkvbccvbc068k4l-catppuccin-cursors-2.0.0-mochaMauve \
  /nix/store/zkdqr551smszjx9alas2sppncdpjyzw2-catppuccin-cursors-2.0.0-macchiatoBlue \
  /nix/store/iyi42wax6qzc71hy8fanwj67z0rp5a7i-paprefs-1.2 \
  /nix/store/l33rkfbcmqw6lpac2542zd8q4643pdfr-nwg-launchers-0.7.1.1 \
  /nix/store/zzzp9dzvdg0pv4f57asvqcjxylrzyw3r-catppuccin-cursors-2.0.0-frappeFlamingo \
  /nix/store/wwv5kgpslz6h2y0rl2hhif29d4kz98rl-luksmeta-10 \
  /nix/store/92h3l97abslvkj6di4zsydg19kn2dlhp-asciidoc-full-10.2.1-dist \
  /nix/store/pblyz0krwh7y7izvpnmkrhjr64f0rf01-catppuccin-cursors-2.0.0-mochaSapphire \
  /nix/store/vg3h6s5zc2cq3c9bvg3y356v93859nnj-disorderfs-0.7.0 \
  /nix/store/3nvbklw3ms1bcngszyf2ycqvwn93wbdv-catppuccin-cursors-2.0.0-mochaTeal \
  /nix/store/wp60by4vij7jrxdarl2n64xfnb3yfzf1-catppuccin-cursors-2.0.0-frappeRed \
  /nix/store/kld7ysgd2r2lb6djsajj6zp4xvragqxn-mate-utils-1.28.3 \
  /nix/store/hrq8wfssgzcn6sv3rznw2sfif7nmvxwf-lyra-cursors-0-unstable-2021-12-04 \
  /nix/store/b5cyj18crfh3g2f1kqyd3359s07wh7c8-volantes-cursors-2022-08-27 \
  /nix/store/pi8kh7kv9kwf15gj4vmch43nv7yk1p9b-catppuccin-cursors-2.0.0-frappePeach \
  /nix/store/1df1yw2sxrkangkzwrr4vmqk177g662j-catppuccin-cursors-2.0.0-mochaRed \
  /nix/store/2xr47abi0rld2v5gglb237njmx1q60m0-tang-15 \
  /nix/store/0izmlq0vjihqndaq7mcf76xv2mj5mnxx-capitaine-cursors-4 \
  /nix/store/ii1mdm7177323nn3l6a0dwk846fwpbfi-wpa_gui-2.12 \
  /nix/store/kgv3sp0azx57q02sd1sgar5rg8mi10wg-iso-flags-0-unstable-2020-01-18 \
  /nix/store/x19dc2pn88hi8310znhjn9pwldx398ca-tang-15-man \
  /nix/store/xqyqs97kj6rrbmr8bjcwa7xiv13rbnp3-python3.14-diagrams-0.25.1 \
  /nix/store/fingfhf6sr5fx0ddc3iic1vs7qk64yk6-catppuccin-cursors-2.0.0-macchiatoPink \
  /nix/store/46z6ii9gf4m877xnx6y7h8lnci7dqpmj-goocanvasmm-1.90.11 \
  /nix/store/rhv4wnqw7v5mj8yd761ds7nwk4dr37x8-catppuccin-cursors-2.0.0-macchiatoYellow \
  /nix/store/g1cpiybhaflbid8nf33qrrjdijqbv05c-python3.13-osc-diagram-unstable-2023-08-07-dist \
  /nix/store/jb0nmhpghza59il2jp7hcpd4x7m68zvm-gparted-1.8.1 \
  /nix/store/x7ir0i0b37m6i4ap7nxbpysb3q5ym4mv-catppuccin-cursors-2.0.0 \
  /nix/store/d5pfysbfhil6dpjvjx3n8y2g76a0d6wd-subtitleeditor-0.56.2 \
  /nix/store/grs4wbd9ngv9qr7dcg9nvykggkzxpvdz-litebrowser-0-unstable-2024-02-25 \
  /nix/store/yflmc23lz7z8mw90agyqpn48sxxny6ds-catppuccin-cursors-2.0.0-latteMauve \
  /nix/store/68i0zh9bmzfa6ziki2q7f2rwy2dffhqn-catppuccin-cursors-2.0.0-frappeGreen \
  /nix/store/wwpfsgisb81xjhl4kzxjxy4d27k6hbww-textext-1.13.0 \
  /nix/store/r81mvr3cls1x2j6525wlvipjvjm9ynn4-rawtherapee-5.13 \
  /nix/store/fmpfqdsmlp3pcqdc5cfkh971qsm4d7ly-catppuccin-cursors-2.0.0-frappeLight \
  /nix/store/2zmvahi07yqhxvf9x3g4d985vgidiwk7-mate-utils-1.28.3-man \
  /nix/store/7g392mx7mg2cbppvsypfgcvcj0swshg6-gparted-1.8.1 \
  /nix/store/d8vd3cl0szfjsgp960bxyxizdirlvc53-astroid-0.17 \
  /nix/store/3anrqyl5cpzbrliajx76xvn97q0hksx5-catppuccin-cursors-2.0.0-latteRed \
  /nix/store/da0090c2cr5a5aa9llanfiqilqiaykbp-gimagereader-3.4.4 \
  /nix/store/nzkk05n16z2anzkq7x987vqhhk3cgp3g-rep-0.2.2 \
  /nix/store/h72bl3bih75pxv91x12x4ikpdfjkf4mr-catppuccin-cursors-2.0.0-mochaMaroon \
  /nix/store/vk9g44cv305db606ziljl9bdlk5j8sqq-convertx-0.20.0 \
  /nix/store/iihiqvxafgq6mg2d45rrlyn1wpn84q6a-pdftowrite-2021.05.03-dist \
  /nix/store/4nh4ykh95yray1w06l7h92ijjs6dmh7m-breeze-hacked-cursor-theme-0-unstable-2024-01-28 \
  /nix/store/6sck7b7kgdlbbdss220jihmln7xb851l-python3.14-osc-diagram-unstable-2023-08-07-dist \
  /nix/store/nh9zk30nl5fj4bkk2fmsbd0pafkx6spw-wayfire-plugins-extra-0.10.0 \
  /nix/store/znydbxzy20aqwjzfvq7gdikvz94kcr82-clevis-22 \
  /nix/store/akv6vb17schr43sr00m8d0bz3gcg9bwx-gmetronome-0.4.2 \
  /nix/store/v1nrvlidmfn09zls9ynj1zsa7f72vg3m-solvespace-3.2 \
  /nix/store/zvk2pgbdig116wkhiii4iccld0ffbz0m-python3.14-diagrams-as-code-0.0.4-dist \
  /nix/store/7inr790dv4vqv603dprr4n3lp4xvkllq-catppuccin-cursors-2.0.0-mochaPink \
  /nix/store/p8z5sl82d06sm4zlsmn7bnp9yiv2c1j9-asciidoc-full-with-plugins-10.2.1 \
  /nix/store/sq01fd0lbnm7ma3kz24jxdjna7f1l4q2-workrave-1.10.54 \
  /nix/store/8l28vycpz1mhw93i6v4r611k340abxqg-catppuccin-cursors-2.0.0-macchiatoLight \
  /nix/store/mpgk86nchn6cb59y9r8b551bd2kiag6f-wf-shell-0.10.0 \
  /nix/store/z3ff8hijxlzipm9s5wlfsda46f3lf55h-inkscape-1.4.4-man \
  /nix/store/sc224j57i34lkwsbragj3x068r6qyj3r-gtksourceviewmm-3.21.3 \
  /nix/store/iwbxmr3z0n1x6cpb24kb2ssj40gifwk4-catppuccin-cursors-2.0.0-macchiatoLavender \
  /nix/store/vj0ijsmnxpv6rd53i0fjz7nlbk5ix4p5-arx-libertatis-1.2.1 \
  /nix/store/5ndnwijan4d2dhg5lkd1qg4hn0a5x4k8-uhhyou-plugins-0.71.0 \
  /nix/store/v7j98vrf302jsjgdrhf2mfs556g2adxn-cherrytree-1.7.2 \
  /nix/store/40fy4vrxspmznx9s9d6z80ryyia7q69z-catppuccin-cursors-2.0.0-mochaYellow \
  /nix/store/wy8bp3gkn13rba04iczmnvvhds863gfp-catppuccin-cursors-2.0.0-frappeSapphire \
  /nix/store/r8fv4rdgjwdi6r77vq8yi5vwl1k3q97x-catppuccin-cursors-2.0.0-frappeBlue \
  /nix/store/7v4m9w5z8v83syp3wbkyr037rp1qanln-catppuccin-cursors-2.0.0-macchiatoMauve \
  /nix/store/xfppch69jm8m12aphxxjbdg3f17wq6zx-catppuccin-cursors-2.0.0-latteYellow \
  /nix/store/3fpfpkdg45is9hqg0cd1bhhayk3gw72a-catppuccin-cursors-2.0.0-mochaBlue \
  /nix/store/fwqdx0ck86x0rqwvyhl3c39qv8f6f2am-catppuccin-cursors-2.0.0-mochaRosewater \
  /nix/store/igiq96brwwr9r9d6vnbpn0jxkcrqmrh5-python3.13-diagrams-0.25.1-dist \
  /nix/store/psff2rz7y12ywd6ngdy3ra1spffkrqhh-catppuccin-cursors-2.0.0-latteSky \
  /nix/store/rm7qz7m164q9yqpl85xm2rngf1kyipil-pdftowrite-2021.05.03 \
  /nix/store/pq0sr9n6vcn06z883j91lsy733b57mpc-goocanvasmm-1.90.11-dev \
  /nix/store/cbgk0yim7yz43mb59yrs8vmkcb9vn9l9-catppuccin-cursors-2.0.0-macchiatoDark \
  /nix/store/cvbf2hdszbbzx9lys6iik0dxdzzpkvf5-asciidoc-full-with-plugins-10.2.1-dist \
  /nix/store/7a9ir3xhrjr1ranprh0ggzg4zbp58bgg-python3.14-horizon-eda-2.7.2 \
  /nix/store/899b8bs5qy64j7vsp71flvwaass0xlag-horizon-eda-2.7.2 \
  /nix/store/7d2wmkrw949fap1r760b3xybh2lnr510-gimagereader-3.4.4 \
  /nix/store/mwd77vjd6rjwx8xk8h3aalfh2d33cz7k-fontforge-20251009 \
  /nix/store/88h88vnajrb91rb50rp09vlsyszd4m67-catppuccin-cursors-2.0.0-frappeLavender \
  /nix/store/901v6xkq7fjc3jp0b51b9c5fci8l3hv5-catppuccin-cursors-2.0.0-macchiatoRed \
  /nix/store/qd7bb8zxklxh9i9yylbqnk2fc4rnhcdb-catppuccin-cursors-2.0.0-macchiatoTeal \
  /nix/store/ab8xkmbsfq97x7ab464lfcqizi4bs8hq-catppuccin-cursors-2.0.0-macchiatoMaroon \
  /nix/store/dld8rxr26gwf58fwbwdfi8ary10mrldw-mate-panel-with-applets-1.28.7-man \
  /nix/store/qr7ikm1jg7zbnf8v0jl998r8vgpc8xya-catppuccin-cursors-2.0.0-frappeTeal \
  /nix/store/0pb7i1s3aqxa7zr4r2ln325y33jm3gzr-usbkvm-0.3.1 \
  /nix/store/s1pphc3m6nhg2iyfb0iksh8pg6rqcikl-catppuccin-cursors-2.0.0-latteSapphire \
  /nix/store/1lkcwsd5675p0savsnx0bk0xpb3gmgm7-gtkmm-3.24.11-dev \
  /nix/store/g7c6drsv9wwhbysfnx4qir7wnq67jkqx-dablin-1.16.1 \
  /nix/store/v38xx7xxrfvrky5npyibpfnngrhfi4mi-waybar-0.15.0 \
  /nix/store/nmsfzwiqyc8gdf4k31g82q8ng0slp1fx-wcm-0.10.0 \
  /nix/store/z3ff8hijxlzipm9s5wlfsda46f3lf55h-inkscape-1.4.4-man \
  /nix/store/16i6n646xcdj1v18vk9q1sgg5i2imc33-textext-1.13.0-dist \
  /nix/store/h0s2g5nqnlw48fc3pj3fzkwrr9vwxvgd-catppuccin-cursors-2.0.0-frappePink \
  /nix/store/cqayhjfsp67kxadigajhhac5vl0b7isl-synfigstudio-1.5.5 \
  /nix/store/k4db2bavkm2ay0x67v3rl5xmnpmkkfil-catppuccin-cursors-2.0.0-frappeRosewater \
  /nix/store/7lwasqhlp6y3nv3bw1d1w395gyhfh6xc-catppuccin-cursors-2.0.0-macchiatoPeach \
  /nix/store/fydzzc5wvrm49j433bn32q9zvb8gwfy1-dblatex-full-0.3.12 \
  /nix/store/p3ms64drqa87jm19pn976acg6dwbizp5-catppuccin-cursors-2.0.0-latteLavender \
  /nix/store/x6x831k7rgqjms2iqrf4rhhk9jwy1z0a-litemdview-0.0.32 \
  /nix/store/0ki3m427qslnwkbl43jj85yvx8fsshr1-k40-whisperer-0.71 \
  /nix/store/cglpqp83555bs5r8fxh8a3j5xjb3li1f-guitarix-0.47.0 \
  /nix/store/g6b5i1hr2jg74q6xbvmdzlpkkqc1nvwa-catppuccin-cursors-2.0.0-frappeMaroon \
  /nix/store/rrvq3q2k9ar69lqj75zipwgiyligwyhs-python3.14-diagrams-0.25.1-dist \
  /nix/store/nplq21xblr085p3jjvddlhkdwkkg7x3c-hackneyed-0.9.3 \
  /nix/store/gpwlh7wdzmv0yrwmxc9f7wl7c67av12y-inkscape-1.4.4 \
  /nix/store/bhj2r3l8c6bzikvhbm7gg2dmbx83c2r2-catppuccin-cursors-2.0.0-macchiatoRosewater \
  /nix/store/s6acnjmdjcqm335ms646kwy0vydr2n6m-python3.14-osc-diagram-unstable-2023-08-07 \
  /nix/store/n2vsbxd5gim0aq981fj5640wdagmwwr3-catppuccin-cursors-2.0.0-macchiatoSapphire \
  /nix/store/64msigcpf7sxkpqxa68njr2vj3imc7cg-snes9x-gtk-1.63 \
  /nix/store/8d81ifbqx1samnwpa2jb82ywp7k363ff-catppuccin-cursors-2.0.0-frappeMauve \
  /nix/store/dp4r8dmh4wmipxdiz9b07m2ivn76w28q-hypr-1.1.3-unstable-2023-01-26 \
  /nix/store/vm30mx0i75b18l67gk204rinxciky1bc-gtkmm-3.24.11 \
  /nix/store/assk6aqwwz2ax59d3a995gkrasnrwbzz-python3.13-osc-diagram-unstable-2023-08-07 \
  /nix/store/x2vkck4ghyy9srbpxm2g4lv04pyj05vv-asciidoc-full-10.2.1 \
  /nix/store/pc08b4003w1pd7jn3gin9wh2lxcfz6g3-catppuccin-cursors-2.0.0-lattePeach \
  /nix/store/w44bms0inwcrz4pbj0czag7ycwl2hnph-catppuccin-cursors-2.0.0-mochaFlamingo \
  /nix/store/h8zh5yslna4gflaw58baji063kmq9pry-mate-system-monitor-1.28.1 \
  /nix/store/0v78i9f8dvz1i190bhmnzq542v3z3iim-pulseeffects-4.8.7-unstable-2024-09-17 \
  /nix/store/ggx7k3634gf34hpghy1047sivdlg2lvq-gobby-0.6.0 \
  /nix/store/2bvvfmz4js6c98jda6pzmizgxkn0yc4p-catppuccin-cursors-2.0.0-latteMaroon \
  /nix/store/mf2s20yal77ink15qjhs2h9gvz9xdfb1-catppuccin-cursors-2.0.0-macchiatoFlamingo \
  /nix/store/m31bahaqb4758bif66pz494ddhwzdbzw-python3.14-diagrams-as-code-0.0.4 \
  /nix/store/pz8vpmc317xw4z9xz22jxgbdnp9bdiqi-open-vm-tools-13.1.0 \
  /nix/store/gpbldrz5iw8gp9gcqva0vdadxnaj94s3-wsysmon-0.1.0 \
  /nix/store/qrm4qihxxm3wzvh6p0gg0bm26cqr0vs2-catppuccin-cursors-2.0.0-latteDark
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pk8wan28ycnj1pb9ldp67ds0i3c25syi-inkscape-1.4.4 \
  /nix/store/4iihxipa6rssbmyymcwvdpphkr4bl08d-textext-1.13.0 \
  /nix/store/37lklfk1skl6kl5h8ysvqvkq8rpd50vd-dblatex-full-0.3.12 \
  /nix/store/g6366hmli7z1lrba9nccwdn1mby629z7-python3.13-diagrams-0.25.1 \
  /nix/store/j3a85cwpzzy998vzwrad1123xmh07726-lyra-cursors-0-unstable-2021-12-04 \
  /nix/store/7jmpv80hlsqjjw3ykqsr462njkj0a0zr-gtksourceviewmm-3.21.3 \
  /nix/store/g1wasi5b3nggf2cvqlpx0xzv2zsixagv-inkscape-with-extensions-1.4.4 \
  /nix/store/nhhrkl5c6d946wramx0s6y9wwsmswkkv-goocanvasmm-1.90.11 \
  /nix/store/rk9lxzkpwk7h6nyyix63a2pvk2sr400v-goocanvasmm-1.90.11-dev \
  /nix/store/0mdzjhnv6jcjgs5ag142mail9shv7cvx-asciidoc-full-10.2.1-dist \
  /nix/store/8d2bgbqlpm49sb8qgj03nmx0d5a4pld1-hackneyed-0.9.3 \
  /nix/store/msa341c6d84gj7im7hn7ramk1c48w4ww-k40-whisperer-0.71 \
  /nix/store/c6818libmzmp0sn4ragmp17jv13bsn0n-asciidoc-full-with-plugins-10.2.1-dist \
  /nix/store/gvrvw60mpibyh8cj5b8zy9k3kms58am4-textext-1.13.0-dist \
  /nix/store/kj58ls7ii023bwalfjss1ypz9drppvs3-inkscape-1.4.4-man \
  /nix/store/b1cmr7l4p5wmnnzlgd35bkqkzd66da2r-gtkmm-3.24.11-dev \
  /nix/store/dpisr06c2kk3jh7gz4gchw3ada3s3ac4-cherrytree-1.7.2 \
  /nix/store/sgjnj5z6f0pcl6vic3nhbjzdn4p82f5m-fontforge-20251009 \
  /nix/store/4rg7v8xv0w5n3ikfhylk0r1kwlxby1nz-asciidoc-full-10.2.1 \
  /nix/store/v44rg249nj5s3fzd85f9jq7pnib4pk1x-python3.14-diagrams-as-code-0.0.4-dist \
  /nix/store/ibr75zy4yc0172qzr8qh1iy98dsldr1w-python3.14-diagrams-0.25.1-dist \
  /nix/store/gbgwjngd03i056cdd759csx2msm76msm-python3.14-osc-diagram-unstable-2023-08-07 \
  /nix/store/ak3fdxsyj9mz5gl0fryd01vqdpqrmnbf-python3.13-diagrams-0.25.1-dist \
  /nix/store/qb59r2g2asbdy7z86vm922am1ggqswyk-gtkmm-3.24.11 \
  /nix/store/n0iyh5hc2sb9d87sp6zs04b1zmkqzavh-hypr-1.1.3-unstable-2023-01-26 \
  /nix/store/59xhj8kx7wvhnk08yl2li97fm2ywbc30-pdfchain-0.4.4.2 \
  /nix/store/az3v58s2mjldqxcv2nq3vl2i5qn5vnw5-python3.14-diagrams-0.25.1 \
  /nix/store/n1azshqa2ynpmf69y3kzn304lirfd7zr-python3.14-osc-diagram-unstable-2023-08-07-dist \
  /nix/store/9ifxz8krn0g437l80f8nsz5divjyfa1k-python3.14-diagrams-as-code-0.0.4 \
  /nix/store/r59n1660wg36zbm6wgadnmgzszm606p1-asciidoc-full-with-plugins-10.2.1 \
  /nix/store/kj58ls7ii023bwalfjss1ypz9drppvs3-inkscape-1.4.4-man \
  /nix/store/pznxi5mrj44jdjvcpdjfwlymig33j6in-numix-cursor-theme-1.2 \
  /nix/store/dpfwkxqvq2w1n3s9s4yjw7vm0clkqp6y-rep-0.2.2 \
  /nix/store/jv7lnpabqjj69cgisy96845qbzc4v85m-python3.13-osc-diagram-unstable-2023-08-07-dist \
  /nix/store/vgzdz4jjg0lic2z2ql9m6myfixphm8sf-python3.13-osc-diagram-unstable-2023-08-07
```
---
### `x86_64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- gtksourceviewmm4

  :x: 1 package failed to build:

- cadabra2

  :white_check_mark: 91 packages built:

- abaddon
- art
- arc-theme
- arx-libertatis
- adapta-gtk-theme
- asciidoc-full
- breeze-hacked-cursor-theme
- asciidoc-full-with-plugins
- capitaine-cursors
- astroid
- cherrytree
- clevis
- catppuccin-cursors
- cpu-x
- dablin
- dblatexFull
- deadbeefPlugins.lyricbar
- diagrams-as-code
- disorderfs
- fim
- find-billy
- fontforge-gtk
- gigedit
- gimagereader
- gimagereader-qt
- gmetronome
- gobby
- goocanvasmm2
- gparted
- gparted-full
- cinnamon-screensaver
- gtkmm3
- gtksourceviewmm
- gtkspellmm
- guitarix
- hackneyed
- gsmartcontrol
- horizon-eda
- hypr
- inkscape
- inkscape-extensions.textext
- inkscape-with-extensions
- iso-flags
- iso-flags-png-320x240
- jstest-gtk
- k40-whisperer
- rep (kakounePlugins.rep)
- litebrowser
- litemdview
- luksmeta
- lyra-cursors
- hikounomizu
- mate-system-monitor
- mate-utils
- material-cursors
- mate-panel-with-applets
- numix-cursor-theme
- nwg-launchers
- open-vm-tools
- paprefs
- pdfchain
- pdftowrite
- mysql-workbench
- powermode-indicator
- pulseeffects-legacy
- python313Packages.diagrams
- python313Packages.horizon-eda
- python313Packages.osc-diagram
- python314Packages.diagrams
- python314Packages.horizon-eda
- python314Packages.osc-diagram
- rawtherapee
- snes9x-gtk
- solvespace
- subtitleeditor
- synfigstudio
- tang
- trillian-im
- uhhyou-plugins
- usbkvm
- vimix-cursors
- volantes-cursors
- waybar
- photoprism
- wayfirePlugins.wayfire-plugins-extra
- wayfirePlugins.wf-shell
- workrave
- wpa_supplicant_gui
- wsysmon
- wayfirePlugins.wcm
- convertx

---
### `aarch64-linux`

  :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- gtksourceviewmm4

  :x: 2 packages failed to build:

- cadabra2
- gigedit

  :white_check_mark: 87 packages built:

- abaddon
- art
- arc-theme
- arx-libertatis
- adapta-gtk-theme
- asciidoc-full-with-plugins
- breeze-hacked-cursor-theme
- capitaine-cursors
- asciidoc-full
- cherrytree
- astroid
- catppuccin-cursors
- clevis
- dablin
- dblatexFull
- diagrams-as-code
- disorderfs
- fim
- find-billy
- fontforge-gtk
- gimagereader
- gimagereader-qt
- gmetronome
- gobby
- goocanvasmm2
- gparted
- gparted-full
- gsmartcontrol
- gtkmm3
- gtksourceviewmm
- gtkspellmm
- guitarix
- hackneyed
- hikounomizu
- horizon-eda
- hypr
- inkscape
- inkscape-extensions.textext
- inkscape-with-extensions
- iso-flags
- iso-flags-png-320x240
- jstest-gtk
- k40-whisperer
- rep (kakounePlugins.rep)
- litebrowser
- litemdview
- luksmeta
- lyra-cursors
- mate-panel-with-applets
- mate-system-monitor
- mate-utils
- material-cursors
- cinnamon-screensaver
- numix-cursor-theme
- nwg-launchers
- open-vm-tools
- paprefs
- pdfchain
- pdftowrite
- mysql-workbench
- powermode-indicator
- pulseeffects-legacy
- python313Packages.diagrams
- python313Packages.horizon-eda
- python313Packages.osc-diagram
- python314Packages.diagrams
- python314Packages.horizon-eda
- python314Packages.osc-diagram
- rawtherapee
- snes9x-gtk
- solvespace
- subtitleeditor
- synfigstudio
- tang
- uhhyou-plugins
- usbkvm
- vimix-cursors
- volantes-cursors
- waybar
- wayfirePlugins.wayfire-plugins-extra
- wayfirePlugins.wcm
- wayfirePlugins.wf-shell
- workrave
- wpa_supplicant_gui
- wsysmon
- photoprism
- convertx

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- hikounomizu
- synfigstudio

  :white_check_mark: 23 packages built:

- asciidoc-full
- asciidoc-full-with-plugins
- cherrytree
- dblatexFull
- diagrams-as-code
- fontforge-gtk
- goocanvasmm2
- gtkmm3
- gtksourceviewmm
- hackneyed
- hypr
- inkscape
- inkscape-extensions.textext
- inkscape-with-extensions
- k40-whisperer
- rep (kakounePlugins.rep)
- lyra-cursors
- numix-cursor-theme
- pdfchain
- python313Packages.diagrams
- python313Packages.osc-diagram
- python314Packages.diagrams
- python314Packages.osc-diagram
