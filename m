From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crystal.buildCrystalPackage: fix {pre,post}InstallCheck skips
Date: Fri, 05 Jun 2026 14:34:37 +0000
Message-ID: <528070.c4632686969@nixpkgs.nixlore.dev>
In-Reply-To: <528070@nixpkgs.nixlore.dev>
References: <528070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528070#issuecomment-4632686969
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#528070](https://github.com/NixOS/nixpkgs/pull/528070)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528070`
Commit: [`1287a2ae06ab8f149e1b943101e8a65f6be5afde`](https://github.com/NixOS/nixpkgs/commit/1287a2ae06ab8f149e1b943101e8a65f6be5afde) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1287a2ae06ab8f149e1b943101e8a65f6be5afde..pull/528070/head))
Merge: [`8d7b7ba95b40e1627871603d1007190f09838f6d`](https://github.com/NixOS/nixpkgs/commit/8d7b7ba95b40e1627871603d1007190f09838f6d)

Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/27000801208

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-528070-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/35r9w428zr1mzp5781zm24s3q2245zg6-ahk_x11-1.0.7 \
  /nix/store/2dkzsimlrdd853bxvmaiay586a9q6k2j-ameba-ls-0.1.0 \
  /nix/store/ayhdg12y4p9ixlqrbs7v782kzk58qzr5-ameba-1.6.4 \
  /nix/store/pm2b44hgymnq2754x6yiyk4fa7l41fap-amqpcat-1.1.0 \
  /nix/store/ay6c26hjxnybfkp5spmd295zikp29dz0-blahaj-2.2.0 \
  /nix/store/alzjzlhppmxs0y30lmzvqwcv39fs5ayz-Collision-3.14.0 \
  /nix/store/ihhivf56d9pa5zb34mw3hlm4viscn4c1-coverage-reporter-0.6.17 \
  /nix/store/29ilalsqz0ls55p7lqfskjxlkkxdf0gf-crystal2nix-0.3.1 \
  /nix/store/lmkdjpjjjlxn8ip7wmj31qqndnxnlp1p-crystalline-0.17.1 \
  /nix/store/m1rpznqfa90wg7rkb3ixzgrazj6lnvvq-gi-crystal-0.25.1 \
  /nix/store/829a0fzvlikx6a3zb5gny140fdppqkzb-icr-0.9.0 \
  /nix/store/yj93zvfshldaz5xn3r6x7bd49mb1vkgp-invidious-2.20260207.0 \
  /nix/store/c702wj88d4fswcxqh7q0gs4f29pz4ws2-kakoune.cr-0-unstable-2021-11-12 \
  /nix/store/xqql8im0szvaw4hb6969v3fb4ik6hasr-lucky-cli-1.4.1 \
  /nix/store/bb7czsg0d03589vpp0w1mq950akjfqr8-mint-0.28.1 \
  /nix/store/7j4k9z33ynvb4zl02ga8k1afkksm6s8m-oq-1.3.5 \
  /nix/store/wbsvms7ln75wqpzc8kic7vvv3z709q9g-rtfm-0.6.2 \
  /nix/store/y49nx4sraplfa7nd08wrr3qxk7nniv7q-shards-0.19.1 \
  /nix/store/allv2nvl2437lndyg3sp8fbvn2q7735f-thicket-0.1.6 \
  /nix/store/zxcg7qknysv4g4s1pdgp9wcgir2vvnlg-tmuxplugin-tmux-fingers-2.6.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-528070-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/w07iyqxvpj578fg98i2nzqqpsfx302pd-ahk_x11-1.0.7 \
  /nix/store/g6n7sqf6ml4y572q5gg1gdikfljnwapv-ameba-1.6.4 \
  /nix/store/5nr24d6qiwq44f19r1wl4kznbkbvaygg-ameba-ls-0.1.0 \
  /nix/store/ai2yc79060nnqydg2ps0b1m6vdni6hk6-amqpcat-1.1.0 \
  /nix/store/dvwj4gaagbfz0n36zya2v70ipkyc3s1r-blahaj-2.2.0 \
  /nix/store/b8m4h28drp6phkhkqzqz89kx8pxn856x-Collision-3.14.0 \
  /nix/store/y12mv8wybaf23m0770nljfm6qxjqhhrz-coverage-reporter-0.6.17 \
  /nix/store/4ijb5f826qzr6i20xl31xmxm5v55vwgl-crystal2nix-0.3.1 \
  /nix/store/qd8xvgmg227szrhnf5x8a7qyli96dj7i-crystalline-0.17.1 \
  /nix/store/m2f760bipw84rfak0d4ldympw5aqhqac-gi-crystal-0.25.1 \
  /nix/store/p5ic8zyayxqvkmdfwjqbnyv990nd875b-icr-0.9.0 \
  /nix/store/f2hbiapcilf2zbnxvyxjvykkk3zj6x60-invidious-2.20260207.0 \
  /nix/store/9i6qf77zp6rwb69dqhgbcjq68agi1gnb-kakoune.cr-0-unstable-2021-11-12 \
  /nix/store/jrkhv787la6js1yk5zanl0zi36wkh6rs-lucky-cli-1.4.1 \
  /nix/store/w8sd51p610flcgflxnpqvamy1akivzny-mint-0.28.1 \
  /nix/store/b983c58xfh1h2g9sfxbxyv2hp0227gzk-oq-1.3.5 \
  /nix/store/9ghxls4g3rfhizajp725i3s32gnbwjlw-rtfm-0.6.2 \
  /nix/store/56padcfcs75f0ac7c5iqc331lyn7xxj7-shards-0.19.1 \
  /nix/store/gi0szv2czc0wfmwd89ijcjasna8ql6kk-thicket-0.1.6 \
  /nix/store/b84968hzfdxppzdlbnv2wkqy17xi1mar-tmuxplugin-tmux-fingers-2.6.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-528070-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/r4w71xhz9qjjlx6fy1wvk16sfm70y850-ameba-ls-0.1.0 \
  /nix/store/8cgyrcglpsk7yyb0a3fggwf4a38kvvmx-ameba-1.6.4 \
  /nix/store/vgc0nj96jdc3qip846rxd3haqfh46vnn-amqpcat-1.1.0 \
  /nix/store/cpbl9dy8qg2zwwxz051ic9vlxgg4lk8s-blahaj-2.2.0 \
  /nix/store/mx9147w881xih8gz5bsagfvha7nk1m6p-coverage-reporter-0.6.17 \
  /nix/store/0l5sip1x1s8fq34avnpm02bmhy0qfp41-crystal2nix-0.3.1 \
  /nix/store/jryx53j3xf9cfdiqap3wlh5583194hbq-crystalline-0.17.1 \
  /nix/store/6nycaw4zphh230z8bic93bskz7crj8pv-gi-crystal-0.25.1 \
  /nix/store/vb08g6gr873i757g3iv8g5kga5a4fdrr-icr-0.9.0 \
  /nix/store/8yqqs1pabhfw1r2w8s1dzdwv4a744f42-invidious-2.20260207.0 \
  /nix/store/0jksdwmcb7ycisp91addn3hvmrrbcfl8-kakoune.cr-0-unstable-2021-11-12 \
  /nix/store/m3hjv2vz2k3n36k08d280nbyfki6n0am-lucky-cli-1.4.1 \
  /nix/store/v4a138wc624ydfmdr3ddjkm4bjgfqrrd-mint-0.28.1 \
  /nix/store/7x5qg33a38cnlmlfvyyzm6343plvap0s-oq-1.3.5 \
  /nix/store/rk62m1pm7szb8p8y4f0iyq9qn8myag6y-shards-0.19.1 \
  /nix/store/914mp00n64bc8n4zhskyad4hahxjw56a-thicket-0.1.6 \
  /nix/store/ql2gdmvayan3sy5qcbqw92ca8aczmlyy-tmuxplugin-tmux-fingers-2.6.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-528070-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/1bym1yfqp81n2kv5bsbs88l54pf0p5qx-ameba-1.6.4 \
  /nix/store/sqx272dbalsh9k6hnalrvl26j5283z1w-ameba-ls-0.1.0 \
  /nix/store/i15m09vcpy2hjdbbbcmlhvmjr113yvzq-amqpcat-1.1.0 \
  /nix/store/i5na6p768z6grg1d5dlr815ajgsgz6vx-blahaj-2.2.0 \
  /nix/store/s1ri1y7qksmmksr6m20mn0nhrwb4100m-coverage-reporter-0.6.17 \
  /nix/store/bp97jkykcda70h42wx8k8yzkq4c8w05j-crystal2nix-0.3.1 \
  /nix/store/nmz0gyqvczhj92ka08yxbs5kq4hyawa1-crystalline-0.17.1 \
  /nix/store/il824iwaf6r8d163cz0hhk864y7yg12x-gi-crystal-0.25.1 \
  /nix/store/nvq2ckvw1nrwmw95yms2r4p4h2rgkxhw-icr-0.9.0 \
  /nix/store/x5cai3sv4wbv73av8q3vafafaq8fspcc-invidious-2.20260207.0 \
  /nix/store/q1s16wdnbiazc6icabjgb82qh7rn2i78-kakoune.cr-0-unstable-2021-11-12 \
  /nix/store/l64gjswabggj62h1m46cxvrkcdkhzm9j-lucky-cli-1.4.1 \
  /nix/store/b6qbbxfd7biyfn45wci1y6mcqi0i36d2-mint-0.28.1 \
  /nix/store/7adc0ba5cbzvycywincxch42s2gcyxfw-oq-1.3.5 \
  /nix/store/jbr6maq1rd8pdh2pc54776admkkrmlzj-shards-0.19.1 \
  /nix/store/mddf2n3adv9x6x787ayxlmr8igv6dmmx-thicket-0.1.6 \
  /nix/store/kwqsw3rnx78agx52zmfm5ppnkg8b92g3-tmuxplugin-tmux-fingers-2.6.2
```
---
### `x86_64-linux`

  :white_check_mark: 20 packages built:

- ahk_x11
- ameba
- ameba-ls
- amqpcat
- blahaj
- collision
- coverage-reporter
- crystal2nix
- crystalline
- gi-crystal
- icr
- invidious
- kakoune-cr
- lucky-cli
- mint
- oq
- rtfm
- shards
- thicket
- tmuxPlugins.fingers

---
### `aarch64-linux`

  :white_check_mark: 20 packages built:

- ahk_x11
- ameba
- ameba-ls
- amqpcat
- blahaj
- collision
- coverage-reporter
- crystal2nix
- crystalline
- gi-crystal
- icr
- invidious
- kakoune-cr
- lucky-cli
- mint
- oq
- rtfm
- shards
- thicket
- tmuxPlugins.fingers

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 17 packages built:

- ameba
- ameba-ls
- amqpcat
- blahaj
- coverage-reporter
- crystal2nix
- crystalline
- gi-crystal
- icr
- invidious
- kakoune-cr
- lucky-cli
- mint
- oq
- shards
- thicket
- tmuxPlugins.fingers

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 17 packages built:

- ameba
- ameba-ls
- amqpcat
- blahaj
- coverage-reporter
- crystal2nix
- crystalline
- gi-crystal
- icr
- invidious
- kakoune-cr
- lucky-cli
- mint
- oq
- shards
- thicket
- tmuxPlugins.fingers
