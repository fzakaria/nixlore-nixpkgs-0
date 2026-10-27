From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: fix python makeWrapperArgs with __structuredAttrs
Date: Tue, 27 Oct 2026 06:40:34 +0000
Message-ID: <575801.c6435532552@nixpkgs.nixlore.dev>
In-Reply-To: <575801@nixpkgs.nixlore.dev>
References: <575801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575801#issuecomment-6435532552
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 575801`
Commit: [`6b01148e2e976730161c202085951545e40a7cf3`](https://github.com/NixOS/nixpkgs/commit/6b01148e2e976730161c202085951545e40a7cf3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6b01148e2e976730161c202085951545e40a7cf3..pull/575801/head))
Merge: [`4b5971e0c71b9d14bcddc9c25051448185d69268`](https://github.com/NixOS/nixpkgs/commit/4b5971e0c71b9d14bcddc9c25051448185d69268)

Triggered by @Misaka13514 (54669781)
Logs: https://github.com/Misaka13514/nixpkgs-review-gha/actions/runs/40456956516/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/pin1h7ls59dalfrs2760zvb7llp5a6y1-python3.14-beets-ytimport-1.13.0 \
  /nix/store/9zpsj4bhywximfaxgpyd8fmb78x7gdvc-morphosis-48.2 \
  /nix/store/0zqlbjmxpxjkjqgl6i3aps5fifnw85xi-better-control-6.12.1 \
  /nix/store/h85sj0walmvy4gsdkn619v71r9hlzmk3-gerbolyze-3.2.0-dist \
  /nix/store/nqpm2n6qbxj46a8jzivlj2qn8f1hn258-python3.14-mov-cli-4.4.19-dist \
  /nix/store/z023qgl026vsznlzg3vq96r54gk40qm6-sla2pdf-0.0.1-unstable-2023-05-17-dist \
  /nix/store/9jm24p0df6l63zmnq2vhgnmdnxp7542r-python3.13-beetcamp-0.24.3-dist \
  /nix/store/203w0p02nalyam5sx4mkc5f5al5rn24x-python3.14-beetcamp-0.24.3 \
  /nix/store/xpb64yr6m4z2iyy72lq35bmkpjizj55s-pantalaimon-0.10.6-dist \
  /nix/store/apq7azz2n2vidc627k5h80w5wq85zrf8-maestral-qt-1.9.5-dist \
  /nix/store/qnf365j8lzm3rwrh9wjzh4avawzhskcr-python3.13-dnf-plugins-core-4.10.1 \
  /nix/store/6y5kl7a8rcqc361bn3mldn3am7b6hm97-python3.13-beets-2.14.1 \
  /nix/store/hjgd54k90rjcsl1v0p2i4vd6r53k5pmx-python3.13-beets-2.14.1 \
  /nix/store/k9hq6bybabrqpa9bg9h53zqp8jx5yg9m-dnf4-4.24.0-man \
  /nix/store/9vyvb9bdy2qqi5c4dnlh1gri76k65yyd-pince-0.4.5 \
  /nix/store/xk7pibagm9mnmf5j71a3j2y3kljh1gl8-dnf4-4.24.0-py \
  /nix/store/169gxpp7f1an2g6mgrkxydzj62ssn6as-rednotebook-2.43 \
  /nix/store/445djwvbkf5baa1la1v9l99skcvrm00s-python3.13-beets-ytimport-1.13.0-dist \
  /nix/store/fky5nhm7yznfijgxbkkavk43m25mmqnp-python3.14-beets-2.14.1-dist \
  /nix/store/nxb9r9asbd43qm2gyrynkhygf57xhjdr-redlist-0-unstable-2026-01-30 \
  /nix/store/chfa5f3r7ys3n2gw1ybhawnap8hvzxg4-esphome-2026.9.1-dist \
  /nix/store/b3rzfn21xlp0n32z212w097rmp4saq63-python3.13-beets-alternatives-0.14.5 \
  /nix/store/fx1sld3dj7l5mzsriap0px98ddpih2zc-esphome-2026.9.1 \
  /nix/store/fyf2757v8as3v258n0q849wjdvvfw84f-python3.14-beets-2.14.1 \
  /nix/store/4dlxxs7jj29ssq23jb09g1z573lm8cm4-maestral-qt-1.9.5 \
  /nix/store/v6mhmfifw98dlynffi2iiwmawhc4gk4f-gearlever-3.4.7 \
  /nix/store/sdbapr9i8gixydbc2bfmklh1sqj8r87f-pantalaimon-0.10.6 \
  /nix/store/5w3f7ixmx7lp092irmmax8b08dvz4wcf-python3.14-beets-alternatives-0.14.5-dist \
  /nix/store/850p1l45cjb1agbng9zfl5yz4bnn7wcw-python3.14-beets-audible-1.6.0 \
  /nix/store/m13a1yqqxvyh292ih86hdvx8xznjx56z-python3.14-beets-2.14.1-dist \
  /nix/store/kn6chkrn1asjmnvphf69xfb4j3xhdjy2-python3.14-mov-cli-4.4.19 \
  /nix/store/vjk284q63c7fiyqiwm7slrfzkw2p10gd-tartube-2.5.231-dist \
  /nix/store/nfyw6965c3n5nvjchh739grm503ksyvx-ebpf-usb-0-unstable-2022-04-03 \
  /nix/store/5m0psqx6fcmkjijfrjlnp19xlc59za28-python3.13-beets-audible-1.6.0 \
  /nix/store/q55kcg93r5q6jfkqcrgrjlc57m56b6m3-python3.14-beets-ytimport-1.13.0-dist \
  /nix/store/rpx11s3w29yy60lpwzkx9vsc7gd4rbyd-tauon-13.0.0 \
  /nix/store/m8s3whk81lvykqc8qd86m8r1slc3rgch-deface-1.5.0 \
  /nix/store/anj1b7wf59g1761f553xphxvdk9gqilg-odoo-19.0.20260104 \
  /nix/store/g086l3hmp091240gkqr9rn3bzz5h4vai-amd-debug-tools-0.2.20-dist \
  /nix/store/hkz65pal2c0zw387addz5n2mydi07s3h-python3.13-beets-importreplace-0.3-dist \
  /nix/store/5v0w62vhdfy50y88jbwsc6akpn7pz46a-python3.14-beets-audible-1.6.0-dist \
  /nix/store/6b851pwr0wbp3f9gjb7r2cx9jq7g0d96-amd-debug-tools-0.2.20 \
  /nix/store/dl8hblnfbj94dx4yhsckj122r8mhlips-tiddit-3.9.7-dist \
  /nix/store/kb4wj2mwzr06yhgc0vvna6rwp727qr01-tarsnapper-0.5 \
  /nix/store/km1iy11gvamvmrqxmhpv12dvfhpvy9nf-python3.13-beets-importreplace-0.3 \
  /nix/store/9vrq6d4wcdchir02h2znbrf7v63929c1-redlist-0-unstable-2026-01-30-dist \
  /nix/store/r8jbrrq9dsawrnkpnpj5g08bjdnrc9y0-dnf4-4.24.0 \
  /nix/store/dq3myjvwksbbs99iqvbwlqf25xldrjca-python3.14-beets-2.14.1-dist \
  /nix/store/v2amd23k4i5q76ahlynkk1fk4jmvgwfn-python3.14-dnf-plugins-core-4.10.1-man \
  /nix/store/qf6qh8zznqs40720ysf9r73y15fjbcsb-aurral-2.10.0 \
  /nix/store/60rgddklivi3z35iznjsras5xli232xa-python3.13-maestral-1.9.6-dist \
  /nix/store/idrww5s5d8rdnpwbdgzn3n4v5jri2nrg-python3.14-maestral-1.9.6-dist \
  /nix/store/dgzg62nswg4nqhl3kf1mznlimy5h7wyq-supergee-0-unstable-2023-11-21 \
  /nix/store/mh970y5j8h5im5n5c1z8s2f4335ihd3w-python3.14-beets-importreplace-0.3-dist \
  /nix/store/w538q7x9bjkq5nbn3xy9sp4wfkd60ccm-python3.14-beetcamp-0.24.3-dist \
  /nix/store/z1ax3q5i2b965pcwa6whkbh3srrss2ni-python3.13-beets-ytimport-1.13.0 \
  /nix/store/1bghv1n4qgpj45mv3mz5mg0i67kcravl-tarsnapper-0.5-dist \
  /nix/store/a07fccdvjgl6m5lc3nswdajfzfkbafa8-python3.14-maestral-1.9.6 \
  /nix/store/ar9cs9kna7zf7ysgz0vqm4f5s3qia7qa-rednotebook-2.43-dist \
  /nix/store/k9kgrh7xx91rygl8y5kvg6kv2i0h5kj6-python3.14-maestral-1.9.6 \
  /nix/store/f0x1lkn0jqfa98qx0k83albzijgk61fq-python3.14-maestral-1.9.6-dist \
  /nix/store/k8jpiyflvcz1mxxia33m6v4zb7zli4fx-esphome-device-builder-1.24.0 \
  /nix/store/p0ypiahck44n53ki3zcdxp10hj3rl28x-tiddit-3.9.7 \
  /nix/store/67x2vik9cpf5j8z62kvqzcyzy2lwc45n-tartube-2.5.231 \
  /nix/store/4f00kfxw61n8yrc7mmk8zrivzfmbhii6-newelle-1.5.0 \
  /nix/store/v947ll8mqhyi6rm7d2f4x5zpdj719syn-python3.14-beets-importreplace-0.3 \
  /nix/store/pjiiyjz0byv4zibi8yk3n5im2pnzpwsc-sla2pdf-0.0.1-unstable-2023-05-17 \
  /nix/store/2mkmz5g0n1ivcw3in1awgsdwyydhmlm9-buttermanager-2.5.2 \
  /nix/store/cl47kiq4p45zshg2gmi0cfzpndh4ixa9-knot-resolver-6.5.1 \
  /nix/store/8sdmd5i20b2snnw49ysdc82c0nraddji-buttermanager-2.5.2-dist \
  /nix/store/51axmsnnnbf5bbc13hzpir5ffwiqbbqd-odoo-19.0.20260104-dist \
  /nix/store/1j0pygxwmjwb8v9j6a2qiphvxww3wljq-python3.14-beets-2.14.1-dist \
  /nix/store/cxmgqzc7jwm4qjrhby2ii7swrbrbvdx9-python3.13-beets-audible-1.6.0-dist \
  /nix/store/r5b2j661v9m6i92hg5c52vgzwna0182w-python3.13-beetcamp-0.24.3 \
  /nix/store/xqmcqzsm4r1r116gqiama9mvab10szcl-deface-1.5.0-dist \
  /nix/store/6blmv0yycz9lnnj71w725kf58adhwbvz-python3.14-beets-2.14.1 \
  /nix/store/zhn8qakh6x8wl2wq1kj0ijhxx52m4y1b-python3.13-beets-alternatives-0.14.5-dist \
  /nix/store/qlsccvn9ryn1mrxpra8alwqar8gjfp05-python3.13-dnf-plugins-core-4.10.1-man \
  /nix/store/31f8l1xvaz9y4xvz73vimp6pn9gbx2s4-gerbolyze-3.2.0 \
  /nix/store/7pph1brq9nnjkjwp9g3kjcb17s3xmxrz-tauon-13.0.0-dist \
  /nix/store/lyh45w54n5nswl1vncd985hfa4hb2vhb-gam-7.43.04-dist \
  /nix/store/308nhh3qbayb8p8y4ab95xmwl95gi4dc-python3.14-beets-2.14.1 \
  /nix/store/7z0vw6gqv9jmkcwhxibjq3w4l1v2hv8f-python3.13-beets-2.14.1-dist \
  /nix/store/bv57v4ypmh91x9kkj0iyaycm0qcd13y5-knot-resolver-6.5.1-dist \
  /nix/store/87r67jkyh1l2biyv9j2akqgqawillgj3-python3.14-beets-alternatives-0.14.5 \
  /nix/store/87pjzx697rlvwx994ygvpr1j01nd35fh-python3.14-dnf-plugins-core-4.10.1 \
  /nix/store/dv0hj30r1cam8drsbininbzswkyhl20m-python3.14-beets-2.14.1 \
  /nix/store/jp3k3ny5h02ipslsdjndw7lzc58iggcw-python3.13-beets-2.14.1-dist \
  /nix/store/mhar57bycr9hhhj4g4nvh2sh0bz7fk2s-esphome-device-builder-1.24.0-dist \
  /nix/store/8sgmd42lrc69r3539bkf33lh59qk1gi2-pantalaimon-0.10.6-dist \
  /nix/store/b2lysz3sgcskkw7brwa4pscj9gq6cpwp-pantalaimon-0.10.6 \
  /nix/store/mv2lrgmaxa9ppf30yvbwk21zpv56ad3d-python3.13-maestral-1.9.6 \
  /nix/store/q00fgs2y1xyka14d5b2244gg3i5l6b16-gam-7.43.04
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/gp2g41bh0glfq3zfank8b8vjh6yp6cxb-supergee-0-unstable-2023-11-21 \
  /nix/store/f3bgpsl22b145hnzd01wahadgn4ypnya-odoo-19.0.20260104-dist \
  /nix/store/mm477l4hjw8b612iadhb3dym6ggd1mk2-python3.14-beets-2.14.1-dist \
  /nix/store/84lqzi8fn69c5774lqcpkl3dwjzc58s8-pantalaimon-0.10.6-dist \
  /nix/store/hx0ymlgvvn80jj0bdvpiwrw4g5s6vbxh-python3.14-beets-alternatives-0.14.5 \
  /nix/store/nnv7kd3khcxy53kgf3l9hp05l4qj5irc-better-control-6.12.1 \
  /nix/store/9brvkg4gs28980rbd5nzn6sxbrs5dqnk-python3.14-beets-2.14.1 \
  /nix/store/857smrm3i2rqmlvg6vqglhnz1wkafs3k-gerbolyze-3.2.0-dist \
  /nix/store/4w4jf06rc2w1n9bxkq9xzydmjchvpmig-python3.14-dnf-plugins-core-4.10.1 \
  /nix/store/h5sda0a7qivwpxqjy3h0r7rznkxnjy4d-python3.13-maestral-1.9.6-dist \
  /nix/store/bzfp88i3r33il65iv3vyljws6jj0a69p-maestral-qt-1.9.5-dist \
  /nix/store/k29bgy389zqygp3rpc52804jhg5bvmi3-esphome-device-builder-1.24.0 \
  /nix/store/ndmdy94jjcf2v20ji1rpygdpm857cqsa-buttermanager-2.5.2 \
  /nix/store/lp01w3h618bw7h174lbzpdd8afvfw58s-python3.14-mov-cli-4.4.19 \
  /nix/store/nvq037gfxyqc805vhdvd30j110q8nhm9-maestral-qt-1.9.5 \
  /nix/store/5hznhrw25gw7k1sxspb2k0mg00za0mnh-rednotebook-2.43 \
  /nix/store/ar8s0bcb456n2z56676hcqk1nvm2if44-python3.14-maestral-1.9.6-dist \
  /nix/store/acn6qpygbp3nnxvrywy5a1byknfsvpyp-redlist-0-unstable-2026-01-30-dist \
  /nix/store/mpggqbgmlvxzxqqzhxl39z929fnrm3h8-python3.13-beets-2.14.1-dist \
  /nix/store/z4nl60nk0s8qr0a55jwg2x6n9in4q7dx-knot-resolver-6.5.1 \
  /nix/store/yid02swqvrrb35s8v4fjr70g0mz6c01c-python3.14-beets-importreplace-0.3-dist \
  /nix/store/xqw7810jpymg9z3519kyn8wd873hwirr-gearlever-3.4.7 \
  /nix/store/1m6b4q66fmp9jaixl10xzm0hzrabz489-esphome-device-builder-1.24.0-dist \
  /nix/store/xrx8g25wn9jdyl90jb4xgxwy5d126akl-tauon-13.0.0-dist \
  /nix/store/rkjxjl5l3pkg662p4hkix6m56anhyd21-python3.14-beets-2.14.1-dist \
  /nix/store/5vw9yrk9cmgfg7n2gyq1cz3rigmm64rm-python3.14-mov-cli-4.4.19-dist \
  /nix/store/3mla6dgk34vy5jy5lvrd7sh4d18q527r-python3.14-beets-alternatives-0.14.5-dist \
  /nix/store/02f677hlg04cy1d04i95sgbvahvg2jl7-python3.13-dnf-plugins-core-4.10.1-man \
  /nix/store/1bkg208d6w734arcz6s9xnf49yrrmynj-pantalaimon-0.10.6 \
  /nix/store/g2f094cz000cbl3c1y30sh7vvax5pfn8-python3.13-beets-2.14.1 \
  /nix/store/50pzlb4i7v07rsk1bks3p48i6hp98w9j-python3.14-beetcamp-0.24.3 \
  /nix/store/w2mmcq3y0fblxdaqnkcx3k8lkny71s65-odoo-19.0.20260104 \
  /nix/store/m5nj4capdbgxx6i3w1mr7b1b39pj4qqk-aurral-2.10.0 \
  /nix/store/hyhj3m7r3n2rddgjxg108fpgdsgqrkyy-pantalaimon-0.10.6 \
  /nix/store/lfp7329crwsz21r4xlly838i4pnzvlmf-python3.13-beetcamp-0.24.3 \
  /nix/store/yihdmx19zsrc6f6ccrcfvx5xixf7rjd6-python3.14-dnf-plugins-core-4.10.1-man \
  /nix/store/zqnaigw6s39zhq1bzhsyadsf6plq13mb-python3.14-maestral-1.9.6-dist \
  /nix/store/3ai7i1wbkaq7596ds0a93byr9nm9sjb2-python3.14-beets-2.14.1-dist \
  /nix/store/yiza9hl7rrpkn22540fh3wfii8y57wv2-python3.14-beets-ytimport-1.13.0-dist \
  /nix/store/5ipf7da4qr05yfplxq11cgr1d4c0cv2r-python3.13-beetcamp-0.24.3-dist \
  /nix/store/x7m251yfrn6rppvnxhjqx8z07pc9a9hx-esphome-2026.9.1-dist \
  /nix/store/gl9dvgbhrw5gv2x5bjblxagbb19xcg45-python3.14-beets-2.14.1 \
  /nix/store/mscgxwl69ry28ja785gdzn9jhyax309j-python3.13-beets-audible-1.6.0-dist \
  /nix/store/75lbadnqvs5yvlgkiw84c0hq9hh39ckj-sla2pdf-0.0.1-unstable-2023-05-17-dist \
  /nix/store/j7pvwpcl422h0as7hlarfhxl42xqzni1-tartube-2.5.231-dist \
  /nix/store/mh2aq7fnnymfj39brq457fgccyh8v378-python3.14-maestral-1.9.6 \
  /nix/store/qs8xilwssqaz49jzmj3qigcmsqqk9c33-ebpf-usb-0-unstable-2022-04-03 \
  /nix/store/dh6j9vfb7ngaj70f2h94min1hha9nrx4-python3.13-dnf-plugins-core-4.10.1 \
  /nix/store/vbpfjh6fypbfga0b8pn5qbzdpl6byp1q-python3.14-beetcamp-0.24.3-dist \
  /nix/store/wvyf900nd83f0kbd7yi5lpvrzdgd2bpv-python3.14-beets-2.14.1 \
  /nix/store/2az09gdqjyh5cdvh47fzrs4wppcr6kfa-tauon-13.0.0 \
  /nix/store/ajlffn38qdpbhfh3cc6j6f79cl8fpcjb-python3.14-beets-ytimport-1.13.0 \
  /nix/store/qgqhp9nrdi2xzkx3zf1ilr6dmffk4zkx-tarsnapper-0.5 \
  /nix/store/rhf4kmb1vn5yd6id6x9na2sbnvgm91ay-tartube-2.5.231 \
  /nix/store/i0b9x8fsxm5xw6s2dajd4sccx8zsryqv-amd-debug-tools-0.2.20 \
  /nix/store/sp99nlfbr86fnljz95hs2a47g471chw7-python3.13-beets-alternatives-0.14.5-dist \
  /nix/store/fwb7r91mci2wpvkjz0z2bkd5mv6dgwgg-python3.14-beets-importreplace-0.3 \
  /nix/store/8dp8s4k5i6ck642h4mfban7c0mlac6in-python3.14-beets-audible-1.6.0 \
  /nix/store/xfrxqx5adxzfdsw7q9hm83x8qpngppbl-python3.13-beets-ytimport-1.13.0 \
  /nix/store/b28s6pk828nq528894pymxgd5l1jdwbz-python3.13-beets-ytimport-1.13.0-dist \
  /nix/store/kwcihmb3g796r40girddrilxl4isd6pj-python3.13-beets-audible-1.6.0 \
  /nix/store/1qbam17wllh1sll8qjc5yz1x0407vgh4-dnf4-4.24.0 \
  /nix/store/hmgvxbw2wgmyc8gpsynv1r3lnqcc54f1-gerbolyze-3.2.0 \
  /nix/store/wc194hgp164vm6jli5n5ziqxkfbf3jai-python3.14-beets-2.14.1 \
  /nix/store/s131dp642k67ngvxkdj16ax8k950ciyc-python3.14-beets-2.14.1-dist \
  /nix/store/cr2ii37p182cig8ygim6y3jbj81l47xv-python3.13-beets-importreplace-0.3 \
  /nix/store/7a55szn1kxpxirmlrk0bbcgs5fswhsfb-knot-resolver-6.5.1-dist \
  /nix/store/wvj69pbkhz5zr9cn4l55m2kh97qljg0z-dnf4-4.24.0-py \
  /nix/store/v6gmkcknwhnqxkp1v2dywpclm283l0ia-redlist-0-unstable-2026-01-30 \
  /nix/store/ky7nsdyh6hdisjrf0q0700998mdd5zxb-rednotebook-2.43-dist \
  /nix/store/pf1c5mwd10mp2bc6ykxd8qjgpp3amlgm-tarsnapper-0.5-dist \
  /nix/store/35l6m99wmcn16rx2p6hyaq79qpnhd67k-sla2pdf-0.0.1-unstable-2023-05-17 \
  /nix/store/78s1b6654d3dfkmmrh5ylz9nabxmchwz-python3.13-beets-2.14.1 \
  /nix/store/9fk9cfvap9i5f6cr9vf8q452irxj4c4a-gam-7.43.04-dist \
  /nix/store/d4rxsvzwrwzzknybw6i9qjx0hacj48b9-python3.13-beets-alternatives-0.14.5 \
  /nix/store/n5kkyqyiplqwx2hy6vqq45427v8wl2sj-buttermanager-2.5.2-dist \
  /nix/store/3404z97h16bzdnrpnjkclvn84fdaafhy-python3.13-maestral-1.9.6 \
  /nix/store/pimbk3380zlzf9i49vd6zg83ycrnqc4i-python3.13-beets-importreplace-0.3-dist \
  /nix/store/lasrg37g7r3s35agaczigc441k8h6ihc-python3.14-maestral-1.9.6 \
  /nix/store/fz0wfv27j03i23gh11wx67g8jgn4c8wf-pince-0.4.5 \
  /nix/store/mgbni7shsb3zqri6inrzwyfis2yndg6i-python3.13-beets-2.14.1-dist \
  /nix/store/shj19r3c568rz56hwp6c99qp5rwyx42l-pantalaimon-0.10.6-dist \
  /nix/store/plhbgixs5pgfhh1z2mhcr6hqdvn65zg3-gam-7.43.04 \
  /nix/store/1bfx9c59ln6asd65slj7fbnnj3x93pwk-amd-debug-tools-0.2.20-dist \
  /nix/store/zd2w25c8f8l8yqhxgi4fjw749pr10pg0-morphosis-48.2 \
  /nix/store/zrqjjd5rfkf9js49dxi411v84pk36431-python3.14-beets-audible-1.6.0-dist \
  /nix/store/6r5w18flxznlww6ml0z006rgav5b7y57-dnf4-4.24.0-man \
  /nix/store/g538anz2d1cfidmhwvadammz1698b89n-esphome-2026.9.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://qwq.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    qwq.cachix.org-1:6oLjcmKAkh2QcM2eB4CU7daxcv4N7W28p0mAjZaqZOQ=
  ' \
  /nix/store/k71jj333xfgjcmd4ancl42y31xhglkc7-python3.14-maestral-1.9.6 \
  /nix/store/vpagrnx19agqgkvn7qfm3ppfxn4yd8y1-python3.13-beets-ytimport-1.13.0 \
  /nix/store/vxm8lidr66y36zahiyf8b62inxg2j0a2-python3.13-beets-2.14.1-dist \
  /nix/store/7ys7jnzqayvnq4jqsqny5rsbw06yg3da-python3.14-beets-ytimport-1.13.0-dist \
  /nix/store/akp8v9yw59x1dahi1ic0rcq89a9451y5-python3.14-mov-cli-4.4.19 \
  /nix/store/l9v4hwmsyrxf2hgwdm8yp3j7g9nhgz3l-python3.14-beets-ytimport-1.13.0 \
  /nix/store/l88q9m1gplb74fxz33lddp3j449l6vcq-python3.14-beets-audible-1.6.0-dist \
  /nix/store/v7b0d8yf5qmi8pjn6fmig71spxls148y-buttermanager-2.5.2 \
  /nix/store/0ccijj4wllg8rjb9nnhy8vw3s4c6ckv3-python3.13-maestral-1.9.6-dist \
  /nix/store/j6r99dk591a1k71ffm9xaqf5izybjgz0-tarsnapper-0.5 \
  /nix/store/cy7wxrvwfsapcb9cr9mx3yxfvll6m9sh-python3.14-maestral-1.9.6-dist \
  /nix/store/i7r26z0md0c0c04l7ahxrpj71ql1kfb7-redlist-0-unstable-2026-01-30-dist \
  /nix/store/fgxlnq7dz08f9vqk48r8kb51gyp1gr5b-python3.14-beets-2.14.1-dist \
  /nix/store/bpd21a0pidgdyaki7lqj96s9ahsyws2j-pantalaimon-0.10.6-dist \
  /nix/store/k2pgr1kkbkpbkrx98sswp75i2v6bajva-deface-1.5.0 \
  /nix/store/m9s99fz81mb93rms77cb4xs7pn69nkrm-python3.13-beets-audible-1.6.0-dist \
  /nix/store/s3s1757bz7h1x2mnwnnhxarqivk8r8kn-python3.14-maestral-1.9.6-dist \
  /nix/store/kb4pa5wdd3mc1ibp0wrvnqxq93ml16f9-python3.13-beets-audible-1.6.0 \
  /nix/store/i47624fhnv5v4f90f9xnk76syasay8xw-python3.14-beets-audible-1.6.0 \
  /nix/store/fqr3z0xmhlh7s9si91gsrmy0d7cqrpvp-python3.14-beets-importreplace-0.3-dist \
  /nix/store/glhmjahz6x60r901d4mfxywg4yym03b6-python3.13-beets-importreplace-0.3-dist \
  /nix/store/gvg3iymrcsacbfcqxxl328fr5f7lklhp-python3.14-beets-importreplace-0.3 \
  /nix/store/f00gnymx54vkk5pjjn1q4yiw0qgf3cv4-redlist-0-unstable-2026-01-30 \
  /nix/store/w1cmlhdf92czh2sp9ygafi1byycd3y72-python3.13-beets-2.14.1-dist \
  /nix/store/kd84q063jcm0klz809ns880yb3pjc5f8-python3.14-beets-2.14.1 \
  /nix/store/lbi3hdz15bj1rspj60fp3lpm001cr5dv-python3.14-beetcamp-0.24.3 \
  /nix/store/6d9spzvw6swhz29bp2hkslb7fdq09n99-python3.14-beets-2.14.1-dist \
  /nix/store/nzh27xpxz9qvfpi1bwrkg1jlnhps2g9g-python3.14-beets-2.14.1 \
  /nix/store/97bclnybm2is9zgw8l72kxjhmhsk69pm-pantalaimon-0.10.6-dist \
  /nix/store/wam7y8z33cn1gvpb3h3pfdjgvvggfkrd-python3.14-beetcamp-0.24.3-dist \
  /nix/store/ndp0a9rvd2lvfsf4y1skd3rawk231drp-python3.13-beetcamp-0.24.3-dist \
  /nix/store/1jw6jn4s9xzhi55n7hmjszxnwy5fwpk2-gam-7.43.04-dist \
  /nix/store/dpvf54rnsjrjyz8g5daxp2jgmlpshmhg-knot-resolver-6.5.1-dist \
  /nix/store/8vk5njbvz4npc0m10bqz501c25ph8wm6-python3.14-beets-alternatives-0.14.5-dist \
  /nix/store/5m87svlzs243vfax6nmlml45dpq46lcm-python3.14-maestral-1.9.6 \
  /nix/store/y1g02xjbbn535ab86jac30vh1v30cbx4-buttermanager-2.5.2-dist \
  /nix/store/8z0g0s4py52v4sgii61sm9rw1a7jkxrd-python3.14-mov-cli-4.4.19-dist \
  /nix/store/assqi8mkx67a6gmbl2pq8rqrs3ll7w29-python3.14-beets-2.14.1-dist \
  /nix/store/fqdjd93z4g44jbv0cpyjfh5q1rxh9yir-python3.13-beets-ytimport-1.13.0-dist \
  /nix/store/72r57yq3flcdkhh6lnkdkz6r1wzabzzx-python3.13-maestral-1.9.6 \
  /nix/store/p3fn267yl962z3rlqs11r86k8hscnd5a-deface-1.5.0-dist \
  /nix/store/wmws3xbgxf09i2ds0qv1vrg6w54xqb3l-python3.13-beetcamp-0.24.3 \
  /nix/store/jsnjnkwa3788zwkp9xfwcjfs9zcpn4bx-python3.14-beets-2.14.1-dist \
  /nix/store/cd0xwlxi970lcwdx2xl4dpklh8xgca7f-python3.13-beets-alternatives-0.14.5-dist \
  /nix/store/9qy3g67jxfj02kggyj5nqwzc4y9qi76g-python3.13-beets-alternatives-0.14.5 \
  /nix/store/3mlpal12jcl68rxw8r4al3mn0kc5ap7j-python3.13-beets-importreplace-0.3 \
  /nix/store/dpq1k8ks7midff2mihv5sj0jll0vwc2b-knot-resolver-6.5.1 \
  /nix/store/ywpy40pjmxlyflyyvq4bc803x393fyv7-python3.13-beets-2.14.1 \
  /nix/store/mkmkfdmw7gl5qdgg837nc49cxm33ais5-pantalaimon-0.10.6 \
  /nix/store/866p3jxbrrgskf1r0q98rf3jvs8pvkr3-pantalaimon-0.10.6 \
  /nix/store/knryq01f3bq89hszwj1vrxdpgg7z14jy-python3.14-beets-2.14.1 \
  /nix/store/f87ls94f2cqmskg64blpckxc0q3sv5a0-python3.14-beets-alternatives-0.14.5 \
  /nix/store/wmf0bxfxza4x6pj1mgbpshi0cca2bxcr-tarsnapper-0.5-dist \
  /nix/store/prf0zlk8pfi7lshvfn1sq69ldk8gv1mn-gam-7.43.04 \
  /nix/store/18djl0zh3pw4k8scdcn0zkfz095glgb4-python3.13-beets-2.14.1 \
  /nix/store/yd9qdgx1pl43lb2yvf3rnhcy9hqi74lp-python3.14-beets-2.14.1
```
---
### `x86_64-linux`
:x: 7 packages failed to build:

- afew
- aw-qt
- activitywatch
- tartube
- sbomnix
- typ2docx
- sasview
:white_check_mark: 50 packages built:

- amd-debug-tools
- beets-minimal
- better-control
- buttermanager
- beets
- dnf-plugins-core (python314Packages.dnf-plugins-core)
- dnf4
- ebpf-usb
- deface
- aurral
- gam
- gearlever
- gerbolyze
- knot-resolver-manager_6
- maestral
- maestral-gui
- morphosis
- mov-cli
- esphome
- esphome-device-builder
- pantalaimon
- pantalaimon-headless
- pince
- odoo19
- newelle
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
- python314Packages.beets-ytimport
- python314Packages.maestral
- redlist
- python313Packages.beets
- python313Packages.beetcamp
- rednotebook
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
- newelle
- sasview
- tartube
- sbomnix
- typ2docx
:white_check_mark: 47 packages built:

- amd-debug-tools
- beets-minimal
- better-control
- beets
- dnf-plugins-core (python314Packages.dnf-plugins-core)
- dnf4
- ebpf-usb
- buttermanager
- aurral
- gam
- gearlever
- gerbolyze
- knot-resolver-manager_6
- maestral
- maestral-gui
- morphosis
- mov-cli
- esphome
- odoo19
- pantalaimon
- pantalaimon-headless
- pince
- esphome-device-builder
- python313Packages.beets-alternatives
- python313Packages.beets-audible
- python313Packages.beets-importreplace
- python313Packages.beets-minimal
- python313Packages.beets
- python313Packages.beetcamp
- python313Packages.maestral
- python314Packages.beetcamp
- python314Packages.beets
- python314Packages.beets-alternatives
- python314Packages.beets-audible
- python314Packages.beets-importreplace
- python314Packages.beets-minimal
- python313Packages.dnf-plugins-core
- python314Packages.maestral
- python313Packages.beets-ytimport
- rednotebook
- python314Packages.beets-ytimport
- redlist
- supergee
- tarsnapper
- sla2pdf
- tartube-yt-dlp
- tauon

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 5 packages failed to build:

- afew
- esphome
- esphome-device-builder
- sbomnix
- typ2docx
:white_check_mark: 28 packages built:

- beets
- beets-minimal
- buttermanager
- deface
- gam
- knot-resolver-manager_6
- maestral
- mov-cli
- pantalaimon
- pantalaimon-headless
- python313Packages.beetcamp
- python313Packages.beets
- python313Packages.beets-alternatives
- python313Packages.beets-audible
- python313Packages.beets-importreplace
- python313Packages.beets-minimal
- python313Packages.beets-ytimport
- python313Packages.maestral
- python314Packages.beetcamp
- python314Packages.beets
- python314Packages.beets-alternatives
- python314Packages.beets-audible
- python314Packages.beets-importreplace
- python314Packages.beets-minimal
- python314Packages.beets-ytimport
- python314Packages.maestral
- redlist
- tarsnapper
