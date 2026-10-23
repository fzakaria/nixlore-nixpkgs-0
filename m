From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.handy-archives: 0.2.0 -> 0.3.0
Date: Fri, 23 Oct 2026 03:27:31 +0000
Message-ID: <558740.c6356660276@nixpkgs.nixlore.dev>
In-Reply-To: <558740@nixpkgs.nixlore.dev>
References: <558740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558740#issuecomment-6356660276
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 558740`
Commit: [`90fd7d8ed705787646514b1f13e04bdfff0c8f71`](https://github.com/NixOS/nixpkgs/commit/90fd7d8ed705787646514b1f13e04bdfff0c8f71) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/90fd7d8ed705787646514b1f13e04bdfff0c8f71..pull/558740/head))
Merge: [`c5c71744b51908d23b0c1d43b213199d3bc5488a`](https://github.com/NixOS/nixpkgs/commit/c5c71744b51908d23b0c1d43b213199d3bc5488a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39894563790/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bdag2dv7fx37980xm75bqbzg70y6p01h-python3.14-whey-pth-0.0.6-dist \
  /nix/store/5k1hy3ywilyi0f0882ikgbxafdphl554-python3.13-sphinx-jinja2-compat-0.4.1 \
  /nix/store/dw1a7515l9w0mlhd0if23rvasq8gdz2x-python3.13-coincidence-0.6.6 \
  /nix/store/nsw8bq96i7znw3d8n3f0ni74xl35srvi-python3.14-shippinglabel-2.3.0 \
  /nix/store/p1r719fs4qfsjvhnwxwdpbqp8ar2shlw-python3.14-sphinx-jinja2-compat-0.4.1-dist \
  /nix/store/hgz99symqz9x213qqcgjcbi1m69svvmd-python3.14-sphinx-toolbox-4.3.1 \
  /nix/store/534wvmpiqmcbz9p5k5xn5wx3j206sn59-python3.13-whey-0.1.1 \
  /nix/store/m1742cl5lglafspdnvfqxlzm7wzmijg5-python3.14-whey-pth-0.0.6 \
  /nix/store/i97hkfgiw7mddqw961asm5b8adgvqnhd-python3.14-sdjson-0.5.0 \
  /nix/store/rmm9nb4wp7f0ykmpl3ryxk43f29w7lah-python3.13-pyproject-parser-0.14.0 \
  /nix/store/cgw13zr8cqfa19dgqrv2r2k05rfb0n9v-python3.14-handy-archives-0.3.0 \
  /nix/store/d9qxlid1xddcfyx196yz5x35icr18smh-python3.14-sphinx-toolbox-4.3.1-dist \
  /nix/store/9knc5vymli6jw2nn0wicgr6fyyrz3js0-python3.13-pyproject-parser-0.14.0-dist \
  /nix/store/xxhsxnyn8vzg25ckh73wpjzcx2d48sqd-python3.13-sdjson-0.5.0 \
  /nix/store/f81kmyhbfmaab3bmf5b59ih4jx229b3w-python3.13-shippinglabel-2.3.0 \
  /nix/store/vwfvc3rw7g9ifxjidmxvzl3629550rag-python3.14-sphinx-jinja2-compat-0.4.1 \
  /nix/store/9djvmwf79pss4hqn2bwrpm6akfad6cqc-python3.14-whey-0.1.1 \
  /nix/store/x5ac16cl48szw70azh9qnbiiclh5cqkp-python3.14-enum-tools-0.13.0-dist \
  /nix/store/nj8iwi29fss8r18hfplww2sxlgwp6i7j-python3.14-enum-tools-0.13.0 \
  /nix/store/fd3a8asw2y1fl63l5qm3920mgwprkg28-python3.13-whey-0.1.1-dist \
  /nix/store/w993rxf53iv2qd7qlbvgj4ls152wv5gz-python3.14-pyproject-parser-0.14.0-dist \
  /nix/store/6h8lhk721f42mwdyjnzm7yv6c5yyvw9a-python3.14-whey-0.1.1-dist \
  /nix/store/91wcnf2k97319j51y3acwjrqa9li3g3a-python3.13-whey-pth-0.0.6-dist \
  /nix/store/617b2nf9xif2w82af39mwc3a6677wd2v-python3.14-handy-archives-0.3.0-dist \
  /nix/store/vybqwnjlbg63g60s0fqi29wd2dj55nl6-python3.13-enum-tools-0.13.0 \
  /nix/store/c2axcw7c1k4h3173wq4yxicilr90526s-python3.13-coincidence-0.6.6-dist \
  /nix/store/bly2p347mzbnqb83ybifw1ybcdin4k07-python3.13-sdjson-0.5.0-dist \
  /nix/store/532y8qh36jp1xhpz1faf8bpr1gqhydzb-python3.14-pyproject-parser-0.14.0 \
  /nix/store/cqw9mr48q338605xvhfyp86xaihwpjnx-python3.14-shippinglabel-2.3.0-dist \
  /nix/store/pf15pfzdcgy83m1bwx3452ydmwh31mx9-python3.13-sphinx-jinja2-compat-0.4.1-dist \
  /nix/store/6b7n8n0yjsj483i4l7scrscpswk4ll0r-python3.13-dist-meta-0.9.0-dist \
  /nix/store/z8mwpsrljfna14055p387ffvpmzp0b10-python3.14-sdjson-0.5.0-dist \
  /nix/store/8kcajhz909f4h9r6n25vd8jxzpy4b6bx-python3.13-sphinx-toolbox-4.3.1 \
  /nix/store/gyxlgnz40jfy4hh1ipmk8n29gf60wa86-python3.14-dist-meta-0.9.0-dist \
  /nix/store/ynxr56njnvgn3sm8n5jnm88qz5600r5v-python3.13-dict2css-0.6.0-dist \
  /nix/store/f0la7kqzigb5byxhmfbhw08sxr776z2b-python3.13-handy-archives-0.3.0-dist \
  /nix/store/1lxyyp1azp45h4a3yb8vpf952hmv42d8-python3.13-dist-meta-0.9.0 \
  /nix/store/ymmb98iwvhkas33k3lzicx56jfdh5ka8-python3.14-dict2css-0.6.0-dist \
  /nix/store/6020wd3civxihjiwl2vm38iv7m98y7rz-python3.13-handy-archives-0.3.0 \
  /nix/store/4x5lzkz6k7j3pg9kx5yvaad3f0wd3k23-python3.14-dist-meta-0.9.0 \
  /nix/store/w8bl4fiaklxp512qvq2w99j931daga6k-python3.13-shippinglabel-2.3.0-dist \
  /nix/store/bvcjw8j4zi6n7d72jqyi355xi1qcscw6-python3.14-coincidence-0.6.6-dist \
  /nix/store/g96d9m9y3ipy5p6jk3hbazsm5bnwgzpw-python3.13-sphinx-toolbox-4.3.1-dist \
  /nix/store/g9ax2rb4lplzfqdk0hydhy47607avh69-python3.13-whey-pth-0.0.6 \
  /nix/store/gkr1lyjggf6ml3n9f8hm0r95wl7fawf3-python3.14-coincidence-0.6.6 \
  /nix/store/a6cyppgjy1l2lkmaybj61w0c6vgzlq52-python3.13-enum-tools-0.13.0-dist \
  /nix/store/iic0zy6f3cjsry0yb1dfl8ilvlgm0j6z-python3.13-dict2css-0.6.0 \
  /nix/store/gl85allhnwl0fr9184nrsaj1w6ag6xbm-python3.14-dict2css-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sicwk1nq6v392nbgfw972i85m1bv596h-python3.14-handy-archives-0.3.0 \
  /nix/store/lw4wa873mh4lkx60aj7i61gw5ifv79d2-python3.13-coincidence-0.6.6 \
  /nix/store/ga2z4369zla1003bp2hljrnd5k0pi6mp-python3.13-sdjson-0.5.0 \
  /nix/store/2x9a1xd3hqw9gi1inan5d7v1mfiw1dmk-python3.13-pyproject-parser-0.14.0-dist \
  /nix/store/h3b0slbyjj1i306c04sdkwkrzfx8rs65-python3.14-whey-pth-0.0.6-dist \
  /nix/store/5x47p3fii7iy7lrl6lblviqvgfrbmk7m-python3.14-sphinx-jinja2-compat-0.4.1-dist \
  /nix/store/bs83fmm32g2vdr7jvayirli79yvrvnqw-python3.14-sphinx-toolbox-4.3.1 \
  /nix/store/05xn238nw9ydqxarwq73iabm7c9gn5cy-python3.14-coincidence-0.6.6-dist \
  /nix/store/aqyr1b11p07l6y3c1l2m3b3qqd0n50nx-python3.14-pyproject-parser-0.14.0 \
  /nix/store/9ipd7kpmgkk9x9k4363w1v64lg04cjvd-python3.14-shippinglabel-2.3.0-dist \
  /nix/store/q5424sbnqf1fvixwb6q5wr9cklja4psn-python3.13-whey-pth-0.0.6 \
  /nix/store/sbga3s5zngakmjl8646kwb0cr2ksp2ip-python3.14-dist-meta-0.9.0-dist \
  /nix/store/w433269050k5ds55ghnngr6i5l6fvcmx-python3.13-coincidence-0.6.6-dist \
  /nix/store/2p3g3im2vi60rkrmhhayyddr7bifk7y1-python3.13-sphinx-toolbox-4.3.1-dist \
  /nix/store/phqsch0dll7k07c9hfx0y6kc0cs3bkbw-python3.14-sphinx-toolbox-4.3.1-dist \
  /nix/store/61hr5gnsnxynyz9q1ynncwrpbv6yl95l-python3.13-dist-meta-0.9.0 \
  /nix/store/n13jb7pxs8n1b1s5gk557n7w43266izg-python3.14-whey-0.1.1 \
  /nix/store/p53i5qk4vq8p47faygz4bssqw6zjybc3-python3.14-sphinx-jinja2-compat-0.4.1 \
  /nix/store/la1crhdvffwvmdsqa8954kcg381qffg1-python3.13-whey-0.1.1-dist \
  /nix/store/6h9wh68p1wzhgc1hrdsg6z48b72bmqkm-python3.13-sphinx-toolbox-4.3.1 \
  /nix/store/x9pshlwdabc3z7fbbmvc1za34l69clrz-python3.13-shippinglabel-2.3.0 \
  /nix/store/5lp3bb9489vc3n87c5v5a3v3ra1h0d8p-python3.14-whey-0.1.1-dist \
  /nix/store/591wrysia2ajn5zvvqpz8y63609ib4b8-python3.14-enum-tools-0.13.0-dist \
  /nix/store/4bfyk6f2bnycnjsgn1pm28bplky7zq90-python3.13-whey-pth-0.0.6-dist \
  /nix/store/kf6kycfj89vwdqsi7dwvja7bbvc5qaac-python3.13-enum-tools-0.13.0 \
  /nix/store/11wfwcv3mi07vs3khyss7a602gcbkxsj-python3.14-dict2css-0.6.0-dist \
  /nix/store/f52xmrl8sfrb2w9rp239s4dxmd8kfxrg-python3.13-pyproject-parser-0.14.0 \
  /nix/store/srh7pkb3nkx0nryij24ajznpgyy5q6z1-python3.13-sdjson-0.5.0-dist \
  /nix/store/p79wixprbsnc68yylzbijq8cc354vdg4-python3.13-dist-meta-0.9.0-dist \
  /nix/store/6chbd1qbpy0ga211vwy2pdlajci977r6-python3.13-whey-0.1.1 \
  /nix/store/bh9qfhcmpcz3dlv7i6yd69hn957zrjyx-python3.14-dist-meta-0.9.0 \
  /nix/store/lcbg3fy1jg1crljqxf5cs6sjg5337x1z-python3.14-handy-archives-0.3.0-dist \
  /nix/store/s2pc24g5i4id5ljyqyrdngiq1g29b5xk-python3.14-sdjson-0.5.0-dist \
  /nix/store/0nn43mzpgmc76sr0ilcfkxzvzr46n341-python3.13-enum-tools-0.13.0-dist \
  /nix/store/axxxbgc6h68arib39jrwd23jlylyi4dp-python3.13-dict2css-0.6.0-dist \
  /nix/store/26knwlwpx348y7g4iqjwxma13mrgl70d-python3.13-sphinx-jinja2-compat-0.4.1 \
  /nix/store/x084cy94mg0rqz7gd6ws9mc33rygqsic-python3.14-dict2css-0.6.0 \
  /nix/store/zhnnrjyjnzh338jydqsyniaic3rqnf7v-python3.13-handy-archives-0.3.0 \
  /nix/store/0j9kkf26r5shhi2hvpd0p77dj8criaip-python3.13-shippinglabel-2.3.0-dist \
  /nix/store/jamalgp1f29rgvrvlmmmkvb29n7iw2np-python3.14-whey-pth-0.0.6 \
  /nix/store/b82lqbqybz4h5cii0a4dsjbxyxx2iaip-python3.13-sphinx-jinja2-compat-0.4.1-dist \
  /nix/store/js3bhwvkwl23wankabj1mwazf7vvxlvi-python3.13-handy-archives-0.3.0-dist \
  /nix/store/xbxdxnfwbm0ja9ia3la25nrk3ifvjc0w-python3.14-pyproject-parser-0.14.0-dist \
  /nix/store/fnjd1y2dkzmj1zzs473y3i5wvx23g1f6-python3.13-dict2css-0.6.0 \
  /nix/store/m3r4cqmyfrs34qh0fwakf2apq5alpinn-python3.14-sdjson-0.5.0 \
  /nix/store/k66bj2im51g2j9fss8ds7hwr63vb6rx1-python3.14-coincidence-0.6.6 \
  /nix/store/k2hm9431a0j1mrdj64xzcd3rqxpvr40k-python3.14-shippinglabel-2.3.0 \
  /nix/store/56fqqqks0lf70r5py4kxzrjkg4vvr5ld-python3.14-enum-tools-0.13.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5lvx01lias92h0vkd8pjsgzsmqvzk3zk-python3.13-enum-tools-0.13.0 \
  /nix/store/lxsrijzr6pjmfb9dc7v9pfkwvskh3r4s-python3.14-sphinx-jinja2-compat-0.4.1 \
  /nix/store/zl1dnpnhfz0ib89ff4m5a1gnja47qgjb-python3.14-sdjson-0.5.0 \
  /nix/store/gngz8ppip4mq2x769rcm0py8cirbrvwl-python3.14-sphinx-jinja2-compat-0.4.1-dist \
  /nix/store/akwbzsqa91panb08s6b6sj3l043l43pg-python3.13-enum-tools-0.13.0-dist \
  /nix/store/jc5ai07vmnxi24hzhrnwdyly0mfk2pmb-python3.13-sdjson-0.5.0 \
  /nix/store/qnqhzsk22h83jffywmpblhvy3s380rab-python3.14-sphinx-toolbox-4.3.1-dist \
  /nix/store/5yqwmvxsl19paalg1x2xbh07ivi2bljk-python3.14-coincidence-0.6.6 \
  /nix/store/6dj8w03851qcp5law0fcp1myg631jgzi-python3.13-whey-pth-0.0.6-dist \
  /nix/store/hfdwkxhly2g0zgacgy7hfnlhzd5mk0j4-python3.14-whey-pth-0.0.6 \
  /nix/store/3w8gjph60yxf6xzarlvnrdzvi62y0hbf-python3.14-whey-pth-0.0.6-dist \
  /nix/store/mgb276xdv9h4yx9xrrj9sqaqrkggvm1h-python3.13-shippinglabel-2.3.0-dist \
  /nix/store/86dy4b392g12x9dr4fh4b3rzidnq7as3-python3.13-coincidence-0.6.6 \
  /nix/store/i76zzmsd76kb395z4ph7w04b69vg6i5r-python3.13-whey-0.1.1 \
  /nix/store/b7vsgjk2fmhi63gpxfih4ghhbkx74rad-python3.14-dict2css-0.6.0-dist \
  /nix/store/ncqrqsb3py83r4dj0dpkqv7gm940gi7l-python3.13-dict2css-0.6.0-dist \
  /nix/store/n6v3vp9qgsq7rlamrflsrsx13dfbn2zm-python3.14-handy-archives-0.3.0-dist \
  /nix/store/cl2pqfi474rsa2k1pljk3l1zkqz3mpkr-python3.14-dict2css-0.6.0 \
  /nix/store/75xzd5fs174k5y3cdlgnknm23p4c6v88-python3.14-shippinglabel-2.3.0-dist \
  /nix/store/gv9wprhf0f9fgl2jzfznilqi4qpaz4x3-python3.14-dist-meta-0.9.0-dist \
  /nix/store/i0m6w09v1zp29w5yag04qlwj8dbljrfz-python3.13-dist-meta-0.9.0-dist \
  /nix/store/fka2wdz0b8kjdxzl2ylw8x1ih99b70qv-python3.13-sphinx-toolbox-4.3.1-dist \
  /nix/store/7h11rwm9x3lmck0x2r276gy916dwzl5j-python3.13-whey-pth-0.0.6 \
  /nix/store/7j4id7sd3lwp30415la76ln320vcivfv-python3.14-pyproject-parser-0.14.0 \
  /nix/store/iq9l34czkx869k9x38li3axny9b2qmx4-python3.13-coincidence-0.6.6-dist \
  /nix/store/5g5fqknkbwlbi0sfc2g8s2zj62dzhvc3-python3.13-sphinx-toolbox-4.3.1 \
  /nix/store/ia9ypvplnrmnr4yc01riwmhwvhx761hb-python3.14-whey-0.1.1-dist \
  /nix/store/5wvps6vn26rglcv75whr7kghb7f5pvvm-python3.14-dist-meta-0.9.0 \
  /nix/store/r83k5s7bqfx9k7lk2rxd5ykn70m8qzz7-python3.14-sdjson-0.5.0-dist \
  /nix/store/5dxwzdll84l2vfp5mfg2187694cgs3hq-python3.13-pyproject-parser-0.14.0-dist \
  /nix/store/20pvf9y91525f3y1lia54xj408kqrjb9-python3.14-enum-tools-0.13.0 \
  /nix/store/d52irhp2kbkcdc4d9799avg1frg5gxbh-python3.14-sphinx-toolbox-4.3.1 \
  /nix/store/3jyjh5w8jl6kihd1anvaw1lr6fwx3rpj-python3.13-sphinx-jinja2-compat-0.4.1-dist \
  /nix/store/ilkizidf088pi0xqqyzn5qlsn9n1nk6h-python3.14-shippinglabel-2.3.0 \
  /nix/store/k7vys3135777bdhy5w5jv119ikibhw57-python3.13-pyproject-parser-0.14.0 \
  /nix/store/gir32sasha52mn92q5pwi7864k3sv9bm-python3.13-shippinglabel-2.3.0 \
  /nix/store/fgp5zdcf0qx4w6q04nla11zkbxzn0kd0-python3.13-handy-archives-0.3.0-dist \
  /nix/store/nm8y10vzp05pixxx28vl2ac1c9cb805w-python3.13-dict2css-0.6.0 \
  /nix/store/4190kcgm5amkm22nqxl43aplxg4vwqq3-python3.14-enum-tools-0.13.0-dist \
  /nix/store/4hmxrh001bjc97w1xrnbs00bsrqa9kd5-python3.13-sphinx-jinja2-compat-0.4.1 \
  /nix/store/y489wwwdg5pr6ad2a1r2wkyn7c0vjdn4-python3.13-whey-0.1.1-dist \
  /nix/store/73j8brdikijp5f0q7p5gj6g8h2p9ci5j-python3.13-dist-meta-0.9.0 \
  /nix/store/vg4mipkv4d0dx1m2n189iai0j3vcnzz4-python3.13-sdjson-0.5.0-dist \
  /nix/store/87nmcjvhxl41gngpr905jzfv29kbjnia-python3.14-whey-0.1.1 \
  /nix/store/wd3av013vq6flcsqrhhm8akkx3vyqhmp-python3.14-handy-archives-0.3.0 \
  /nix/store/fvarv39r8i9klamhsxp14rb1byw4lfyr-python3.14-pyproject-parser-0.14.0-dist \
  /nix/store/a4gk49biqkjk29w64xixkddbr55v96qs-python3.13-handy-archives-0.3.0 \
  /nix/store/p7y5gwdz583x9h97rd6nr88r7s2vkd1i-python3.14-coincidence-0.6.6-dist
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- glasgow

  :white_check_mark: 24 packages built:

- python313Packages.coincidence
- python313Packages.dist-meta
- python313Packages.enum-tools
- python313Packages.handy-archives
- python313Packages.pyproject-parser
- python313Packages.sdjson
- python313Packages.shippinglabel
- python313Packages.sphinx-jinja2-compat
- python313Packages.dict2css
- python313Packages.whey
- python313Packages.whey-pth
- python314Packages.coincidence
- python314Packages.dict2css
- python314Packages.dist-meta
- python314Packages.enum-tools
- python314Packages.handy-archives
- python314Packages.pyproject-parser
- python314Packages.sdjson
- python314Packages.shippinglabel
- python314Packages.sphinx-jinja2-compat
- python314Packages.sphinx-toolbox
- python314Packages.whey
- python314Packages.whey-pth
- python313Packages.sphinx-toolbox

---
### `aarch64-linux`

  :x: 1 package failed to build:

- glasgow

  :white_check_mark: 24 packages built:

- python313Packages.coincidence
- python313Packages.dist-meta
- python313Packages.enum-tools
- python313Packages.handy-archives
- python313Packages.pyproject-parser
- python313Packages.sdjson
- python313Packages.shippinglabel
- python313Packages.sphinx-jinja2-compat
- python313Packages.dict2css
- python313Packages.whey
- python313Packages.whey-pth
- python314Packages.coincidence
- python314Packages.dict2css
- python314Packages.dist-meta
- python314Packages.enum-tools
- python314Packages.handy-archives
- python314Packages.pyproject-parser
- python314Packages.sdjson
- python314Packages.shippinglabel
- python314Packages.sphinx-jinja2-compat
- python313Packages.sphinx-toolbox
- python314Packages.sphinx-toolbox
- python314Packages.whey-pth
- python314Packages.whey

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- glasgow

  :white_check_mark: 24 packages built:

- python313Packages.coincidence
- python313Packages.dict2css
- python313Packages.dist-meta
- python313Packages.enum-tools
- python313Packages.handy-archives
- python313Packages.pyproject-parser
- python313Packages.sdjson
- python313Packages.shippinglabel
- python313Packages.sphinx-jinja2-compat
- python313Packages.sphinx-toolbox
- python313Packages.whey
- python313Packages.whey-pth
- python314Packages.coincidence
- python314Packages.dict2css
- python314Packages.dist-meta
- python314Packages.enum-tools
- python314Packages.handy-archives
- python314Packages.pyproject-parser
- python314Packages.sdjson
- python314Packages.shippinglabel
- python314Packages.sphinx-jinja2-compat
- python314Packages.sphinx-toolbox
- python314Packages.whey
- python314Packages.whey-pth
