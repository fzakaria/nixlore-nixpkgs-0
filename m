From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python314Packages.fastcore: 1.12.11 -> 1.12.12
Date: Wed, 11 Feb 2026 22:08:30 +0000
Message-ID: <489457.c3887488954@nixpkgs.nixlore.dev>
In-Reply-To: <489457@nixpkgs.nixlore.dev>
References: <489457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489457#issuecomment-3887488954
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 489457`
Commit: [`ea44cae1ff8c50eda64d32c293b85e24db4d0f2a`](https://github.com/NixOS/nixpkgs/commit/ea44cae1ff8c50eda64d32c293b85e24db4d0f2a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ea44cae1ff8c50eda64d32c293b85e24db4d0f2a..pull/489457/head))
Merge: [`cf4194590c3c6a9ee2785dcb3cf90db0c2ecdb3e`](https://github.com/NixOS/nixpkgs/commit/cf4194590c3c6a9ee2785dcb3cf90db0c2ecdb3e)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21922071860

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-489457-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/2138x0336bf0rhjcm1afsw1k7aa5nkj4-ghdorker-0.3.2 \
  /nix/store/86hb70r5mk9ap07w6akifh0v5fz1b90a-ghdorker-0.3.2-dist \
  /nix/store/bnzibgm5ibpm83i3b972r440jr6rxqpc-python3.13-execnb-0.1.18 \
  /nix/store/z35wjkxdanvk3nsfzml4kf9rbqqyc43k-python3.13-execnb-0.1.18-dist \
  /nix/store/dzbhnla3zdh3m31n8dp1abdykb0yr0rd-python3.13-fastai-2.8.5 \
  /nix/store/ms5w2ic5n60hvc2gq4q45m9pvq9ybwai-python3.13-fastai-2.8.5-dist \
  /nix/store/8lanqfig380qqcv0pcicn4ipbp72rnvz-python3.13-fastcore-1.12.12 \
  /nix/store/hpinqahb0q41jvhzdmvaf9lg5di9m5rd-python3.13-fastcore-1.12.12-dist \
  /nix/store/gk8jbbli4dxr2w34f4miy2q3c5ky8102-python3.13-fastdownload-0.0.7 \
  /nix/store/ad68pz0nc8g4cb17ndj4kcyp3z39vb0w-python3.13-fastdownload-0.0.7-dist \
  /nix/store/mif4a087s30r3lyhl12jhc5whzwcj7gl-python3.13-fastgit-0.0.2 \
  /nix/store/xxwmnqqgxrxdnvb5c9s946pz7z1cr4j8-python3.13-fastgit-0.0.2-dist \
  /nix/store/wwygrxwlvixdzr077m8zhhpxnmcagv90-python3.13-ghapi-1.0.10 \
  /nix/store/jxd0g5401nh46iikd85p0cprwj88sgw0-python3.13-ghapi-1.0.10-dist \
  /nix/store/1y5nfc9dvcs6r3cbi1a2r5da000mxdqm-python3.13-nbdev-3.0.10 \
  /nix/store/a89m09a5la04v8a0npi8i7c76x6r5cb1-python3.13-nbdev-3.0.10-dist \
  /nix/store/lanwwx14lfxdn8d5wsfx1l9vgc3mwn77-python3.14-execnb-0.1.18 \
  /nix/store/4rg9fn2kbnxdlgsn6mvlh90yg8mmx5cx-python3.14-execnb-0.1.18-dist \
  /nix/store/bc7aircyiz2jk8xs3248ihajdb2yr0bg-python3.14-fastcore-1.12.12 \
  /nix/store/5grgzhisdw21r6qv0gz5k66qbz04dx3n-python3.14-fastcore-1.12.12-dist \
  /nix/store/cvfj5l0f0sj4aygpgwq9ans0kvwwh4bi-python3.14-fastdownload-0.0.7 \
  /nix/store/xq7pnbil3y3sd4xqiajlfxpmdbwld0i3-python3.14-fastdownload-0.0.7-dist \
  /nix/store/naxb9iicp1rqivmidvmfd8d6xxj1n292-python3.14-fastgit-0.0.2 \
  /nix/store/l0spzsrlh3b8izffzn561vm9gf3n0bns-python3.14-fastgit-0.0.2-dist \
  /nix/store/yj0rakd3ca59bvnbm3620hgi7b8qanmy-python3.14-ghapi-1.0.10 \
  /nix/store/c7hk013lqvazbly82935ibijpmk2jvix-python3.14-ghapi-1.0.10-dist \
  /nix/store/w5q283yp2vfzj2f40895pdvgq1jwrgqj-python3.14-nbdev-3.0.10 \
  /nix/store/9jzz85wr2xcrrm88wkx260c8ckrgxnkz-python3.14-nbdev-3.0.10-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-489457-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/yc6smh9b8af3vwlyb0bi088cls04xi2y-ghdorker-0.3.2 \
  /nix/store/pqh5vvrkrvgvsswgi5xykdnvrj34ks1p-ghdorker-0.3.2-dist \
  /nix/store/c2v9jyax6kjqp50cvn0xgqpwwza29axk-python3.13-execnb-0.1.18 \
  /nix/store/yzj8b1djanrhgh64zglrsh1fk2is17px-python3.13-execnb-0.1.18-dist \
  /nix/store/mv2fvf4zg9nav1xg3p69wmaf4xx5k71n-python3.13-fastai-2.8.5 \
  /nix/store/3aa82cw1lmwwygqc2lq3zq6r3iqifhrx-python3.13-fastai-2.8.5-dist \
  /nix/store/by52rmrrg1yxw5bz6amakkg02prkq86n-python3.13-fastcore-1.12.12 \
  /nix/store/cd75jp7l2k2mvbk5j0ms9a4ddpqxmamp-python3.13-fastcore-1.12.12-dist \
  /nix/store/2qykmfc14vkp6izh8q3rahv056wgw31x-python3.13-fastdownload-0.0.7 \
  /nix/store/bklrkggwq27j8swnb2xixhmvh6wnyd58-python3.13-fastdownload-0.0.7-dist \
  /nix/store/gakh7dhm2b1mfva80fd9fh5jvy6fhyky-python3.13-fastgit-0.0.2 \
  /nix/store/ncs1vgg9di9y7lfs63nkfi63h6ckp2wz-python3.13-fastgit-0.0.2-dist \
  /nix/store/4vazl755qvwrdhxbg3fp376gg78mb8c9-python3.13-ghapi-1.0.10 \
  /nix/store/97w9jxg2wpy4kv4adrylap85g1jda1fw-python3.13-ghapi-1.0.10-dist \
  /nix/store/vh7c8imkgalngc8yjkx7vxyig4ln5fwm-python3.13-nbdev-3.0.10 \
  /nix/store/pzfk3bnmgxw6qwv14iv2zszr2z1fxf5q-python3.13-nbdev-3.0.10-dist \
  /nix/store/lcikiac665ddpifbbsr4rk6711k076rm-python3.14-execnb-0.1.18 \
  /nix/store/8z931b0aw4wma1g7mgb1rn37xy8rfgyr-python3.14-execnb-0.1.18-dist \
  /nix/store/lh0nrhrazsvnmxzk62lzqv2s08p2s5qk-python3.14-fastcore-1.12.12 \
  /nix/store/y2g066mijs5xsp236q0lv2cn9jv52and-python3.14-fastcore-1.12.12-dist \
  /nix/store/p029nalhn3bzaj609pr4pvq4wls9kads-python3.14-fastdownload-0.0.7 \
  /nix/store/77sm05fsaqwwqpn5fsx81syz6zxgbvch-python3.14-fastdownload-0.0.7-dist \
  /nix/store/bdbarghdrdvns93a4knixnqp1y4jj3jk-python3.14-fastgit-0.0.2 \
  /nix/store/bdgaiyddsg0xrsr6q0qrj1k1aqdcqqp3-python3.14-fastgit-0.0.2-dist \
  /nix/store/vbl3pfknnp706p7d2nz9szl25q7hgcs8-python3.14-ghapi-1.0.10 \
  /nix/store/0w4146sqdlc87gn15qy6fw209r136xdb-python3.14-ghapi-1.0.10-dist \
  /nix/store/j6pzl0wpbx2ls6gbfpjh5cf4fbanxv8a-python3.14-nbdev-3.0.10 \
  /nix/store/v4bzx62cw9jjdyy6wzgsj9n6h0i2d08d-python3.14-nbdev-3.0.10-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-489457-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pzvm4sblybmbcvcfaq71llxxdgwk87h9-ghdorker-0.3.2 \
  /nix/store/f4wmshl8lwibjq1fgjr6v0xq7rr4rcy3-ghdorker-0.3.2-dist \
  /nix/store/bhvs4y69jjxpimifa2i17zhmzv7q5gc9-python3.13-execnb-0.1.18 \
  /nix/store/klcg8ijighmp1jbfdxpwvhyfip1b5nx4-python3.13-execnb-0.1.18-dist \
  /nix/store/iyrfv6zhklc8rnzxy2ffy6mm283d2lwb-python3.13-fastcore-1.12.12 \
  /nix/store/grp473rjg5n59yk3mlzrmjaap5k3894x-python3.13-fastcore-1.12.12-dist \
  /nix/store/h7gz9m23widfarcadwf1g4wjniiq3w9z-python3.13-fastdownload-0.0.7 \
  /nix/store/xlgyxafhmh1ign9zkr0f2ihv85ylv2z1-python3.13-fastdownload-0.0.7-dist \
  /nix/store/r4h317323ykjz2nqznd8kyvdkccg7rl2-python3.13-fastgit-0.0.2 \
  /nix/store/n8g9cy2nw2mbv0w5ydl11c77w2fxlwbb-python3.13-fastgit-0.0.2-dist \
  /nix/store/ngbs40y1mh07394kimvkq576y98nx4z1-python3.13-ghapi-1.0.10 \
  /nix/store/wxf44sbvr95y2rbsni9kj0r946nyh027-python3.13-ghapi-1.0.10-dist \
  /nix/store/cnva3aw5dyd6cfcfcdz7f32b7w0s6pc4-python3.13-nbdev-3.0.10 \
  /nix/store/m6yz7sbh86a1f9p34zsrdcsipsi0mvb3-python3.13-nbdev-3.0.10-dist \
  /nix/store/r0c7wzfc0dn11w3fm0f1aai1m6xga29p-python3.14-execnb-0.1.18 \
  /nix/store/xrgw8d4lpac47gs1z5kzbfip8zafp1p4-python3.14-execnb-0.1.18-dist \
  /nix/store/88n9idl371f4jnxzc0q484x9b3fag6gq-python3.14-fastcore-1.12.12 \
  /nix/store/63m0ygc07hzn5ca2nwcrb7c1nqywkr3c-python3.14-fastcore-1.12.12-dist \
  /nix/store/f5lfsbdgi5qdawl3v77w5h0nf5c2b5l7-python3.14-fastdownload-0.0.7 \
  /nix/store/vi5b0n5sbsqnh6n75smxzpnxq7yv6zqh-python3.14-fastdownload-0.0.7-dist \
  /nix/store/yrdpvbbgh08scm1ghs292cswn6xdxj0g-python3.14-fastgit-0.0.2 \
  /nix/store/sjgf8bfhjpbhqniihi5b588bwqd4q54g-python3.14-fastgit-0.0.2-dist \
  /nix/store/4d4ydpi55nv400xpdf6p3bl53z4dvk4w-python3.14-ghapi-1.0.10 \
  /nix/store/br0rs41wajdvbcaqblfxmm4s1nvg7jsl-python3.14-ghapi-1.0.10-dist \
  /nix/store/xpba458qk4mv2gvms6bck9mf5i46w2wm-python3.14-nbdev-3.0.10 \
  /nix/store/n76gz34c2w024a15zk1pqcvfdwfbjf9w-python3.14-nbdev-3.0.10-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-489457-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/m23mcjfcljpar7mm30r6ddz7n33iaib4-ghdorker-0.3.2 \
  /nix/store/dz0fmiabi0wgr3jgs37gwp1hj076rn9g-ghdorker-0.3.2-dist \
  /nix/store/1sip6wxv46jyccaachgp7x6f7d9344f3-python3.13-execnb-0.1.18 \
  /nix/store/s359rnh80z6dsrvai38s3q9ypsr59zqn-python3.13-execnb-0.1.18-dist \
  /nix/store/cgyxck3l9lnh80gwps265qcxnakiimyb-python3.13-fastai-2.8.5 \
  /nix/store/cdry4lgxzbk3cwlqrh92qbdpqkqm6i3a-python3.13-fastai-2.8.5-dist \
  /nix/store/yx81pikibmpq6hr53h2ksznbh4n6qldy-python3.13-fastcore-1.12.12 \
  /nix/store/f78yqk4hzyca65vy5j8cr3if4bf29bf0-python3.13-fastcore-1.12.12-dist \
  /nix/store/bkyh0ppk1rcvld5lp5gnzaj5d4q5r1nq-python3.13-fastdownload-0.0.7 \
  /nix/store/kkhdd8lgc9rlma2vlzld4ja6i1igqz32-python3.13-fastdownload-0.0.7-dist \
  /nix/store/38vixbxm5k60kx0bm6qhigmmrv5j14id-python3.13-fastgit-0.0.2 \
  /nix/store/9s1h6438sqw7c6824ddkfxfrkvaahz00-python3.13-fastgit-0.0.2-dist \
  /nix/store/2j003dq3kjw0wallv0ar4www85lc7vwh-python3.13-ghapi-1.0.10 \
  /nix/store/k0fp87p853asrmvgswgfmxzz8nxaapng-python3.13-ghapi-1.0.10-dist \
  /nix/store/i6x3hrlqf69j7rw124776w21c9w9r2k3-python3.13-nbdev-3.0.10 \
  /nix/store/m2fk376xi29rfn6zw92sz99d8ln3zr9g-python3.13-nbdev-3.0.10-dist \
  /nix/store/3cncrgwr3qx3dknngqbfzj9nzn8qxkh4-python3.14-execnb-0.1.18 \
  /nix/store/aynm6wqf9cccys0snrkcaf2xw2vvkmb3-python3.14-execnb-0.1.18-dist \
  /nix/store/36sldms6h8dvr1369kqbz8mqj80fpwjg-python3.14-fastcore-1.12.12 \
  /nix/store/yxnl3zyyl0sq3ic78kw7l2n2g6c2ym51-python3.14-fastcore-1.12.12-dist \
  /nix/store/1k253x8q1hmwb3z969n489kmw6812m2a-python3.14-fastdownload-0.0.7 \
  /nix/store/a08maxgmc8206plim28gwa2iwk2qs8k8-python3.14-fastdownload-0.0.7-dist \
  /nix/store/1a89h8wblz9xdw55i3ckf4p58zy6r002-python3.14-fastgit-0.0.2 \
  /nix/store/cfnyrfyhdi77gbh9s46khi323p2bn8c0-python3.14-fastgit-0.0.2-dist \
  /nix/store/yfg8r0r8m61zbszmmyamhqi36fr97n95-python3.14-ghapi-1.0.10 \
  /nix/store/ylaa5zdzl9khwsc26mpbm3y0acl2paqq-python3.14-ghapi-1.0.10-dist \
  /nix/store/g5lbp3k5nbp9y4dghv90pzzm5x6jkbx9-python3.14-nbdev-3.0.10 \
  /nix/store/6qc84vxx7skz0wjchgqjqd4qycg5rsig-python3.14-nbdev-3.0.10-dist
```
---
### `x86_64-linux`

  :white_check_mark: 28 packages built:

- ghdorker
- ghdorker.dist
- python313Packages.execnb
- python313Packages.execnb.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.fastcore
- python313Packages.fastcore.dist
- python313Packages.fastdownload
- python313Packages.fastdownload.dist
- python313Packages.fastgit
- python313Packages.fastgit.dist
- python313Packages.ghapi
- python313Packages.ghapi.dist
- python313Packages.nbdev
- python313Packages.nbdev.dist
- python314Packages.execnb
- python314Packages.execnb.dist
- python314Packages.fastcore
- python314Packages.fastcore.dist
- python314Packages.fastdownload
- python314Packages.fastdownload.dist
- python314Packages.fastgit
- python314Packages.fastgit.dist
- python314Packages.ghapi
- python314Packages.ghapi.dist
- python314Packages.nbdev
- python314Packages.nbdev.dist

---
### `aarch64-linux`

  :white_check_mark: 28 packages built:

- ghdorker
- ghdorker.dist
- python313Packages.execnb
- python313Packages.execnb.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.fastcore
- python313Packages.fastcore.dist
- python313Packages.fastdownload
- python313Packages.fastdownload.dist
- python313Packages.fastgit
- python313Packages.fastgit.dist
- python313Packages.ghapi
- python313Packages.ghapi.dist
- python313Packages.nbdev
- python313Packages.nbdev.dist
- python314Packages.execnb
- python314Packages.execnb.dist
- python314Packages.fastcore
- python314Packages.fastcore.dist
- python314Packages.fastdownload
- python314Packages.fastdownload.dist
- python314Packages.fastgit
- python314Packages.fastgit.dist
- python314Packages.ghapi
- python314Packages.ghapi.dist
- python314Packages.nbdev
- python314Packages.nbdev.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.fastai
- python313Packages.fastai.dist

  :white_check_mark: 26 packages built:

- ghdorker
- ghdorker.dist
- python313Packages.execnb
- python313Packages.execnb.dist
- python313Packages.fastcore
- python313Packages.fastcore.dist
- python313Packages.fastdownload
- python313Packages.fastdownload.dist
- python313Packages.fastgit
- python313Packages.fastgit.dist
- python313Packages.ghapi
- python313Packages.ghapi.dist
- python313Packages.nbdev
- python313Packages.nbdev.dist
- python314Packages.execnb
- python314Packages.execnb.dist
- python314Packages.fastcore
- python314Packages.fastcore.dist
- python314Packages.fastdownload
- python314Packages.fastdownload.dist
- python314Packages.fastgit
- python314Packages.fastgit.dist
- python314Packages.ghapi
- python314Packages.ghapi.dist
- python314Packages.nbdev
- python314Packages.nbdev.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 28 packages built:

- ghdorker
- ghdorker.dist
- python313Packages.execnb
- python313Packages.execnb.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.fastcore
- python313Packages.fastcore.dist
- python313Packages.fastdownload
- python313Packages.fastdownload.dist
- python313Packages.fastgit
- python313Packages.fastgit.dist
- python313Packages.ghapi
- python313Packages.ghapi.dist
- python313Packages.nbdev
- python313Packages.nbdev.dist
- python314Packages.execnb
- python314Packages.execnb.dist
- python314Packages.fastcore
- python314Packages.fastcore.dist
- python314Packages.fastdownload
- python314Packages.fastdownload.dist
- python314Packages.fastgit
- python314Packages.fastgit.dist
- python314Packages.ghapi
- python314Packages.ghapi.dist
- python314Packages.nbdev
- python314Packages.nbdev.dist
