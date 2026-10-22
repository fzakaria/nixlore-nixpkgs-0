From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix python makeWrapperArgs with __structuredAttrs
Date: Thu, 22 Oct 2026 03:08:01 +0000
Message-ID: <575801.c6331704423@nixpkgs.nixlore.dev>
In-Reply-To: <575801@nixpkgs.nixlore.dev>
References: <575801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575801#issuecomment-6331704423
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575801`
Commit: [`9d27a3f9e823c27da77ed96e2bbac1052582b324`](https://github.com/NixOS/nixpkgs/commit/9d27a3f9e823c27da77ed96e2bbac1052582b324) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9d27a3f9e823c27da77ed96e2bbac1052582b324..pull/575801/head))
Merge: [`b516b784515015608d9bd6582573c29d1cce67c2`](https://github.com/NixOS/nixpkgs/commit/b516b784515015608d9bd6582573c29d1cce67c2)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/39702906433/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/5fdwk4qacygz24ab8krkxplpsw36l35y-maestral-qt-1.9.5-dist \
  /nix/store/qifgyi7bkrxkvhh4143w8sl5zjrnrvlh-gearlever-3.4.7 \
  /nix/store/9ag6b076aa4sw2bpb86pp6xqv9qhrjxr-knot-resolver-6.5.0 \
  /nix/store/g086l3hmp091240gkqr9rn3bzz5h4vai-amd-debug-tools-0.2.20-dist \
  /nix/store/v947ll8mqhyi6rm7d2f4x5zpdj719syn-python3.14-beets-importreplace-0.3 \
  /nix/store/9jm24p0df6l63zmnq2vhgnmdnxp7542r-python3.13-beetcamp-0.24.3-dist \
  /nix/store/f0x1lkn0jqfa98qx0k83albzijgk61fq-python3.14-maestral-1.9.6-dist \
  /nix/store/04r6a9rsjrzh3zx0gcid9rzylvgdnl8l-esphome-2026.9.1 \
  /nix/store/203w0p02nalyam5sx4mkc5f5al5rn24x-python3.14-beetcamp-0.24.3 \
  /nix/store/9vrq6d4wcdchir02h2znbrf7v63929c1-redlist-0-unstable-2026-01-30-dist \
  /nix/store/87r67jkyh1l2biyv9j2akqgqawillgj3-python3.14-beets-alternatives-0.14.5 \
  /nix/store/dc6zg8a8l220njzbzj9ks5vajs043089-esphome-2026.9.1-dist \
  /nix/store/169gxpp7f1an2g6mgrkxydzj62ssn6as-rednotebook-2.43 \
  /nix/store/6virshb7hd2i2dmkyn2jf8pac1mrvyxb-gerbolyze-3.2.0 \
  /nix/store/pihshjkpcdzw8d177qhwfawfwfw488dq-tartube-2.5.231 \
  /nix/store/zhn8qakh6x8wl2wq1kj0ijhxx52m4y1b-python3.13-beets-alternatives-0.14.5-dist \
  /nix/store/vdwcg4y5824flq47amm0n2l256ak498p-python3.14-mov-cli-4.4.19 \
  /nix/store/m13a1yqqxvyh292ih86hdvx8xznjx56z-python3.14-beets-2.14.1-dist \
  /nix/store/idrww5s5d8rdnpwbdgzn3n4v5jri2nrg-python3.14-maestral-1.9.6-dist \
  /nix/store/z023qgl026vsznlzg3vq96r54gk40qm6-sla2pdf-0.0.1-unstable-2023-05-17-dist \
  /nix/store/ar9cs9kna7zf7ysgz0vqm4f5s3qia7qa-rednotebook-2.43-dist \
  /nix/store/5v0w62vhdfy50y88jbwsc6akpn7pz46a-python3.14-beets-audible-1.6.0-dist \
  /nix/store/sdbapr9i8gixydbc2bfmklh1sqj8r87f-pantalaimon-0.10.6 \
  /nix/store/dl8hblnfbj94dx4yhsckj122r8mhlips-tiddit-3.9.7-dist \
  /nix/store/8sgmd42lrc69r3539bkf33lh59qk1gi2-pantalaimon-0.10.6-dist \
  /nix/store/r8jbrrq9dsawrnkpnpj5g08bjdnrc9y0-dnf4-4.24.0 \
  /nix/store/pjiiyjz0byv4zibi8yk3n5im2pnzpwsc-sla2pdf-0.0.1-unstable-2023-05-17 \
  /nix/store/r5b2j661v9m6i92hg5c52vgzwna0182w-python3.13-beetcamp-0.24.3 \
  /nix/store/cxmgqzc7jwm4qjrhby2ii7swrbrbvdx9-python3.13-beets-audible-1.6.0-dist \
  /nix/store/87pjzx697rlvwx994ygvpr1j01nd35fh-python3.14-dnf-plugins-core-4.10.1 \
  /nix/store/dv0hj30r1cam8drsbininbzswkyhl20m-python3.14-beets-2.14.1 \
  /nix/store/zmsjbzsdv8jmr3h9dynjrf8qkic79fj8-odoo-19.0.20260104-dist \
  /nix/store/fky5nhm7yznfijgxbkkavk43m25mmqnp-python3.14-beets-2.14.1-dist \
  /nix/store/f9nx0r1yk3rs6p383yhpvbdb5n20xmhp-gerbolyze-3.2.0-dist \
  /nix/store/qnf365j8lzm3rwrh9wjzh4avawzhskcr-python3.13-dnf-plugins-core-4.10.1 \
  /nix/store/qc3rc9zj8gwnrbg5bm71m49skpv8w1bc-knot-resolver-6.5.0-dist \
  /nix/store/8iyvij64ah61b2mgkkk69a88lzrf3wmn-esphome-device-builder-1.24.0 \
  /nix/store/w538q7x9bjkq5nbn3xy9sp4wfkd60ccm-python3.14-beetcamp-0.24.3-dist \
  /nix/store/k9kgrh7xx91rygl8y5kvg6kv2i0h5kj6-python3.14-maestral-1.9.6 \
  /nix/store/5m0psqx6fcmkjijfrjlnp19xlc59za28-python3.13-beets-audible-1.6.0 \
  /nix/store/z66jn5qavghn5j5nqmrqdjfm39syx5gi-tauon-13.0.0 \
  /nix/store/p28cbp7q82nxbqmmrln2bjd1b2fw7ii3-tauon-13.0.0-dist \
  /nix/store/dgzg62nswg4nqhl3kf1mznlimy5h7wyq-supergee-0-unstable-2023-11-21 \
  /nix/store/1j0pygxwmjwb8v9j6a2qiphvxww3wljq-python3.14-beets-2.14.1-dist \
  /nix/store/b2lysz3sgcskkw7brwa4pscj9gq6cpwp-pantalaimon-0.10.6 \
  /nix/store/zvj1g998zc6lhf7pmw1k5b0y3g1qq60v-python3.14-mov-cli-4.4.19-dist \
  /nix/store/ph3svkns6hx63fzyawn7qncbrqckhxh9-python3.14-beets-ytimport-1.13.0-dist \
  /nix/store/dw0rq17svwp7wvnddw3wnb6n2z4r5x4v-odoo-19.0.20260104 \
  /nix/store/q7p5ghvxjgjai1k6rchh9jrspxkb132k-esphome-device-builder-1.24.0-dist \
  /nix/store/6y5kl7a8rcqc361bn3mldn3am7b6hm97-python3.13-beets-2.14.1 \
  /nix/store/hjgd54k90rjcsl1v0p2i4vd6r53k5pmx-python3.13-beets-2.14.1 \
  /nix/store/xpb64yr6m4z2iyy72lq35bmkpjizj55s-pantalaimon-0.10.6-dist \
  /nix/store/a07fccdvjgl6m5lc3nswdajfzfkbafa8-python3.14-maestral-1.9.6 \
  /nix/store/7vz0kavacl8nnr7rj9ip40ffhs71hnhv-python3.14-beets-ytimport-1.13.0 \
  /nix/store/nfyw6965c3n5nvjchh739grm503ksyvx-ebpf-usb-0-unstable-2022-04-03 \
  /nix/store/nxb9r9asbd43qm2gyrynkhygf57xhjdr-redlist-0-unstable-2026-01-30 \
  /nix/store/308nhh3qbayb8p8y4ab95xmwl95gi4dc-python3.14-beets-2.14.1 \
  /nix/store/5k7drs7gm74008kpp01hvfqp2n6qfark-python3.13-beets-ytimport-1.13.0 \
  /nix/store/qlsccvn9ryn1mrxpra8alwqar8gjfp05-python3.13-dnf-plugins-core-4.10.1-man \
  /nix/store/1bghv1n4qgpj45mv3mz5mg0i67kcravl-tarsnapper-0.5-dist \
  /nix/store/9zpsj4bhywximfaxgpyd8fmb78x7gdvc-morphosis-48.2 \
  /nix/store/xk7pibagm9mnmf5j71a3j2y3kljh1gl8-dnf4-4.24.0-py \
  /nix/store/7z0vw6gqv9jmkcwhxibjq3w4l1v2hv8f-python3.13-beets-2.14.1-dist \
  /nix/store/6blmv0yycz9lnnj71w725kf58adhwbvz-python3.14-beets-2.14.1 \
  /nix/store/mh970y5j8h5im5n5c1z8s2f4335ihd3w-python3.14-beets-importreplace-0.3-dist \
  /nix/store/2mkmz5g0n1ivcw3in1awgsdwyydhmlm9-buttermanager-2.5.2 \
  /nix/store/vjghk4rf04g765azfqmc6amrn7dxh86n-maestral-qt-1.9.5 \
  /nix/store/f1falnzchrx6cza90635z12bych8svn2-pywal16-3.8.15 \
  /nix/store/0mwavv8p7i4rq9ph4wkhhixw0y6ay2cb-pince-0.4.5 \
  /nix/store/jp3k3ny5h02ipslsdjndw7lzc58iggcw-python3.13-beets-2.14.1-dist \
  /nix/store/5w3f7ixmx7lp092irmmax8b08dvz4wcf-python3.14-beets-alternatives-0.14.5-dist \
  /nix/store/c7cghh47ki85b7l0fhzikfwwivr57015-gam-7.43.04 \
  /nix/store/60rgddklivi3z35iznjsras5xli232xa-python3.13-maestral-1.9.6-dist \
  /nix/store/pidxnlww1nv7b4vggnk1fih66na4i3yy-tartube-2.5.231-dist \
  /nix/store/jynbl399igl88nyj7456lijkn46iaiz2-pywal16-3.8.15-dist \
  /nix/store/dq3myjvwksbbs99iqvbwlqf25xldrjca-python3.14-beets-2.14.1-dist \
  /nix/store/6b851pwr0wbp3f9gjb7r2cx9jq7g0d96-amd-debug-tools-0.2.20 \
  /nix/store/fyf2757v8as3v258n0q849wjdvvfw84f-python3.14-beets-2.14.1 \
  /nix/store/850p1l45cjb1agbng9zfl5yz4bnn7wcw-python3.14-beets-audible-1.6.0 \
  /nix/store/km1iy11gvamvmrqxmhpv12dvfhpvy9nf-python3.13-beets-importreplace-0.3 \
  /nix/store/kb7rkif27kpbr0wnkzfiwc4406h1d0y4-better-control-6.12.1 \
  /nix/store/v2amd23k4i5q76ahlynkk1fk4jmvgwfn-python3.14-dnf-plugins-core-4.10.1-man \
  /nix/store/hkz65pal2c0zw387addz5n2mydi07s3h-python3.13-beets-importreplace-0.3-dist \
  /nix/store/8sdmd5i20b2snnw49ysdc82c0nraddji-buttermanager-2.5.2-dist \
  /nix/store/3q6bv1dbwv9687pzrvbh4l9fq2x6smcb-deface-1.5.0 \
  /nix/store/p0ypiahck44n53ki3zcdxp10hj3rl28x-tiddit-3.9.7 \
  /nix/store/kb4wj2mwzr06yhgc0vvna6rwp727qr01-tarsnapper-0.5 \
  /nix/store/3kzbnb51wadi3j9hrfdjrrh74jwvfm65-deface-1.5.0-dist \
  /nix/store/86n52v1b1xnigm4jsi2r7fzz26azrnpm-newelle-1.5.0 \
  /nix/store/b3rzfn21xlp0n32z212w097rmp4saq63-python3.13-beets-alternatives-0.14.5 \
  /nix/store/mv2lrgmaxa9ppf30yvbwk21zpv56ad3d-python3.13-maestral-1.9.6 \
  /nix/store/k9hq6bybabrqpa9bg9h53zqp8jx5yg9m-dnf4-4.24.0-man \
  /nix/store/rbp3v2qskshpsi08y6jfjryrqg27idhl-gam-7.43.04-dist \
  /nix/store/5410hsz9ncm31vjr6lzcmyqm61ln544r-python3.13-beets-ytimport-1.13.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/f0is8g215l6vgfiz1ybgfsxs837xw0jw-python3.14-beets-ytimport-1.13.0-dist \
  /nix/store/5hznhrw25gw7k1sxspb2k0mg00za0mnh-rednotebook-2.43 \
  /nix/store/cpp3nk7msf31xxb8l0a3688axj46dy8i-aurral-2.10.0 \
  /nix/store/shj19r3c568rz56hwp6c99qp5rwyx42l-pantalaimon-0.10.6-dist \
  /nix/store/h5sda0a7qivwpxqjy3h0r7rznkxnjy4d-python3.13-maestral-1.9.6-dist \
  /nix/store/dh6j9vfb7ngaj70f2h94min1hha9nrx4-python3.13-dnf-plugins-core-4.10.1 \
  /nix/store/wvj69pbkhz5zr9cn4l55m2kh97qljg0z-dnf4-4.24.0-py \
  /nix/store/ibfn3988n6cb4rfhx1d8vqp9s5lbzm4c-maestral-qt-1.9.5 \
  /nix/store/yihdmx19zsrc6f6ccrcfvx5xixf7rjd6-python3.14-dnf-plugins-core-4.10.1-man \
  /nix/store/n5kkyqyiplqwx2hy6vqq45427v8wl2sj-buttermanager-2.5.2-dist \
  /nix/store/3404z97h16bzdnrpnjkclvn84fdaafhy-python3.13-maestral-1.9.6 \
  /nix/store/gl9dvgbhrw5gv2x5bjblxagbb19xcg45-python3.14-beets-2.14.1 \
  /nix/store/qgqhp9nrdi2xzkx3zf1ilr6dmffk4zkx-tarsnapper-0.5 \
  /nix/store/xwsqbarqmf8vqn28fghw2f60g9z9sm5z-tauon-13.0.0-dist \
  /nix/store/06dcpah0nad6bqqhpvnq3m74wz0xc34b-odoo-19.0.20260104 \
  /nix/store/3ai7i1wbkaq7596ds0a93byr9nm9sjb2-python3.14-beets-2.14.1-dist \
  /nix/store/75lbadnqvs5yvlgkiw84c0hq9hh39ckj-sla2pdf-0.0.1-unstable-2023-05-17-dist \
  /nix/store/1bkg208d6w734arcz6s9xnf49yrrmynj-pantalaimon-0.10.6 \
  /nix/store/b1fc7a9r9m2d3y228a0s3k4pnk8q9qzr-pince-0.4.5 \
  /nix/store/3mla6dgk34vy5jy5lvrd7sh4d18q527r-python3.14-beets-alternatives-0.14.5-dist \
  /nix/store/78s1b6654d3dfkmmrh5ylz9nabxmchwz-python3.13-beets-2.14.1 \
  /nix/store/vgm8647ad3hdkqm8yik8svmc5wvz4l53-esphome-device-builder-1.24.0 \
  /nix/store/v6gmkcknwhnqxkp1v2dywpclm283l0ia-redlist-0-unstable-2026-01-30 \
  /nix/store/iwjyinaap2kfsi57qy2k1rmx47v8c349-esphome-2026.9.1 \
  /nix/store/s131dp642k67ngvxkdj16ax8k950ciyc-python3.14-beets-2.14.1-dist \
  /nix/store/hyhj3m7r3n2rddgjxg108fpgdsgqrkyy-pantalaimon-0.10.6 \
  /nix/store/x6vgv82nlj4dk08zhcpbz2h1wr205fap-python3.13-beets-ytimport-1.13.0-dist \
  /nix/store/lasrg37g7r3s35agaczigc441k8h6ihc-python3.14-maestral-1.9.6 \
  /nix/store/kwcihmb3g796r40girddrilxl4isd6pj-python3.13-beets-audible-1.6.0 \
  /nix/store/5ipf7da4qr05yfplxq11cgr1d4c0cv2r-python3.13-beetcamp-0.24.3-dist \
  /nix/store/ky7nsdyh6hdisjrf0q0700998mdd5zxb-rednotebook-2.43-dist \
  /nix/store/j2rfh5dabr1h84xjja81srinqgyvkpxi-maestral-qt-1.9.5-dist \
  /nix/store/yi8hhrycgs95ym77ibny7y60nq3qv7k4-gerbolyze-3.2.0-dist \
  /nix/store/vbpfjh6fypbfga0b8pn5qbzdpl6byp1q-python3.14-beetcamp-0.24.3-dist \
  /nix/store/mm477l4hjw8b612iadhb3dym6ggd1mk2-python3.14-beets-2.14.1-dist \
  /nix/store/wc194hgp164vm6jli5n5ziqxkfbf3jai-python3.14-beets-2.14.1 \
  /nix/store/2vcngs4vic81w1mnv8s5p7pnvgd2fsr9-gam-7.43.04 \
  /nix/store/acn6qpygbp3nnxvrywy5a1byknfsvpyp-redlist-0-unstable-2026-01-30-dist \
  /nix/store/66ymj71psdszflsm642nhk5vw9z1v7nj-tartube-2.5.231-dist \
  /nix/store/n0pnrmw8q0ykbw1rgkx235v0hh05h43b-knot-resolver-6.5.0 \
  /nix/store/wvyf900nd83f0kbd7yi5lpvrzdgd2bpv-python3.14-beets-2.14.1 \
  /nix/store/czx3xdn9zvaf3sb4y4lb73r9qs47lc2q-python3.14-mov-cli-4.4.19 \
  /nix/store/35l6m99wmcn16rx2p6hyaq79qpnhd67k-sla2pdf-0.0.1-unstable-2023-05-17 \
  /nix/store/6r5w18flxznlww6ml0z006rgav5b7y57-dnf4-4.24.0-man \
  /nix/store/qs8xilwssqaz49jzmj3qigcmsqqk9c33-ebpf-usb-0-unstable-2022-04-03 \
  /nix/store/4w4jf06rc2w1n9bxkq9xzydmjchvpmig-python3.14-dnf-plugins-core-4.10.1 \
  /nix/store/9brvkg4gs28980rbd5nzn6sxbrs5dqnk-python3.14-beets-2.14.1 \
  /nix/store/pimbk3380zlzf9i49vd6zg83ycrnqc4i-python3.13-beets-importreplace-0.3-dist \
  /nix/store/ajcvmzfjnd760kq6ppif617jc17hm19q-gerbolyze-3.2.0 \
  /nix/store/cr2ii37p182cig8ygim6y3jbj81l47xv-python3.13-beets-importreplace-0.3 \
  /nix/store/50pzlb4i7v07rsk1bks3p48i6hp98w9j-python3.14-beetcamp-0.24.3 \
  /nix/store/rb2pbg15sfl33pgff5jibq2iv77zlsdr-python3.14-mov-cli-4.4.19-dist \
  /nix/store/mh2aq7fnnymfj39brq457fgccyh8v378-python3.14-maestral-1.9.6 \
  /nix/store/zrqjjd5rfkf9js49dxi411v84pk36431-python3.14-beets-audible-1.6.0-dist \
  /nix/store/2chw4qa2a9bvk0d6lkf9h10237mz1fxg-esphome-device-builder-1.24.0-dist \
  /nix/store/mgbni7shsb3zqri6inrzwyfis2yndg6i-python3.13-beets-2.14.1-dist \
  /nix/store/84lqzi8fn69c5774lqcpkl3dwjzc58s8-pantalaimon-0.10.6-dist \
  /nix/store/8rqvsaw7c0yj9id3a3d59w9v6pfals3a-gam-7.43.04-dist \
  /nix/store/sp99nlfbr86fnljz95hs2a47g471chw7-python3.13-beets-alternatives-0.14.5-dist \
  /nix/store/20xfingh14043xz5b2kgvsxj50yb2vmc-pywal16-3.8.15-dist \
  /nix/store/zd2w25c8f8l8yqhxgi4fjw749pr10pg0-morphosis-48.2 \
  /nix/store/7hng8baz8addphdspis0x5h3x372axrf-pywal16-3.8.15 \
  /nix/store/02f677hlg04cy1d04i95sgbvahvg2jl7-python3.13-dnf-plugins-core-4.10.1-man \
  /nix/store/1pfz93s4g7vzi4wi9lld2gxkv7cr7skp-knot-resolver-6.5.0-dist \
  /nix/store/mscgxwl69ry28ja785gdzn9jhyax309j-python3.13-beets-audible-1.6.0-dist \
  /nix/store/rkjxjl5l3pkg662p4hkix6m56anhyd21-python3.14-beets-2.14.1-dist \
  /nix/store/gp2g41bh0glfq3zfank8b8vjh6yp6cxb-supergee-0-unstable-2023-11-21 \
  /nix/store/i0b9x8fsxm5xw6s2dajd4sccx8zsryqv-amd-debug-tools-0.2.20 \
  /nix/store/yid02swqvrrb35s8v4fjr70g0mz6c01c-python3.14-beets-importreplace-0.3-dist \
  /nix/store/d4rxsvzwrwzzknybw6i9qjx0hacj48b9-python3.13-beets-alternatives-0.14.5 \
  /nix/store/ryvlfqfks402jsk83zr1jkjzys062s6a-esphome-2026.9.1-dist \
  /nix/store/9pl2icxbh6hqbis50pdy6yjyh50hhimk-better-control-6.12.1 \
  /nix/store/hx0ymlgvvn80jj0bdvpiwrw4g5s6vbxh-python3.14-beets-alternatives-0.14.5 \
  /nix/store/zqnaigw6s39zhq1bzhsyadsf6plq13mb-python3.14-maestral-1.9.6-dist \
  /nix/store/1qbam17wllh1sll8qjc5yz1x0407vgh4-dnf4-4.24.0 \
  /nix/store/9jqb4as6a3mi3xclklrl37087v5212r0-newelle-1.5.0 \
  /nix/store/lfp7329crwsz21r4xlly838i4pnzvlmf-python3.13-beetcamp-0.24.3 \
  /nix/store/j05f4pgnamszlnjlhmwq60n7j8d68bgs-odoo-19.0.20260104-dist \
  /nix/store/nhcibii4bj2kwy9qzyqi5vkfqdjpvisx-tartube-2.5.231 \
  /nix/store/g2f094cz000cbl3c1y30sh7vvax5pfn8-python3.13-beets-2.14.1 \
  /nix/store/pij039synd4zips3wq46d0d4pb9f0506-python3.13-beets-ytimport-1.13.0 \
  /nix/store/h074nbv0gcc33wrx7zbxl5xrwf3n675z-tauon-13.0.0 \
  /nix/store/fwb7r91mci2wpvkjz0z2bkd5mv6dgwgg-python3.14-beets-importreplace-0.3 \
  /nix/store/mpggqbgmlvxzxqqzhxl39z929fnrm3h8-python3.13-beets-2.14.1-dist \
  /nix/store/ndmdy94jjcf2v20ji1rpygdpm857cqsa-buttermanager-2.5.2 \
  /nix/store/pf1c5mwd10mp2bc6ykxd8qjgpp3amlgm-tarsnapper-0.5-dist \
  /nix/store/vr29waqw4g13mwz81ib2gvi485q9sxfr-gearlever-3.4.7 \
  /nix/store/ar8s0bcb456n2z56676hcqk1nvm2if44-python3.14-maestral-1.9.6-dist \
  /nix/store/7fsn1h3frww98b1zhycs0wsf4149abzl-python3.14-beets-ytimport-1.13.0 \
  /nix/store/1bfx9c59ln6asd65slj7fbnnj3x93pwk-amd-debug-tools-0.2.20-dist \
  /nix/store/8dp8s4k5i6ck642h4mfban7c0mlac6in-python3.14-beets-audible-1.6.0
```
---
### `x86_64-linux`
:x: 9 packages failed to build:

- afew
- aw-qt
- activitywatch
- aurral
- lxd-image-server
- sbomnix
- tartube
- typ2docx
- sasview
:white_check_mark: 50 packages built:

- amd-debug-tools
- beets-minimal
- better-control
- buttermanager
- beets
- deface
- dnf-plugins-core (python314Packages.dnf-plugins-core)
- dnf4
- ebpf-usb
- gam
- gearlever
- gerbolyze
- knot-resolver-manager_6
- maestral
- maestral-gui
- morphosis
- mov-cli
- esphome
- newelle
- pantalaimon
- pantalaimon-headless
- pince
- esphome-device-builder
- odoo19
- python313Packages.beets-alternatives
- python313Packages.beets-audible
- python313Packages.beets-importreplace
- python313Packages.beets-minimal
- python313Packages.beets-ytimport
- python313Packages.dnf-plugins-core
- python313Packages.maestral
- python314Packages.beetcamp
- python314Packages.beets
- python314Packages.beets-alternatives
- python314Packages.beets-audible
- python314Packages.beets-importreplace
- python314Packages.beets-minimal
- python313Packages.beets
- python313Packages.beetcamp
- python314Packages.maestral
- pywal16
- rednotebook
- python314Packages.beets-ytimport
- redlist
- sla2pdf
- supergee
- tarsnapper
- tartube-yt-dlp
- tiddit
- tauon

---
### `aarch64-linux`
:x: 8 packages failed to build:

- afew
- aw-qt
- activitywatch
- lxd-image-server
- tartube
- sasview
- sbomnix
- typ2docx
:white_check_mark: 49 packages built:

- amd-debug-tools
- beets-minimal
- better-control
- buttermanager
- dnf-plugins-core (python314Packages.dnf-plugins-core)
- dnf4
- ebpf-usb
- beets
- aurral
- gam
- gearlever
- gerbolyze
- knot-resolver-manager_6
- maestral
- esphome
- morphosis
- maestral-gui
- mov-cli
- odoo19
- pantalaimon
- pantalaimon-headless
- pince
- esphome-device-builder
- python313Packages.beets
- python313Packages.beetcamp
- python313Packages.beets-alternatives
- python313Packages.beets-importreplace
- python313Packages.beets-minimal
- python313Packages.beets-audible
- python313Packages.dnf-plugins-core
- python313Packages.maestral
- python313Packages.beets-ytimport
- python314Packages.beets
- python314Packages.beets-alternatives
- python314Packages.beets-audible
- python314Packages.beets-importreplace
- python314Packages.beets-minimal
- python314Packages.beets-ytimport
- python314Packages.maestral
- newelle
- redlist
- rednotebook
- python314Packages.beetcamp
- pywal16
- sla2pdf
- supergee
- tarsnapper
- tartube-yt-dlp
- tauon
