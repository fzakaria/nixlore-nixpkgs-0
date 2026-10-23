From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.evdev: 1.9.3 -> 2.0.0
Date: Fri, 23 Oct 2026 08:10:40 +0000
Message-ID: <555764.c6360494372@nixpkgs.nixlore.dev>
In-Reply-To: <555764@nixpkgs.nixlore.dev>
References: <555764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555764#issuecomment-6360494372
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 555764`
Commit: [`5d59a95941b41beb7bbd480f9ef16f2964efc07e`](https://github.com/NixOS/nixpkgs/commit/5d59a95941b41beb7bbd480f9ef16f2964efc07e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5d59a95941b41beb7bbd480f9ef16f2964efc07e..pull/555764/head))
Merge: [`0dd4abb96a7c77dbd6f610a76ce20b9e7ab93915`](https://github.com/NixOS/nixpkgs/commit/0dd4abb96a7c77dbd6f610a76ce20b9e7ab93915)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39913679943/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7inzi5h6jvfb16p9sfhg9l36crxyi7pk-openfreebuds-0.18.0-dist \
  /nix/store/payp02fzj742872zvc4air7fg37222dp-python3.13-plover-last-translation-0.0.2 \
  /nix/store/x9rmslbifxkmmmy0vqi4bbd6m9ks0zwz-python3.14-plover-lapwing-aio-1.5.0 \
  /nix/store/z8lrll1zd2i0w9wxdhq95w9zs8nrjws4-keepmenu-1.5.1 \
  /nix/store/9wp69mvc0cv4868gxsmjknxym2iky6h4-python3.14-evdevremapkeys-1.0.3-dist \
  /nix/store/anin7vyzgh5vd5g08wyrx8rrxc2qim0l-python3.13-plover-dict-commands-0.2.5 \
  /nix/store/2w8mrgg0c948jh47g101sy2x8v4mf4zx-python3.13-pynputfix-1.8.2 \
  /nix/store/yzyb7wqx6nqkra4mbmqdyl2j8lprzczm-python3.14-plover-modal-dictionary-0.0.3-dist \
  /nix/store/s316w6n25yisr6lx6ikkc7ca90jj9flr-python3.13-plover-4.0.2-dist \
  /nix/store/xxk4bpywhjgwk02179l8f779fh171kmx-python3.14-pynputfix-1.8.2-dist \
  /nix/store/kp377llgkhs0h284qbg62g1xa4nwc6j9-python3.13-plover-lapwing-aio-1.5.0-dist \
  /nix/store/l0yv9yiy65nghliln3bshsq53zxz1rpn-python3.14-ds4drv-0.5.1-dist \
  /nix/store/cp4p4gr351ln49c7k1lrqw2kd1nqbz9w-python3.14-plover-python-dictionary-1.2.1-dist \
  /nix/store/n7hj4jisw6xr48wsgk1y7lw5dg0jsr4h-python3.14-pynput-1.8.2 \
  /nix/store/c4yiyryzz5rgx87ca9i33pi0sf3mz7v9-remarkable-mouse-unstable-2024-02-23-dist \
  /nix/store/cw5bq3r20qg8ka1vxinjpr30a9cwzq3j-python3.14-pynput-1.8.2-dist \
  /nix/store/gipail39nxvddlvmxzk3ypg8my0axkw0-python3.13-plover-stitching-0.1.0 \
  /nix/store/0pjs1pqvmgvsris4s34hlgxcc6wvipa3-python3.14-plover-last-translation-0.0.2 \
  /nix/store/wxy5g6smnj6s5b2cnz2108m5y70wy0wa-input-remapper-2.2.1-dist \
  /nix/store/awp9xf4ri30rpb51wjzyckpdm4l0xd60-python3.14-plover-5.4.0-dist \
  /nix/store/crkgpxd02wfd5f1ms3hm8d8g0m52m8bv-python3.13-evdev-2.0.0 \
  /nix/store/634nqq593bfv5yhc1jjwnwqq820la3ip-python3.13-plover-5.4.0-dist \
  /nix/store/64sm4iraiki2s58bcq8f7f8kg9gcpnlp-oversteer-0.8.3 \
  /nix/store/z2q1vap7w095sk05fbfgjx9gmq2cxb80-python3.13-plover-python-dictionary-1.2.1-dist \
  /nix/store/3q9b6sr00sp87pg17ngh5gzpxjg8gv59-python3.14-evdevremapkeys-1.0.3 \
  /nix/store/kzfbpms5wf1xhi7kcrqasiivv7yd6nxy-lutris-0.5.22 \
  /nix/store/szb680wj83xdgjc95n071r6gw2f53z9y-python3.14-plover-last-translation-0.0.2-dist \
  /nix/store/hn3ip47gnd7p9yw1i2rf8prqlkd9qfdr-python3.13-ds4drv-0.5.1-dist \
  /nix/store/h91v3iqgx296lkhrfd2jzbjw6zf3gfly-geis-2.2.17 \
  /nix/store/60s8ix0mf20wsg8jljpp5i0ijl2ha6y8-sc-controller-0.7.2-dist \
  /nix/store/qr249xwgvlhsb9fd8xqkwl988p74wz5l-python3.14-plover-4.0.2-dist \
  /nix/store/12gpdajspvgxys1qgckd01rcnrqbyydk-python3.14-evdev-2.0.0-dist \
  /nix/store/jmdqqiqn3whxhbq390rqj789caiyhyml-python3.14-plover-4.0.2 \
  /nix/store/jrpcrwsqjaxclvpa2gpdfk1qg3sdhbw2-python3.14-boxflat-1.35.5 \
  /nix/store/1qa5xq0hk2zbrm0dx4fnd07qfhnphylh-python3.14-plover-4.0.2 \
  /nix/store/njq7wya3q73v9gclj95k46ccjxaz8s0f-remarkable-mouse-unstable-2024-02-23 \
  /nix/store/vici4fz37134p4jmn2nsqvh2j1mq1l5w-solaar-1.1.20-dist \
  /nix/store/1mfn7mxidic0vnwnsi8jx583bm5bp6il-python3.14-plover-stitching-0.1.0-dist \
  /nix/store/cwhd3iv8m3695a0h743ksdjbj1lybka2-python3.14-plover-lapwing-aio-1.5.0-dist \
  /nix/store/8mmwgapggsgndljrim2lvsihj1ki0lcr-handheld-daemon-4.1.12-dist \
  /nix/store/a961anvcb10204j1ilg147w5d5n14bnn-bitwarden-menu-0.6.0-dist \
  /nix/store/5zzxfa0bk2fc0grlfsi7nlz5kj3pdsfh-python3.13-evdev-2.0.0-dist \
  /nix/store/hsa6x5zh2l39gyy7rkx6qp0lfpy7gk0j-python3.14-plover-dict-commands-0.2.5 \
  /nix/store/6ryg1hjk98i382iw56v80madm3pmzqia-python3.14-boxflat-1.35.5-dist \
  /nix/store/3cdg6n2md086fqc12vf51z32zlcwaxff-openfreebuds-0.18.0 \
  /nix/store/k1vpxccq8i5j96msbq1c5fzl06ya17gd-python3.13-plover-last-translation-0.0.2-dist \
  /nix/store/0dn6rp761as32q7cjn8l41l5hpppvcz8-python3.13-plover-dict-commands-0.2.5-dist \
  /nix/store/0vkk694vazcwflkhfdj2r1wn8xxf7zil-owocr-1.26.8-dist \
  /nix/store/l38cxf8qj9yhcikrb1i1gn5gklq3byfn-python3.14-persistent-evdev-unstable-2022-05-07 \
  /nix/store/jvi39jlyrjhap3g8kk8pmz87j5iv6afn-python3.14-plover-5.4.0 \
  /nix/store/g1iwzjxfi08qf1y3y34pngnhf6njafss-streamcontroller-1.5.0-beta.14 \
  /nix/store/qq2qws3xy6ahwd7b6inx64m56m1ma7i6-python3.14-plover-modal-dictionary-0.0.3 \
  /nix/store/5f7p276mxva5p5dgbmccw4ivlb8r5g9l-tuxbox-3.6.0-dist \
  /nix/store/i9cinc2hrb58alzam8628ij0011afy6i-python3.14-evdev-2.0.0 \
  /nix/store/2l76cfrh4v1sw3bjzym7p3zrl99739j3-python3.13-ds4drv-0.5.1 \
  /nix/store/6qy0yklwwnaa6a7sri8hzd7ascjn3z94-tuxbox-3.6.0 \
  /nix/store/7pdz7ryjc29cakpw94iz462r3hdcsggf-solaar-1.1.20-udev \
  /nix/store/5granlv9195bfwxp310s807rqdikqg4j-python3.14-pynputfix-1.8.2 \
  /nix/store/m503dy57iccchc7r25qxp8vy4rsq86sc-python3.13-plover-stitching-0.1.0-dist \
  /nix/store/vdi008pdqslxis52s0rnwjv5r04djzi5-piper-0.8 \
  /nix/store/9qyjx7x3viq55q2p9pdyl25qn168dxr3-python3.13-plover-lapwing-aio-1.5.0 \
  /nix/store/z1ghfb9shkaqdcbvr3yc15i6cjc7lhi2-python3.13-plover-modal-dictionary-0.0.3-dist \
  /nix/store/ywy8iskr2ibdnd4dv2mnzgcxqdcs4qjx-python3.14-plover-5.4.0-dist \
  /nix/store/8y0n19831g8k8wy6sbbjd9vry17n15sm-python3.14-plover-4.0.2-dist \
  /nix/store/fxn808zq9qy7ddba2bgsgkp1j3cg416y-joycond-cemuhook-0-unstable-2024-12-27 \
  /nix/store/qca4jjs0vwpv4hnx75sd2732n4yd3k3m-solaar-1.1.20 \
  /nix/store/6i05mcwvf56hjshhw53s0flnzsgr5d67-pokete-0.9.1 \
  /nix/store/m96s6mz0h4lx5gi62j3p4nk51rizs2ia-python3.13-pynput-1.8.2 \
  /nix/store/p9n45gf7sz58vd19wq7yj1bjfbhb63c4-python3.14-plover-python-dictionary-1.2.1 \
  /nix/store/1l23iqk81sygwxjan922xdfz3gsa34ci-lutris-unwrapped-0.5.22 \
  /nix/store/bi8jzrds0i6kx13l2bccs4dmk79cj0a8-input-remapper-2.2.1 \
  /nix/store/ixmw0fa1jwwb3d0p9mgi2ygvb97idxli-python3.13-pynputfix-1.8.2-dist \
  /nix/store/dnr3yfngvxw592z34bw5sijdskrrjp86-bitwarden-menu-0.6.0 \
  /nix/store/6q9kpzh5fs5ax84sw9glm5wrv3ivanbz-xkeysnail-0.4-dist \
  /nix/store/hbq3klvbvx1yrka51spij9h5p7kp8v2k-python3.13-plover-modal-dictionary-0.0.3 \
  /nix/store/cdrb45i2qdfym3cfxgz27vhjw3ysrvfc-lutris-0.5.22 \
  /nix/store/ziypyd1xaf4122fn8q9y853r8xhl10g1-python3.14-plover-dict-commands-0.2.5-dist \
  /nix/store/gm11qzsgw3z2ys9jn19vxb43ww04ga0h-evemu-2.7.0 \
  /nix/store/1djp9id9hvy2rwxi9apj9h6v2qarq913-sc-controller-0.7.2 \
  /nix/store/ylxm1w9bch8cwalia6fns6xgxmjcyh91-handheld-daemon-4.1.12 \
  /nix/store/phbjkdaavbzfqf02fakkcqmlx9h0cbyf-python3.13-plover-python-dictionary-1.2.1 \
  /nix/store/vf1q1vl2vb5dxrv637c3875878636769-keepmenu-1.5.1-dist \
  /nix/store/1nfpr29wsgcsidpwrlvy695d80j3p69q-python3.13-plover-5.4.0 \
  /nix/store/a4mbdhvajr71p1qf3s3hx4dgjgqksd1z-python3.13-pynput-1.8.2-dist \
  /nix/store/5fsrsylcmvswbhlf68ywb49d0dr4xk0w-owocr-1.26.8 \
  /nix/store/fdyskspdg8kj2ijyzz0q6fcr7nr7x2a0-mouser-3.7.3 \
  /nix/store/b675m9nibzifwpjcvqjnwvvvscrx34li-python3.14-ds4drv-0.5.1 \
  /nix/store/vlwx4j7awli7nppih4yfchzy4sckaqfs-joycond-cemuhook-0-unstable-2024-12-27-dist \
  /nix/store/6qbrwnk4c56siz64yxyd480lf3gszq5z-python3.13-plover-4.0.2 \
  /nix/store/7b9n78yrzyz8mg9163mpa8n9y3agajk5-python3.14-plover-stitching-0.1.0 \
  /nix/store/qkwcbvipz0nyr5lp8r5965gah3jmwvnl-python3.14-plover-5.4.0 \
  /nix/store/mmfqxdcap69qxfs37wx7lkdqpwl8xzdj-libratbag-0.18 \
  /nix/store/zwa3v8znplvs0smafpz75svjw3fxqczq-xkeysnail-0.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nilmvhxy8aj6h63i28xjmhic7w2pgmnm-pokete-0.9.1 \
  /nix/store/3y0yfsjbqnzm291iq234z25l48fzzarl-python3.13-plover-modal-dictionary-0.0.3 \
  /nix/store/yk8hrp2zm2siiaf5kji82ip26qpb2sgg-python3.13-plover-lapwing-aio-1.5.0 \
  /nix/store/ygd3f5ckhc6w2fz0mz79bn83isl1wp0g-python3.13-plover-4.0.2-dist \
  /nix/store/icxl01b7bydxpzjrfq2r3ahh0nkc6cw4-python3.14-plover-4.0.2-dist \
  /nix/store/jk7n02z7hybwikp1g78ljiynrkxmpggh-python3.13-plover-stitching-0.1.0-dist \
  /nix/store/q6ywhxj7lc934hsdl69hbqbf68gki7m7-python3.14-evdevremapkeys-1.0.3-dist \
  /nix/store/g9mmmxrc073j44fbyk6zgvhxx5shsbn7-bitwarden-menu-0.6.0 \
  /nix/store/h94x61v9b4hca5kz80h360mi0r0glmrm-keepmenu-1.5.1-dist \
  /nix/store/8jd6aynym321rlp4zy04r76xav4gwbgw-xkeysnail-0.4 \
  /nix/store/q9rgqzq8x4a54khw1x2xgcq83rbmzbmn-python3.14-plover-4.0.2 \
  /nix/store/dhkwld8391r4sgxsxg500bn8rl2m6qp4-python3.14-plover-python-dictionary-1.2.1 \
  /nix/store/hy6fa942gg8d08y083ngcxaq2g68w5vx-python3.13-plover-stitching-0.1.0 \
  /nix/store/6n7i6af1a7lzhivwfx05dgj9kf6klrad-python3.13-pynput-1.8.2 \
  /nix/store/x8s3mq4z4xn36zdx17j9w4khldbmq5fx-python3.13-pynputfix-1.8.2 \
  /nix/store/ydj8n29idmdyq0r4b7x3gjmpx973h4jb-joycond-cemuhook-0-unstable-2024-12-27 \
  /nix/store/0g62nq08lzvc5r5zlfi5z24yp1bdqrjq-handheld-daemon-4.1.12-dist \
  /nix/store/7g6gqjhmnlhkba2d0fm251im035n56qr-python3.14-plover-python-dictionary-1.2.1-dist \
  /nix/store/m5krrdfbi7dr2iql4fpg8bjbfqy6wk4r-piper-0.8 \
  /nix/store/dq49pg5rgkyvmcl5kprcvbnljs62zqym-handheld-daemon-4.1.12 \
  /nix/store/kn778xasyjkc1na6w3d6ccj5cas08jcy-python3.14-plover-last-translation-0.0.2 \
  /nix/store/v7wlw62l2f5pglsfqrq5igcscskxiyza-remarkable-mouse-unstable-2024-02-23 \
  /nix/store/xk8cn596m1rbrgknidvmaa49krr2b5di-python3.14-plover-dict-commands-0.2.5-dist \
  /nix/store/a8dkbh2m3fd7pp0b2h55syg9jamspy9s-openfreebuds-0.18.0-dist \
  /nix/store/v0fbqmnbpsz5grz7hi6zpbcasf5ir2ya-python3.13-plover-lapwing-aio-1.5.0-dist \
  /nix/store/wiqc5bpj8jzlr9wwi6nd7vadg90mk4di-python3.14-evdevremapkeys-1.0.3 \
  /nix/store/7psjb7b51hawnn4kba9aalqc5721vjlz-python3.13-plover-python-dictionary-1.2.1 \
  /nix/store/z543zwc487xrrjv2lkpfxds6m22vhfrh-python3.14-plover-stitching-0.1.0 \
  /nix/store/4xgw682mwmdw5plpyz39qb3103sd8r6w-python3.14-plover-5.4.0-dist \
  /nix/store/jifjy61ci662wsxdsaxc1z4g8xrabdgv-keepmenu-1.5.1 \
  /nix/store/103i76i87c23s5xwvpskdkxvc9cdi7x2-input-remapper-2.2.1-dist \
  /nix/store/sg9fxjq6lzfxc1fd56249gkgfrb9k9iy-python3.13-plover-5.4.0 \
  /nix/store/40ip4xjwy821bw5951118bxsyz53m479-streamcontroller-1.5.0-beta.14 \
  /nix/store/2ijphfwqp9qi5a2q282c7cx7hl2kpj62-python3.14-boxflat-1.35.5-dist \
  /nix/store/9brki5glrznhirwv7rj09xhckgk6br8w-python3.14-plover-lapwing-aio-1.5.0 \
  /nix/store/1ly8bxmd9avk2gpjd2a6c2agrc7nnf5p-python3.14-pynput-1.8.2 \
  /nix/store/bips2iqbx9in2igp4d5yk8igjn9i5crc-python3.14-plover-modal-dictionary-0.0.3-dist \
  /nix/store/7l3c48bmrpinp1g97hj8crl84fyi8imj-evemu-2.7.0 \
  /nix/store/wdslwplp4h68ar48xw019nar6ac62vsp-python3.13-plover-4.0.2 \
  /nix/store/fcr5crvpr64k5ipnm4mgsnv703pfvsky-python3.14-plover-last-translation-0.0.2-dist \
  /nix/store/pn4grcp23n1srqw7y2jinm2l79cqclwa-joycond-cemuhook-0-unstable-2024-12-27-dist \
  /nix/store/mv7hnabrnyx93cpngy4f0h5aaq1n49i0-sc-controller-0.7.2-dist \
  /nix/store/1c889vqnhgrd70f0hwcgla7s8kl9q4ps-python3.14-plover-dict-commands-0.2.5 \
  /nix/store/ssdxij78970509xny2v6h67savwff3aw-mouser-3.7.3 \
  /nix/store/zmamxjmm5a1symphdcc8x33659pnmlii-python3.14-boxflat-1.35.5 \
  /nix/store/nhfiwqnkxj8xnsycil164z99wgv82zhc-python3.14-plover-modal-dictionary-0.0.3 \
  /nix/store/9s9nljr7yjp3pfak40qv5s11qwb3xhbx-python3.13-plover-dict-commands-0.2.5 \
  /nix/store/pqxblgfk42f8y3p6xi36rxxwlnqpprkg-remarkable-mouse-unstable-2024-02-23-dist \
  /nix/store/gc8aca4xrqdswib9p6hn8sihnnda7zix-python3.13-evdev-2.0.0-dist \
  /nix/store/lai92v8g234421fk8vg0g70p2ai0xq4i-python3.14-pynputfix-1.8.2 \
  /nix/store/rf9kbz1lgkms5fy45l77j1kfm3mqfzsz-python3.14-plover-5.4.0-dist \
  /nix/store/hldjfj3fkfrljycbfvzxp6lnkj2axqhm-solaar-1.1.20-udev \
  /nix/store/hv681bakrhg0wrl1q2bv0lszl657v491-python3.13-evdev-2.0.0 \
  /nix/store/l0g7m20sbinlmpw03g3asaizbl78raw2-python3.14-pynput-1.8.2-dist \
  /nix/store/i0iqhvk3ib095sf0pmi1bai7w22bsllf-python3.14-evdev-2.0.0 \
  /nix/store/41whnd0nc5w3fawfk1fa79jxgwk9yfq2-solaar-1.1.20 \
  /nix/store/hyswnn3j36jpv21xsp187bcp2nslb68a-python3.14-pynputfix-1.8.2-dist \
  /nix/store/vln6k7w6c2g7z25ybca6xdl6xcwr8ycf-python3.13-ds4drv-0.5.1-dist \
  /nix/store/9p9pfxyng3kqixw9ngyfyll4kmmkx4sr-python3.14-plover-4.0.2-dist \
  /nix/store/ngszkqc2vbrdghjvc94m5ymz625ibpkh-python3.13-pynput-1.8.2-dist \
  /nix/store/lzy68f1blkfvp94kmf3ka3s31qs44mv8-python3.14-ds4drv-0.5.1-dist \
  /nix/store/gqpgrivh3wbyhwpv761nsxqg3m68pvz0-python3.14-plover-lapwing-aio-1.5.0-dist \
  /nix/store/v0fnb45bqw78cgvxfkikrz3yx738w5k3-python3.13-plover-python-dictionary-1.2.1-dist \
  /nix/store/z9hs3csz6ycf79gsr7ysssmr836rbk7x-openfreebuds-0.18.0 \
  /nix/store/mf1lfh5g37dbmw60hcfrh69mx7jwcf84-python3.13-plover-dict-commands-0.2.5-dist \
  /nix/store/fkc6rd8sw31qj7l0ww0vr2p2ri69rc1r-libratbag-0.18 \
  /nix/store/fh89k12siwv221vk8hg5i7qrq1jbfmc2-python3.13-plover-last-translation-0.0.2-dist \
  /nix/store/xprcz72a1rdbv7zvjz94iqhxsybrli06-bitwarden-menu-0.6.0-dist \
  /nix/store/s5294ysx4ba9993aqwgwnb42axjg1zpa-solaar-1.1.20-dist \
  /nix/store/3k8b7rrs7j17lnx8j6knlch9cc2b5pb7-python3.14-plover-4.0.2 \
  /nix/store/ciiz7w7frhqxfnn1j7jdjnzjn9pl52md-input-remapper-2.2.1 \
  /nix/store/bz75ld5dkx4y60qwqg2w1x0pld862dbl-python3.14-evdev-2.0.0-dist \
  /nix/store/13jqqakbq3kcbbp2mgm7wvy4vik9zax5-geis-2.2.17 \
  /nix/store/zdflmzmv2cwrg93qnk5ifj3nfh2g4445-python3.13-plover-last-translation-0.0.2 \
  /nix/store/avndi0ch1wy0zw2imf3ibl3m5a79x2mb-python3.14-plover-stitching-0.1.0-dist \
  /nix/store/3b6y8jh7sjxyvfxicqz38gbrgc6ig09p-tuxbox-3.6.0-dist \
  /nix/store/asad609nmivxwmny0zsg3yhrr4apj2im-python3.13-pynputfix-1.8.2-dist \
  /nix/store/pa8zv7jgyhfjj8mf8l50gmwwjilzs8dg-python3.13-plover-5.4.0-dist \
  /nix/store/ix1x4jd4c7y715l3yfjcg7d8m72mcka3-sc-controller-0.7.2 \
  /nix/store/cmpxsk251p9valc7cla99ymi6dgjbvg3-oversteer-0.8.3 \
  /nix/store/rkh2sl8qii3x2hzbjsyvs38h8b9p5kmi-python3.14-plover-5.4.0 \
  /nix/store/v9ljsj1y84fcf79k9jszjxq19fbapksr-python3.13-plover-modal-dictionary-0.0.3-dist \
  /nix/store/abgm88ygk060imfmhgsda82fbmsg6zhw-python3.14-plover-5.4.0 \
  /nix/store/ya7b6gw3x5kybappcppf9zaw9g8jf2f7-xkeysnail-0.4-dist \
  /nix/store/d03q8nwpw5imv9cskxmkznjmw90yja3g-python3.14-persistent-evdev-unstable-2022-05-07 \
  /nix/store/g78skkylj44d0i6iil90psp3sq1d3y88-python3.14-ds4drv-0.5.1 \
  /nix/store/1bkcaar0xrfn3gb65l3ylj4170d9cjml-tuxbox-3.6.0 \
  /nix/store/y2snf4p5xlhfs77v0q6diyjz10vldz1y-python3.13-ds4drv-0.5.1
```
---
### `x86_64-linux`

  :x: 7 packages failed to build:

- aw-watcher-afk
- activitywatch
- python313Packages.dragonfly
- python314Packages.dragonfly
- python314Packages.plover-combo
- python313Packages.plover-combo
- streamdeck-ui

  :white_check_mark: 52 packages built:

- bitwarden-menu
- evdevremapkeys
- evemu
- geis
- handheld-daemon
- input-remapper
- joycond-cemuhook
- keepmenu
- libratbag
- solaar (logitech-udev-rules)
- boxflat
- lutris-unwrapped
- mouser
- openfreebuds
- oversteer
- lutris
- persistent-evdev
- piper
- owocr
- lutris-free
- plover_4
- pokete
- plover (plover_5)
- python313Packages.evdev
- python313Packages.ds4drv
- python313Packages.plover (python313Packages.plover_5)
- python313Packages.plover-dict-commands
- python313Packages.plover-last-translation
- python313Packages.plover-modal-dictionary
- python313Packages.plover-python-dictionary
- python313Packages.plover-stitching
- python313Packages.plover-lapwing-aio
- python313Packages.pynput
- python313Packages.pynputfix
- python314Packages.ds4drv
- python314Packages.evdev
- python314Packages.plover (python314Packages.plover_5)
- python314Packages.plover-dict-commands
- python314Packages.plover-lapwing-aio
- python314Packages.plover-last-translation
- python314Packages.plover-modal-dictionary
- python314Packages.plover-python-dictionary
- python314Packages.plover-stitching
- python314Packages.plover_4
- python314Packages.pynput
- python314Packages.pynputfix
- sc-controller
- remarkable-mouse
- tuxbox
- xkeysnail
- streamcontroller
- python313Packages.plover_4

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- aw-watcher-afk
- activitywatch
- python313Packages.dragonfly
- python313Packages.plover-combo
- python314Packages.dragonfly
- python314Packages.plover-combo
- streamdeck-ui
- owocr

  :white_check_mark: 48 packages built:

- bitwarden-menu
- evdevremapkeys
- evemu
- geis
- handheld-daemon
- input-remapper
- joycond-cemuhook
- keepmenu
- libratbag
- boxflat
- solaar (logitech-udev-rules)
- mouser
- oversteer
- persistent-evdev
- piper
- plover (plover_5)
- plover_4
- pokete
- openfreebuds
- python313Packages.ds4drv
- python313Packages.evdev
- python313Packages.plover (python313Packages.plover_5)
- python313Packages.plover-dict-commands
- python313Packages.plover-lapwing-aio
- python313Packages.plover-last-translation
- python313Packages.plover-modal-dictionary
- python313Packages.plover-python-dictionary
- python313Packages.plover-stitching
- python313Packages.pynput
- python313Packages.pynputfix
- python314Packages.ds4drv
- python314Packages.evdev
- python314Packages.plover (python314Packages.plover_5)
- python314Packages.plover-dict-commands
- python314Packages.plover-lapwing-aio
- python314Packages.plover-last-translation
- python314Packages.plover-modal-dictionary
- python314Packages.plover-python-dictionary
- python314Packages.plover-stitching
- python314Packages.plover_4
- python314Packages.pynput
- python314Packages.pynputfix
- remarkable-mouse
- sc-controller
- python313Packages.plover_4
- tuxbox
- xkeysnail
- streamcontroller

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
