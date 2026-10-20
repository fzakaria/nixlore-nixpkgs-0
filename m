From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ttp-templates: 0.6.18 -> 0.6.20
Date: Tue, 20 Oct 2026 02:01:47 +0000
Message-ID: <575201.c6281592687@nixpkgs.nixlore.dev>
In-Reply-To: <575201@nixpkgs.nixlore.dev>
References: <575201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575201#issuecomment-6281592687
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575201`
Commit: [`d82090b812d9ad3290fc0d0ade9f95cbb2494234`](https://github.com/NixOS/nixpkgs/commit/d82090b812d9ad3290fc0d0ade9f95cbb2494234) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d82090b812d9ad3290fc0d0ade9f95cbb2494234..pull/575201/head))
Merge: [`5e4ea843c6f319d61642e8123fe0a642d4d98af4`](https://github.com/NixOS/nixpkgs/commit/5e4ea843c6f319d61642e8123fe0a642d4d98af4)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39354831677/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bhhv12jm3j8q3byrc4y88v6zqsm9hi2a-python3.14-ansible-runner-2.4.3-dist \
  /nix/store/4sk8mbsxzj7mfgy5cbi4b57af4il4xch-peering-manager-1.10.4 \
  /nix/store/4r95dpsxkw1nfya7yyyzz65vp9nmr5nf-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/ybrkkgdhdqgf9aif5iw4afccjfgjf6xf-python3.13-napalm-ros-1.2.6 \
  /nix/store/kb2ic8pkl2y5bc1xfhgx61hra8xafam1-python3.13-ansible-kernel-1.0.0-dist \
  /nix/store/2rqs1sab9cxqw6gnc57w0amkjvsd9p2i-python3.13-ansible-compat-26.9.0 \
  /nix/store/q3ccq0lxv8cj2gr9ri1w13zjw8x7dcmf-python3.14-ansible-vault-4.1.0-dist \
  /nix/store/78ych3nn84dbqy8h6rk4r40srk607dy9-python3.14-dynaconf-3.2.13 \
  /nix/store/38yx6spwjihmra5f47w5vcxh92x15j8i-python3.13-ansible-14.4.0-dist \
  /nix/store/hgr1sbsv2df1929wd4gf8530885hl4jw-python3.14-napalm-ros-1.2.6-dist \
  /nix/store/p29114vsfrgw6gqywzsi9ksh5a56hg0x-python3.13-pyinfra-3.9.2 \
  /nix/store/q9wcd6xcsirxbrg8nmmnmfnkzp0j790q-python3.14-molecule-26.8.0-dist \
  /nix/store/08s1ck2p3pkdkyr3g6kqcgagcrxjs9gh-python3.14-ttp-0.10.1 \
  /nix/store/xa0fmm74j621n96157ns5v39q23n517l-python3.14-napalm-5.1.0-dist \
  /nix/store/wikfzzw8g48nrwry25jvhglhrlhyw5dq-python3.14-pyinfra-3.9.2-dist \
  /nix/store/lnpjj0rnr2vj5nq0nccmi6frb902ibsz-tft-cli-0.0.38 \
  /nix/store/s69ivjig4q0dhcfsa30fy37vvdzg2mwh-python3.14-ansible-core-2.21.4-dist \
  /nix/store/8wyv5b1v7dmzp85kdxg8rizrzx2h0y6l-python3.14-ansible-core-2.21.4-dist \
  /nix/store/7s5m06dk2yzqfkii1yz3lfjv68zydfw7-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/cg5w8g6axmyz1k37fc749bii5rnks73w-python3.13-netutils-1.19.2-dist \
  /nix/store/h9xkbgiq84qjgvmbnqkvdgazzyaw3dw6-python3.13-napalm-procurve-0.7.0-dist \
  /nix/store/6lnhcnv0p6pjxf41vpq12rpdgnlkm6gn-python3.13-pytest-ansible-26.6.0 \
  /nix/store/dzjqh22f5y8lnanzhsy8sr897f515x9f-python3.14-pyinfra-3.9.2-dist \
  /nix/store/rni963c3frav0kv17xj5jpmq9pi271cv-python3.13-ansible-vault-4.1.0-dist \
  /nix/store/vrf8cnxadk3520g369jya0vqc05yr9sj-python3.13-molecule-26.8.0-dist \
  /nix/store/fnmxak2xr2wfg85fdlx481kfxq59j03m-python3.14-ansible-runner-2.4.3 \
  /nix/store/8mcpyj75rr5w4l8sfil7p1spxkswn2ng-scap-security-guide-0.1.82 \
  /nix/store/axf01vj7i54250iqxrdzwpmiy7hs9vbl-python3.14-pyinfra-3.9.2 \
  /nix/store/whhmsg33vm9nwgx2icasc8ihq27fmg75-python3.13-ansible-vault-4.1.0 \
  /nix/store/d6bldvky9b31p196ivj2rjlvp9m12137-python3.14-napalm-procurve-0.7.0-dist \
  /nix/store/qpv14q7hls30xj75aq38hxdarvjyfjky-python3.14-napalm-5.1.0 \
  /nix/store/4y661i7w85zfawa9jg6nqmz0gidfh583-python3.14-ttp-0.10.1-dist \
  /nix/store/vhn6vbzzn5mkyzzz3h3c6gr14hxiyjhf-python3.13-dynaconf-3.2.13-dist \
  /nix/store/w7z6m6gyhrdaxq9nfzfiqwmnx7a7ra7b-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/nd2q5mbrgqhjhsqc51n4q6720hsdk2qd-python3.14-ttp-0.10.1-dist \
  /nix/store/fpblx3fj6l9vnabf2z3c951kxwfjrsy0-ansible-navigator-26.9.0-dist \
  /nix/store/4078dwy51c27rqswdflpwg4sl9w8j8xi-python3.14-ansible-kernel-1.0.0-dist \
  /nix/store/2fvx6i3d1mib6lz6k7kfx35bs4rx6mfy-python3.13-pyinfra-3.9.2-dist \
  /nix/store/xmphpxhaqv4vb4aib5ba72vfnnfpxsq7-python3.14-ansible-14.4.0 \
  /nix/store/gcncvgdfdsx6ykprsa95w0a4i3p59fd6-python3.13-ansible-runner-2.4.3 \
  /nix/store/vp0mxv5lp5rqhw42jxs8zzl749yxrzi8-python3.14-napalm-5.1.0-dist \
  /nix/store/a1xjzvzjbzj3h5mlv4r8q5c5kqnm3shw-ansible-doctor-8.4.3 \
  /nix/store/bkyfsg5n60lv0l71cfda748xmhi0xwf5-tft-cli-0.0.38-dist \
  /nix/store/dbhx6ykfcnai48bms8kmglpz3zmiahh3-python3.14-netbox-config-backup-2.2.2 \
  /nix/store/68maxh2fx2dmd1p75ynbn0q6w12bh1dp-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/2xdalgxy6d3n1q74w9qb3a1xw7mpcl07-python3.14-ansible-vault-4.1.0 \
  /nix/store/rhzfb9zxm0haakh7wlhxb1mgkaqhlbvz-python3.14-napalm-5.1.0 \
  /nix/store/1ysyh2gy0qbkzr7ac2zz05mfh3a7135n-python3.14-ansible-core-2.21.4 \
  /nix/store/mcfcmx0bnb57hrz1rrf4k5yh2hwfq4bm-python3.14-molecule-26.8.0 \
  /nix/store/gxsrmrpz8dc634qj152yvcb4d9ip7kb1-python3.14-ttp-0.10.1 \
  /nix/store/lnychz2hsq2qyyj9jjjxrl29m3gqndhx-python3.14-ansible-kernel-1.0.0 \
  /nix/store/p16lmqliqqjlvjia5v1c8wky459qblvx-python3.14-pyinfra-3.9.2 \
  /nix/store/jlddrwqh2fhnzsq0wyhfxq006njl6hch-python3.13-ttp-templates-0.6.18-dist \
  /nix/store/2j7c1kv3jmrwnpn7lyzg4fn2gydgyh7g-python3.13-napalm-5.1.0-dist \
  /nix/store/0bpdpv8166ll1f84ng6drblg8rpw51kb-ansible-lint-25.8.2 \
  /nix/store/z72x04pp1p02qhksabdqnnf8aqpl2vmn-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/9dr4psbq1zpjx3xx5ln5y59q0rzkf3c7-python3.14-ttp-templates-0.6.18-dist \
  /nix/store/wh5frjb9ybrwiqbdcrldcmss0gs299s3-python3.13-netutils-1.19.2 \
  /nix/store/39jbnq6ys3nfi642fcc6l2byh6dflq6s-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/760m62llx88016qqakn88flhybgfc6bs-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/s4iaxg3frf2p9zanjyb4z56l71p39gvb-python3.13-ttp-templates-0.6.18 \
  /nix/store/hvyyayppx86vlzardz7ln3jmjih4r9qc-python3.14-molecule-26.8.0 \
  /nix/store/k23hh8hbmygy97scmm155ycs68nbyjnc-python3.13-napalm-5.1.0 \
  /nix/store/hl7zp5chzlcx7a6m4v5j8jhvwhnmh886-python3.13-ansible-core-2.21.4-dist \
  /nix/store/mblailpg12xwfzmvyzcpfpwnfgqrmhsl-python3.13-napalm-procurve-0.7.0 \
  /nix/store/cg3q49z7zkjnldfg4zma80bzw0zcbadx-python3.14-netbox-config-backup-2.2.2-dist \
  /nix/store/9qnaxz21j0hp7myrifp5fda0mrbb8fh5-python3.14-pytest-ansible-26.6.0 \
  /nix/store/h2ha6p11vd0j1bb3y82dnwpaay1yk50i-python3.13-ansible-runner-2.4.3-dist \
  /nix/store/ryqa4k9gqgsmd4x1kf612f84qg7ba474-python3.14-ansible-14.4.0-dist \
  /nix/store/hzn5z3fr2wi8p52msczi6b64jswrdr6k-python3.14-ansible-core-2.21.4 \
  /nix/store/sba5bylkgnpjxxlw4846fhlxrkkv0f5y-python3.14-napalm-procurve-0.7.0 \
  /nix/store/hjhbdddrqzkpz027d1a6njw2n5s41ahf-python3.14-ttp-templates-0.6.18 \
  /nix/store/xjbywhmv28j511skzs75zncxf4mhv55k-python3.14-netutils-1.19.2 \
  /nix/store/i5gydr3gh835ddbnkyhds9svsad3qccg-python3.13-ansible-kernel-1.0.0 \
  /nix/store/5d2swngkm0rc66zi1007i6kn9ip520wi-ansible-lint-25.8.2-dist \
  /nix/store/lmp18g1hspaa5x2s2dvby0x1j6wxb9jn-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/gq42biyvcwn23as56bsh2z1n231xqm4b-python3.14-dynaconf-3.2.13-dist \
  /nix/store/gqgkl7qw5y63m8cgj2rhpab77l0cmkbb-python3.14-napalm-ros-1.2.6 \
  /nix/store/lqw38x9ycxc4jx18yksj152j48whszmn-python3.14-molecule-26.8.0-dist \
  /nix/store/pqyidawl8dqigjpgyjqr33a6vf9hljiq-python3.13-ansible-compat-26.9.0-dist \
  /nix/store/ai48xpbi0zrypdvy0kbx0wpkhvn46ml3-python3.13-ansible-core-2.21.4 \
  /nix/store/cfx71q4h0dx0ibd9ml92jf8jjhb858hi-python3.14-netbox-facts-0.1.1-dist \
  /nix/store/svl4pglw0060q8ysk9lcs3q4vqkvmfqh-python3.13-dynaconf-3.2.13 \
  /nix/store/4r688w5zmk587i80x8kl1sfk8p1zx2k8-python3.14-ansible-compat-26.9.0-dist \
  /nix/store/iijppyvxkzk4yrs8xr1x4d29nr76n3r1-python3.13-napalm-ros-1.2.6-dist \
  /nix/store/bkcjxgzb20yjsk71pc2pd2677m2pc0rc-python3.14-ansible-compat-26.9.0 \
  /nix/store/bvwipa7fv4p5xc4lad09xssxv7kkdkqn-python3.13-ttp-0.10.1 \
  /nix/store/xna51xprgwq988hhs3jrlzkpxijrsjkr-python3.14-netutils-1.19.2-dist \
  /nix/store/w1xrsz78adhs82m17077sm13rp7g2ch9-ansible-navigator-26.9.0 \
  /nix/store/5nbbl2hya9vdxicmmkrj9qxp4pw86mxn-ansible-doctor-8.4.3-dist \
  /nix/store/p1skqvd29fnjn2676dd9325ampgms8mx-python3.13-ttp-0.10.1-dist \
  /nix/store/2bsfx6sjibwjpz7kjnraxlqgag1qshs8-python3.13-ansible-14.4.0 \
  /nix/store/8idqrnvj7dlbfpxklav54vbacwq0154a-python3.14-netbox-facts-0.1.1 \
  /nix/store/iprqn79lqidrw2iqmjh4wx6lq1ghhxar-python3.13-molecule-26.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k3ab60bcnma52wwb1qj3lwwz1s01v9ny-python3.14-napalm-5.1.0-dist \
  /nix/store/glikbnyfavhlvclv6i9x94ym4qd48l9a-python3.13-ttp-templates-0.6.18 \
  /nix/store/yn9n7b5fw7b7whnp0a6cbrx7iqv8xbnw-python3.14-netbox-facts-0.1.1-dist \
  /nix/store/zw2mr7a2dylww0mb21f02zskk5c0b457-python3.13-ansible-runner-2.4.3 \
  /nix/store/2a9qzchnfy9n04i5q4xcdgngk73wdf8m-python3.14-ansible-kernel-1.0.0-dist \
  /nix/store/p3gh9pna9d3ywlzgm79k3jspw4ap80mb-python3.13-napalm-procurve-0.7.0-dist \
  /nix/store/hg1asgbr6rl4fizr1wrbpsgl5p5qf2zq-python3.14-ansible-vault-4.1.0 \
  /nix/store/8ffrbrc13ng3364a4ilbmn9rw5ckbh8w-python3.14-ansible-vault-4.1.0-dist \
  /nix/store/bv8pf7iggis3k5vxvnxj28d2zkx59mby-python3.13-napalm-5.1.0-dist \
  /nix/store/1ahkchb1rjl84ynb2bhdv7g5m1bqpkbk-python3.13-ansible-core-2.21.4-dist \
  /nix/store/cbj83zh323qsvk1dkv3z9wr7588m0clm-python3.14-netbox-napalm-plugin-0.3.7-dist \
  /nix/store/qc76a1iv8hwi7mmgm3db8zqxnw7kfws6-scap-security-guide-0.1.82 \
  /nix/store/vaiywqcliiggh9xkk6j1hswsk30284ly-ansible-navigator-26.9.0-dist \
  /nix/store/1s9ggzzv0d841c1fn8vdhyi7cylrvcqd-python3.14-ansible-compat-26.9.0 \
  /nix/store/cfbn7w7m0y721pb49lngpxmyzx4irhzp-python3.13-netutils-1.19.2 \
  /nix/store/fw5h5bbghxxl9254mvzwznrvzc52vbiw-python3.13-netutils-1.19.2-dist \
  /nix/store/q7bsp2483ql2q3ilxkx72mnnmhbry51y-python3.14-ttp-0.10.1 \
  /nix/store/hjs8j915rchynsg9l6l2c9haxrxv1sv2-python3.14-ansible-runner-2.4.3 \
  /nix/store/6hfv70sgy88j49czp2jw5mfgzjbc0hl3-python3.14-ansible-core-2.21.4 \
  /nix/store/r4241jli6kl3wla5dwg36054a3qpic0j-python3.13-pytest-ansible-26.6.0 \
  /nix/store/wh0kh4rq1qa291w0r2q4ca9j5yclbkyq-python3.14-napalm-ros-1.2.6 \
  /nix/store/xy5as36n28k9m329bz0k621895sz1ldb-python3.13-ansible-runner-2.4.3-dist \
  /nix/store/5bs3sagpnqcjzfj45lijiybwagd55f3c-python3.14-ttp-0.10.1 \
  /nix/store/vl83v9dpql8wy6vx22il40q6r2bkjdfy-python3.14-ansible-core-2.21.4-dist \
  /nix/store/1xs6ivsm78pab7i4mb3rh2iz0v259mk2-python3.14-molecule-26.8.0-dist \
  /nix/store/4aq035mxc7h7bgrcfdi86jz8p6hb9x2y-python3.14-pyinfra-3.9.2 \
  /nix/store/670y0mq0yri6h6c4fzis4rxc441yg803-python3.14-ansible-kernel-1.0.0 \
  /nix/store/z8fmf3cp84plshwcd6lshv33qj1v3jzs-python3.14-ansible-core-2.21.4 \
  /nix/store/pbn9d8y3164xgn104p6gqfka2bccsjqv-python3.14-ansible-14.4.0 \
  /nix/store/wz24yazsaqv9mmm8w99sy272cmdiy8vy-python3.14-molecule-26.8.0-dist \
  /nix/store/l4m30fzk7rbxcjcpy96kyd13sn5rq3gh-python3.13-napalm-ros-1.2.6 \
  /nix/store/53m963i9jmn8fcfn0waw8fdy55wm5ygb-python3.14-molecule-26.8.0 \
  /nix/store/217q65z99f5m90c04iqp4r8229hr046d-python3.14-netbox-napalm-plugin-0.3.7 \
  /nix/store/mg1v3sv5h4hmxlha0dcgjwnsri81shcr-python3.14-pytest-ansible-26.6.0 \
  /nix/store/sj6fk9786x0ibyyf6j3vhjkqrks763zb-ansible-navigator-26.9.0 \
  /nix/store/5n1qr7dw1nlc3l1h09yqv9dcls53cf60-python3.13-ansible-core-2.21.4 \
  /nix/store/slf1j7db2p4lsw7h5bh4k7p1lvs3gyir-python3.13-ttp-0.10.1-dist \
  /nix/store/ws66kapwiypnbfi79spxs3ba469jpny7-python3.14-napalm-procurve-0.7.0 \
  /nix/store/ma53nhjh4f78himyysm174q62szdkyig-python3.13-ansible-compat-26.9.0-dist \
  /nix/store/9n942dhr37a7nj0shy5x6y2698p8fs1x-python3.13-ansible-vault-4.1.0 \
  /nix/store/8hr53fr3zdf3z47g40mighigyq7v5j42-python3.13-napalm-5.1.0 \
  /nix/store/n3cihlmnnj6vxpm740k48c05zg4mb2i8-python3.13-pyinfra-3.9.2 \
  /nix/store/p30msak6hlhr45zwb67dkm56yn5z6bpr-python3.14-napalm-5.1.0 \
  /nix/store/8m4fsqwyl64bjs8gwrqd49by51qj7ngq-python3.13-molecule-26.8.0-dist \
  /nix/store/13s2nsfkmls14cmp24yhb2v7wcs9g133-ansible-lint-25.8.2-dist \
  /nix/store/4j9hgwx6fvjqqq09ml2aldwicsd310i9-python3.13-dynaconf-3.2.13 \
  /nix/store/2xx763h7g44wn4mdfch6a1spa7lj59sq-python3.13-dynaconf-3.2.13-dist \
  /nix/store/98bbwbxpq0y7rq0jds6hdkvxh6g3dx5m-python3.13-ttp-templates-0.6.18-dist \
  /nix/store/jpc2wb1hvd451r7ga8qw7a02pah4z23k-python3.14-netbox-config-backup-2.2.2-dist \
  /nix/store/a2x706n1h0qg46qvmihhyf4ik5npkr33-python3.13-molecule-26.8.0 \
  /nix/store/0q10zadmmcmg8bx9ikkfc1zcxnsfqb70-python3.14-napalm-procurve-0.7.0-dist \
  /nix/store/8mdvxrys53kyilij845h2kj1qk0fyqp6-python3.13-ansible-14.4.0-dist \
  /nix/store/glfniakj8c75n5np6y22lgd230w0psfq-python3.13-pyinfra-3.9.2-dist \
  /nix/store/skvspd74xf9jpvl41d243h146nfkaxm3-python3.13-ansible-kernel-1.0.0-dist \
  /nix/store/gsm1cldyxqqzjvmimyk3bkyxik4cch6h-python3.14-ttp-0.10.1-dist \
  /nix/store/k230ivv2qjk9cl1ip7q56ha4fvmx630h-python3.14-napalm-5.1.0-dist \
  /nix/store/6z08nis3nmxx0jr3nfvz04hw5psipg0q-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/dj5xcqapwsycls3ranhpvdrha3311i6g-tft-cli-0.0.38 \
  /nix/store/r2x3khrwiwb2pwb58y8ymip5d5yiqpia-python3.13-ansible-compat-26.9.0 \
  /nix/store/m9gyysbdad750wpkil39xixb57xfy6wp-peering-manager-1.10.4 \
  /nix/store/s2jaf0xysgkdv65fhp4cnp7cp1j48wpz-python3.14-ansible-14.4.0-dist \
  /nix/store/7cssbhljnw6xysd3pmp74vn0cv3ddkx9-python3.14-pyinfra-3.9.2 \
  /nix/store/x3vn1w8fs8p0a8lpphn4jdfayhv9zji5-python3.14-pyinfra-3.9.2-dist \
  /nix/store/jw9yzkhnk8pwv2bdgr43v03vxx2h4waf-ansible-doctor-8.4.3-dist \
  /nix/store/4xy4rjkxk7fcff9065ncx7j4lyq2b6hd-python3.14-ttp-templates-0.6.18 \
  /nix/store/74s58qdb7d4k4724818cswk4yqw6yf7j-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/5id9iz6wvgdf0ffz8rvzy21qzg4zmvlp-python3.14-dynaconf-3.2.13 \
  /nix/store/hxgcmvpwsn3fnyfdr4b00jq8hv1l1km1-ansible-lint-25.8.2 \
  /nix/store/2i6dx04scpdmligah5cwx64vngyn5s7h-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/4znhs5xq31sqw07ym546rzl93klv5krc-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/c9fsy48vghanwv09rnmvknyf97k0bk76-python3.14-ttp-templates-0.6.18-dist \
  /nix/store/mrvj74m7r711371rr315n27spbrgkvzv-python3.14-napalm-ros-1.2.6-dist \
  /nix/store/7scq3izcnv0a2r0lk9q2fval0llqgm70-python3.13-napalm-ros-1.2.6-dist \
  /nix/store/c00k5x13az201ps12lll4gq8yk2lcn2h-python3.14-netbox-facts-0.1.1 \
  /nix/store/0ybqrl9mavqblw90cfdx74f2da99vb5s-python3.14-napalm-5.1.0 \
  /nix/store/5shiixk2m5l29ag8k9z650w5bh88530z-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/c5a7yldny2qcgha1f7vlrppbphg4dxwl-python3.14-ansible-core-2.21.4-dist \
  /nix/store/6v9xfd9l9a2acrx88q7xpk45x204bckv-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/8a8c7cy58qyqj9v3a1q1grsx85bbx468-python3.14-netutils-1.19.2-dist \
  /nix/store/2v2dvrywc7hq96bafampz15yfdk512j6-python3.13-ansible-kernel-1.0.0 \
  /nix/store/g5rvss38ssks56qmsxqakiwjas68smbk-python3.14-ttp-0.10.1-dist \
  /nix/store/rf507rj2q3z6qplm2j9xpq5bd0lhf0s0-python3.14-pyinfra-3.9.2-dist \
  /nix/store/zspl6fhn13yn195f8i6y83a0i7b9q2af-python3.14-netbox-config-backup-2.2.2 \
  /nix/store/gbml1hpb9849gg0a65sdsgxid64ady8j-python3.14-molecule-26.8.0 \
  /nix/store/ap0p5ikr7jqrys5yr27b4x2d5rng07vk-python3.14-dynaconf-3.2.13-dist \
  /nix/store/arzsgkvs9ixhiafc03l5fv3ymzc04q8m-python3.13-ansible-vault-4.1.0-dist \
  /nix/store/0phf4bsl1zjp9hkqkzc6qisgkhais34m-python3.14-netutils-1.19.2 \
  /nix/store/wfb70q327r0l8yi3b8ksnm9pw3qqp3c7-python3.14-ansible-runner-2.4.3-dist \
  /nix/store/wc464gs94g9jv9p4rj9p2dwzq37kc6kc-ansible-doctor-8.4.3 \
  /nix/store/hab0nlc507myv8hj3kf3gky3xvq8bwyv-python3.13-ansible-14.4.0 \
  /nix/store/bn717gw6y13qck3hda0j84jbjiikd4g5-python3.14-ansible-compat-26.9.0-dist \
  /nix/store/qgkpih5r94lig69bgnwrj47shvn70wp7-tft-cli-0.0.38-dist \
  /nix/store/k0wqinjfmighkx69f9i207m6q0c9mh59-python3.13-napalm-procurve-0.7.0 \
  /nix/store/ckf2s0p87jp2l7zjrpz5sqbn6pr62ir0-python3.13-ttp-0.10.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rk54iki5nnfvc35sjmvk99zzivrsr26f-python3.14-molecule-26.8.0 \
  /nix/store/xmfirjy43jsjj01nlc4drq0rb7yp9kj8-tft-cli-0.0.38 \
  /nix/store/a6jjhfhmlwnvgxdmbshf25bl2n13gdsk-python3.14-pytest-testinfra-10.2.2 \
  /nix/store/wdvsj9nyvvmp8mga6jr5r9v8n9cbgpci-python3.14-ansible-compat-26.9.0-dist \
  /nix/store/axdipi5560i1yhyrafgzi9qk5pan3czl-python3.14-napalm-5.1.0 \
  /nix/store/kr4i3b2468xgj1376wpa0gdxwkqmlxz1-python3.13-pyinfra-3.9.2 \
  /nix/store/8l15dcwz5ibn5bab6s80ddwkgv9dqs7s-python3.14-ansible-14.4.0-dist \
  /nix/store/97kxgsdh83ayk9jsq6krc3nramvlx25x-python3.14-ansible-core-2.21.4 \
  /nix/store/6p7rd3p6jvjpg7vngfi265qvcqff88lj-python3.14-dynaconf-3.2.13-dist \
  /nix/store/5yka05qk9ylfgxx3xkm70rqnj4ynxg3g-python3.13-dynaconf-3.2.13-dist \
  /nix/store/bjdhn7fnplhvzwzy2rc2crjynvmv0mad-python3.13-pytest-testinfra-10.2.2-dist \
  /nix/store/ayl9hjiyj1l4nq5705dkzqi887j9q1ji-ansible-lint-25.8.2 \
  /nix/store/7lbw4j2z19ryygj8ccfby231mj6mirxq-python3.14-napalm-procurve-0.7.0 \
  /nix/store/kpj8cc7sbwf20mbccdbkd0wsg0shyys4-python3.14-napalm-5.1.0 \
  /nix/store/3rb3460j4hm2996km1l2g21nagvv7zrr-python3.14-molecule-26.8.0-dist \
  /nix/store/vcicqlcgdglvwlgbfkrracxb4b8sl2fb-python3.14-netutils-1.19.2-dist \
  /nix/store/wds0rqyys82sq6qjr7qdi6jx8l1ajs2n-python3.13-netutils-1.19.2-dist \
  /nix/store/h4hsiwg5iw2l0pv3p2szx2j2i31aql37-python3.14-pyinfra-3.9.2 \
  /nix/store/l6y5s15nmhhs8h767pvghha3721mxfbg-python3.14-pyinfra-3.9.2-dist \
  /nix/store/3z08y4dmrsvvjh8x9zqvkb09r85xxfcl-python3.14-dynaconf-3.2.13 \
  /nix/store/xqr8r824zhs58kkr996k4ibk2qz62xpm-python3.14-ttp-0.10.1-dist \
  /nix/store/kl7skcaqvcviaw4nn6lrxrwsxaswkq22-python3.14-molecule-26.8.0-dist \
  /nix/store/3rw93023lykdix6q2cdmsz9n9aln8rdi-python3.14-pyinfra-3.9.2 \
  /nix/store/m8whw5l5i2dld5zv1h71vbbq0lksakqf-python3.13-molecule-26.8.0-dist \
  /nix/store/qjy7khrlb32vkbxply8prjd8nicr3vh0-python3.13-pytest-testinfra-10.2.2 \
  /nix/store/l5yy4q7yvg6jjq9qnsard51xwa1j8k1i-python3.13-napalm-5.1.0 \
  /nix/store/885w7f7a8vc71cs0swdq35x5amid20lv-python3.13-ttp-0.10.1-dist \
  /nix/store/v2vbr2za4c7x2pwd53xfcpc5pa6s015s-python3.13-napalm-procurve-0.7.0 \
  /nix/store/w92y6w2l974vgh721f2phx2si1mdbfw8-python3.14-pytest-testinfra-10.2.2-dist \
  /nix/store/rkmcqi2w6k0pppi421yplbmxzzzw9jk2-python3.13-pytest-ansible-26.6.0-dist \
  /nix/store/x1azjdplgp6yyfkap52ihqmnsbbdm6sh-python3.13-pyinfra-3.9.2-dist \
  /nix/store/6vh2q831r5y2yg8yglkq9zs0m5slirpv-python3.13-netutils-1.19.2 \
  /nix/store/h4xyn1lrxfp1rkx6242wgnk6c1wfkryq-tft-cli-0.0.38-dist \
  /nix/store/v9h8rifgaanfc7afn14srvsxn3cxiaa3-python3.13-ttp-0.10.1 \
  /nix/store/qrzwyliqcm27bjrwkwqsszsp7azjqkpd-python3.13-ansible-core-2.21.4-dist \
  /nix/store/6g1sdxlgpfk3ydv9lijj9jh5d24csiax-python3.14-molecule-26.8.0 \
  /nix/store/68rx7b8xp93i3qrc6sx79yri32p02wkh-python3.14-ansible-vault-4.1.0 \
  /nix/store/bhvw8rsczv2klv5dwwcvra3yxllrqb00-python3.14-napalm-5.1.0-dist \
  /nix/store/5zdy2a5lyz0abhy0w7diny0rd53ygm08-python3.13-ansible-vault-4.1.0 \
  /nix/store/gxhqkx1cb83ihcqygrvqkhkj91q4gm0m-python3.13-molecule-26.8.0 \
  /nix/store/cph3x7hmjby4fzahwnil3ijrknknhx93-ansible-doctor-8.4.3 \
  /nix/store/yhlq093xv01kaxgnz12bkp23h8mmcdrp-python3.14-ttp-templates-0.6.18 \
  /nix/store/k63sncalbbzb015fhrxwgvxfr538vi7x-python3.13-napalm-procurve-0.7.0-dist \
  /nix/store/d5fzqbi16iljj6yp2f527n7s360fz4ja-python3.13-ansible-compat-26.9.0-dist \
  /nix/store/f321f1k2dswsw3ljk3w590psh1fs8f87-python3.14-pyinfra-3.9.2-dist \
  /nix/store/wqn4vf559wn8hslk5qw5vyg41rnjcf8c-python3.14-ttp-0.10.1 \
  /nix/store/f6h37fp2xr03gd3w7k5ckznzpkk3imb2-python3.13-ttp-templates-0.6.18 \
  /nix/store/3qgrigiclh35zj81703v6i5b5yn60zqr-python3.13-ansible-14.4.0 \
  /nix/store/686238fi71lj6ya4sv06213qhcwd71a9-python3.14-ttp-0.10.1-dist \
  /nix/store/cravpnnmdikv0kwfi5p7s76lxpggdb71-python3.13-ansible-compat-26.9.0 \
  /nix/store/avic2yx1sdzy0ddwi290s935dmiqz74k-python3.14-ttp-templates-0.6.18-dist \
  /nix/store/h11wv5gkyrjb2y7mlwwjxizmvq1w5mxw-python3.14-ansible-vault-4.1.0-dist \
  /nix/store/gdb3yabdp5rdva0890853x0bapc21yjf-python3.14-netutils-1.19.2 \
  /nix/store/39l388xmjc6lf98byglz93rp7wady6h3-python3.14-ttp-0.10.1 \
  /nix/store/9nb6n35m12a5svcvks4i1kspfgjw2a0r-python3.13-ansible-14.4.0-dist \
  /nix/store/sjsdmy88qwk2sk5y1wrjnfr9pnaqnq7d-python3.14-pytest-ansible-26.6.0-dist \
  /nix/store/0p2iph6g660l4mhr72pmnbzglfj77a3x-ansible-lint-25.8.2-dist \
  /nix/store/svsxxgd46vqi92knlcwybhx8xb1f5yq1-python3.14-ansible-compat-26.9.0 \
  /nix/store/61smj3myg8p2w1qrkh72jfnigv0bpz5z-python3.13-napalm-5.1.0-dist \
  /nix/store/z73rqslkdfbsbix6d2pc6v93fyd92x9x-python3.13-ansible-vault-4.1.0-dist \
  /nix/store/xkq13gdjzp9g7dj6d87kqp3j9mjdn6n6-python3.13-ttp-templates-0.6.18-dist \
  /nix/store/p64daxvk52qy0x43a3b5xid3w4s259q2-python3.14-ansible-core-2.21.4 \
  /nix/store/ygssx62lhjhs5hyb5bdndhqd5xjnsx5q-python3.14-napalm-5.1.0-dist \
  /nix/store/dszz6rkvkdp6sqi3xh75rvc6cp5wf257-python3.13-ansible-core-2.21.4 \
  /nix/store/491sldrg686nwn5w5pk5znmndym6faxq-python3.13-pytest-ansible-26.6.0 \
  /nix/store/9ywqkidcrcry7knnbgarr8rv6hjzyjq8-python3.14-ansible-core-2.21.4-dist \
  /nix/store/8iqja4nymwaw2ggl5azkb2q5kxqkfakv-ansible-doctor-8.4.3-dist \
  /nix/store/cans1myhlw495npq7fhj8zp7qb1llqwv-python3.14-pytest-ansible-26.6.0 \
  /nix/store/bjq1j3zrvckl0dp2skm46s0q9kl6cp6z-python3.13-dynaconf-3.2.13 \
  /nix/store/027yy31a71rhs0gqdxrkfjl5r2w2zr6b-python3.14-ansible-core-2.21.4-dist \
  /nix/store/19pyb9gjlvg85pxal4zmlqr9izkhrsv8-python3.14-napalm-procurve-0.7.0-dist \
  /nix/store/9s3m9qxvpy9kn5fs86qnxr8md9qzfrr5-python3.14-ansible-14.4.0
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- bbot

  :white_check_mark: 48 packages built:

- ansible
- ansible-lint
- ansible-doctor
- molecule
- napalm
- ansible-navigator
- netboxPlugins.netbox-facts
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-config-backup
- pyinfra
- peering-manager
- python313Packages.ansible
- python313Packages.ansible-core
- python313Packages.ansible-compat
- python313Packages.ansible-vault
- python313Packages.dynaconf
- python313Packages.ansible-runner
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-ros
- python313Packages.netutils
- python313Packages.molecule
- python313Packages.pytest-ansible
- python313Packages.pytest-testinfra
- python313Packages.ttp
- python313Packages.ttp-templates
- python314Packages.ansible
- python314Packages.ansible-compat
- python314Packages.ansible-core
- python313Packages.pyinfra
- python314Packages.ansible-runner
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.molecule
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.napalm-ros
- python314Packages.netutils
- python314Packages.pyinfra
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- python314Packages.ttp
- python314Packages.ttp-templates
- scap-security-guide
- tft-cli
- ttp
- python314Packages.ansible-kernel
- python313Packages.ansible-kernel

---
### `aarch64-linux`

  :x: 1 package failed to build:

- bbot

  :white_check_mark: 48 packages built:

- ansible
- ansible-lint
- ansible-doctor
- molecule
- napalm
- ansible-navigator
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-napalm-plugin
- netboxPlugins.netbox-facts
- pyinfra
- peering-manager
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-runner
- python313Packages.ansible-vault
- python313Packages.ansible-core
- python313Packages.molecule
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-ros
- python313Packages.netutils
- python313Packages.pyinfra
- python313Packages.pytest-ansible
- python313Packages.pytest-testinfra
- python313Packages.ttp
- python313Packages.ttp-templates
- python314Packages.ansible
- python314Packages.ansible-compat
- python314Packages.ansible-core
- python313Packages.dynaconf
- python314Packages.ansible-runner
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.molecule
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.napalm-ros
- python314Packages.netutils
- python314Packages.pyinfra
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- python314Packages.ttp
- python314Packages.ttp-templates
- scap-security-guide
- tft-cli
- ttp
- python314Packages.ansible-kernel
- python313Packages.ansible-kernel

---
### `aarch64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- ansible-navigator
- bbot
- python313Packages.ansible-kernel
- python313Packages.ansible-runner
- python314Packages.ansible-kernel
- python314Packages.ansible-runner

  :white_check_mark: 36 packages built:

- ansible
- ansible-doctor
- ansible-lint
- molecule
- napalm
- pyinfra
- python313Packages.ansible
- python313Packages.ansible-compat
- python313Packages.ansible-core
- python313Packages.ansible-vault
- python313Packages.dynaconf
- python313Packages.molecule
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.netutils
- python313Packages.pyinfra
- python313Packages.pytest-ansible
- python313Packages.pytest-testinfra
- python313Packages.ttp
- python313Packages.ttp-templates
- python314Packages.ansible
- python314Packages.ansible-compat
- python314Packages.ansible-core
- python314Packages.ansible-vault
- python314Packages.dynaconf
- python314Packages.molecule
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.netutils
- python314Packages.pyinfra
- python314Packages.pytest-ansible
- python314Packages.pytest-testinfra
- python314Packages.ttp
- python314Packages.ttp-templates
- tft-cli
- ttp
