From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tree-sitter-grammars: fix build
Date: Wed, 27 May 2026 15:30:23 +0000
Message-ID: <524887.c4556021387@nixpkgs.nixlore.dev>
In-Reply-To: <524887@nixpkgs.nixlore.dev>
References: <524887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524887#issuecomment-4556021387
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524887`
Commit: [`0fb50782eaaeec68f82128faeb7a128a77b4370a`](https://github.com/NixOS/nixpkgs/commit/0fb50782eaaeec68f82128faeb7a128a77b4370a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0fb50782eaaeec68f82128faeb7a128a77b4370a..pull/524887/head))
Merge: [`04bfc5e8171f8929196f3f31275214929c36e6c0`](https://github.com/NixOS/nixpkgs/commit/04bfc5e8171f8929196f3f31275214929c36e6c0)

Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/26520385221

Download packages from cache:

- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-524887-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/cq6mdx3gjfv5i8g0khm7l6ks7rlxgi66-diffsitter-0.8.4 \
  /nix/store/mwph5famx893nvi32ygg0cg9m8qd6s59-python3.13-python-tree-sitter-agda-1.3.3 \
  /nix/store/3yx9dyx19vlkylq8mkp1irg3y387b0nc-python3.13-python-tree-sitter-agda-1.3.3-dist \
  /nix/store/6lqrxz7s61ms96sc0jfvhv2xfic86sfw-python3.13-python-tree-sitter-fstar-0+unstable20260314 \
  /nix/store/j973acgmkf7rmgsg6grkrq2zgc5zv0l8-python3.13-python-tree-sitter-fstar-0+unstable20260314-dist \
  /nix/store/r8b9ikrhpw6jp24kp4rsz6ivybdvsk8l-python3.13-python-tree-sitter-go-template-helm-0+unstable20260321 \
  /nix/store/yca4fjvjrk1dsb3y5qi68vl3cgbawhpm-python3.13-python-tree-sitter-go-template-helm-0+unstable20260321-dist \
  /nix/store/8i8rlk80q39lw4smg1hsmkcc5zjqizwm-python3.13-python-tree-sitter-gren-2.0.0+unstable20250503 \
  /nix/store/3zg7wr3zsj9zf79x7mli81f6xjv546zh-python3.13-python-tree-sitter-gren-2.0.0+unstable20250503-dist \
  /nix/store/bk0x55nn2y0057ah0g5yfjsl8x6dipcf-python3.13-python-tree-sitter-opam-0+unstable20260405 \
  /nix/store/vcaxgv3cnacxw0n70s3wwrdlj6bl2sch-python3.13-python-tree-sitter-opam-0+unstable20260405-dist \
  /nix/store/j67z6wwqqvcy3b285ayvd63hmvaqbm4x-python3.13-python-tree-sitter-quint-0+unstable20250409 \
  /nix/store/iadvg1n7p9hxjqmds9h7xmy43hh6wsz3-python3.13-python-tree-sitter-quint-0+unstable20250409-dist \
  /nix/store/kjxbg38x5zw0gaczsqwhr1gg9dccnkz0-python3.13-python-tree-sitter-strace-0+unstable20251221 \
  /nix/store/118xfrsj58wijl00skqwgvpx8z2lg7g6-python3.13-python-tree-sitter-strace-0+unstable20251221-dist \
  /nix/store/r74snv3cd7kbvbzii48q0v43a3n0i8wi-python3.13-python-tree-sitter-tact-1.6.0+unstable20250501 \
  /nix/store/qkk71sdjjiy143z7xdfncdv3xr3w7p8i-python3.13-python-tree-sitter-tact-1.6.0+unstable20250501-dist \
  /nix/store/x4d6mnajfjnxafdsn79v5s2z3pl8h1hm-python3.13-python-tree-sitter-vue-0.1.0 \
  /nix/store/m6328a4a48akx22mqkkwmbz4qhdw2hrk-python3.13-python-tree-sitter-vue-0.1.0-dist \
  /nix/store/s43d3m21zkdg8zfajwd5sibk3vf93pzx-python3.14-python-tree-sitter-agda-1.3.3 \
  /nix/store/v7sy751526g2h0asdn54c9prnagdpj7i-python3.14-python-tree-sitter-agda-1.3.3-dist \
  /nix/store/nr8w7fcfmpbwg33k0skdfdvihf66d1vz-python3.14-python-tree-sitter-fstar-0+unstable20260314 \
  /nix/store/sssn0s1r7gyw7sfdcvy2pac23zyr2vg6-python3.14-python-tree-sitter-fstar-0+unstable20260314-dist \
  /nix/store/b183qr04blzkdn5csqp1nzljdnps6n8m-python3.14-python-tree-sitter-go-template-helm-0+unstable20260321 \
  /nix/store/dx0kkv78d569mxxsynj15rwq81z7pg76-python3.14-python-tree-sitter-go-template-helm-0+unstable20260321-dist \
  /nix/store/alag9by27ld3m8hhpd72d46pmi13q409-python3.14-python-tree-sitter-gren-2.0.0+unstable20250503 \
  /nix/store/2grcc2ckc7zhxjx6fjzyzp8w5jg0irxy-python3.14-python-tree-sitter-gren-2.0.0+unstable20250503-dist \
  /nix/store/5g6dwp06k7kgsvblz19n3s95y2v9z522-python3.14-python-tree-sitter-opam-0+unstable20260405 \
  /nix/store/q3hl2h2193pmn4fi1jg1nx6bnqh7xdp4-python3.14-python-tree-sitter-opam-0+unstable20260405-dist \
  /nix/store/p33f84sh1bp6dsd5z380zp71hn2yk6wz-python3.14-python-tree-sitter-quint-0+unstable20250409 \
  /nix/store/pz2qaqp6z3530g49glwx8jxj5c2jmjn0-python3.14-python-tree-sitter-quint-0+unstable20250409-dist \
  /nix/store/lid4y72wvypr6br4kw5rfnn0mf4rbf2h-python3.14-python-tree-sitter-strace-0+unstable20251221 \
  /nix/store/48rqrvsr4ilz001z1zf1aw3pk7mr7vvw-python3.14-python-tree-sitter-strace-0+unstable20251221-dist \
  /nix/store/wzan637z65bsy8xgcnis78v2i11qrh5z-python3.14-python-tree-sitter-tact-1.6.0+unstable20250501 \
  /nix/store/2s8293p6f3k33b04g4cj63q0wxq4ywzi-python3.14-python-tree-sitter-tact-1.6.0+unstable20250501-dist \
  /nix/store/n1zqayfxmh572ha4bi02jbizpx9lpmn6-python3.14-python-tree-sitter-vue-0.1.0 \
  /nix/store/xkzk14nd5pqljv1mm67ls6sznhkab345-python3.14-python-tree-sitter-vue-0.1.0-dist \
  /nix/store/phlzlyy8bxii02jbnjqvq911rbmgaznn-tree-sitter-agda-1.3.3 \
  /nix/store/g2kamr29qm0zxkrqkdfsa029zsq1cfp2-tree-sitter-fstar-0-unstable-2026-03-14 \
  /nix/store/lr128nyqn91z25cgi49p4bv5m4k14xb0-tree-sitter-gren-2.0.0-unstable-2025-05-03 \
  /nix/store/qxhiwv1b2h8c9ga87429x0fyx08hnbcp-tree-sitter-opam-0-unstable-2026-04-05 \
  /nix/store/yx6l8y290w2g1h8w8dkfas2npmn65l9y-tree-sitter-quint-0-unstable-2025-04-09 \
  /nix/store/y289rmx8yrdx9w0lv36b2yvm22m6lap8-tree-sitter-strace-0-unstable-2025-12-21 \
  /nix/store/3ca9a4yad1ya2d6x400bp2l4hg7zf478-tree-sitter-tact-1.6.0-unstable-2025-05-01 \
  /nix/store/cr1wfx8frfpfi6gd9yhv497y4q5ky1mn-tree-sitter-vue-0.1.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-524887-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/vjakk3xmmzsnil2x3g4v9r8k470cfihs-diffsitter-0.8.4 \
  /nix/store/hvg3nf6ic6b3m8kca8xf26afy8isksvj-python3.13-python-tree-sitter-agda-1.3.3 \
  /nix/store/04ri9sav584xlcfng48dg81psrmy5jvy-python3.13-python-tree-sitter-agda-1.3.3-dist \
  /nix/store/gh9d0ppn5dya6yaqy28zw0y3aaz1vk64-python3.13-python-tree-sitter-fstar-0+unstable20260314 \
  /nix/store/hajp94xvvz4v9bxz18imhqxwidd5y9yc-python3.13-python-tree-sitter-fstar-0+unstable20260314-dist \
  /nix/store/x7g9psnajk3pzsl6idkjxs5nryvk93kc-python3.13-python-tree-sitter-go-template-helm-0+unstable20260321 \
  /nix/store/i1kr6g2rvgq336gr1y0dys5xjx70h3cr-python3.13-python-tree-sitter-go-template-helm-0+unstable20260321-dist \
  /nix/store/6vladl5qdgba1lkbigvw2jjqn5q0kqm8-python3.13-python-tree-sitter-gren-2.0.0+unstable20250503 \
  /nix/store/9jfsw7y0qslsy0nah0n36qq5a8n0sc3q-python3.13-python-tree-sitter-gren-2.0.0+unstable20250503-dist \
  /nix/store/6d9q3i2936spxy5h1iwb1ij13nlixayp-python3.13-python-tree-sitter-opam-0+unstable20260405 \
  /nix/store/lxpfavqd2rl5zdqpfgbdrpmphhj7ab72-python3.13-python-tree-sitter-opam-0+unstable20260405-dist \
  /nix/store/hx9vi6hmxk1i8cnrqils21wq57v8kr91-python3.13-python-tree-sitter-quint-0+unstable20250409 \
  /nix/store/yv22hhk0divnq0rph6krn1risq0k09kb-python3.13-python-tree-sitter-quint-0+unstable20250409-dist \
  /nix/store/d9kwh1jcv5ca90gdyc8dgyb2xckpsihb-python3.13-python-tree-sitter-strace-0+unstable20251221 \
  /nix/store/pxn2q5cxxxwbrh83vgd4qnszambxwphi-python3.13-python-tree-sitter-strace-0+unstable20251221-dist \
  /nix/store/rqj081v001x8rjcidqri626yfrnmxm8p-python3.13-python-tree-sitter-tact-1.6.0+unstable20250501 \
  /nix/store/rzydfp5ndcxzqh9q8m8mgv3njknfspvw-python3.13-python-tree-sitter-tact-1.6.0+unstable20250501-dist \
  /nix/store/x63f0lsshdssb4p858b421f5zqcxcm9n-python3.13-python-tree-sitter-vue-0.1.0 \
  /nix/store/0430mdhnnw3kvlxh1abhg5mpbnjik7ms-python3.13-python-tree-sitter-vue-0.1.0-dist \
  /nix/store/6i2ym739wfv6g8m9jjl0lqss0qnv2d5m-python3.14-python-tree-sitter-agda-1.3.3 \
  /nix/store/d40ykjqkqb0sqv35irk54cbxgwrqwynw-python3.14-python-tree-sitter-agda-1.3.3-dist \
  /nix/store/jxpc1lglrqy4nfz98acrzsl98nj1b60a-python3.14-python-tree-sitter-fstar-0+unstable20260314 \
  /nix/store/173cx2n1rcfs18j6bz4w45id5spgflrc-python3.14-python-tree-sitter-fstar-0+unstable20260314-dist \
  /nix/store/dpwd0lnxmjpi0fcs6kz8ifyds92binrp-python3.14-python-tree-sitter-go-template-helm-0+unstable20260321 \
  /nix/store/ddp2qkchhkbc4l47sv7svy713cz4xw4l-python3.14-python-tree-sitter-go-template-helm-0+unstable20260321-dist \
  /nix/store/8lpim9jdj79sr7h4dpyyyxr4i55g8zh7-python3.14-python-tree-sitter-gren-2.0.0+unstable20250503 \
  /nix/store/41vd8p0ap7520bb24nscgqwjg6pjxrkx-python3.14-python-tree-sitter-gren-2.0.0+unstable20250503-dist \
  /nix/store/ya4rfqlvmna96ighglxla3w1xw3hlxax-python3.14-python-tree-sitter-opam-0+unstable20260405 \
  /nix/store/pbqm7d2dffp6rinzwn2c8p066b58qj15-python3.14-python-tree-sitter-opam-0+unstable20260405-dist \
  /nix/store/8xz9jlnkibyq28kvwwxrggr4fcb96y57-python3.14-python-tree-sitter-quint-0+unstable20250409 \
  /nix/store/mxhbx9kcqygsax5qkzmgrns611p9djdp-python3.14-python-tree-sitter-quint-0+unstable20250409-dist \
  /nix/store/bqd98amzapva1z6ws16cfggx15mrg2fg-python3.14-python-tree-sitter-strace-0+unstable20251221 \
  /nix/store/a8s80rh4rj0qrnj899bbx7w66z1vd9j7-python3.14-python-tree-sitter-strace-0+unstable20251221-dist \
  /nix/store/47g5qk8k6s3563npb03vs4azy3qdqxd0-python3.14-python-tree-sitter-tact-1.6.0+unstable20250501 \
  /nix/store/yagg5k76bmh03fivswg11s9k1y0l8xn6-python3.14-python-tree-sitter-tact-1.6.0+unstable20250501-dist \
  /nix/store/vwswdpi708iprrd6yfmj4g558jdx67f8-python3.14-python-tree-sitter-vue-0.1.0 \
  /nix/store/5slf0zncqsv54m6z86bjlm09pxnlb4y6-python3.14-python-tree-sitter-vue-0.1.0-dist \
  /nix/store/qq3spnsa3j945h1x1m1qq87ryyrjb5lq-tree-sitter-agda-1.3.3 \
  /nix/store/p41fc7qwmy7w9vv3qwjdfvxqm8mp3jqv-tree-sitter-fstar-0-unstable-2026-03-14 \
  /nix/store/ccpjy4kaxvfc8j56kf3cbkhwshai4p01-tree-sitter-gren-2.0.0-unstable-2025-05-03 \
  /nix/store/1p7flh9ynrhv4iy31g7qfq53sizvgyii-tree-sitter-opam-0-unstable-2026-04-05 \
  /nix/store/sg3r3zx79wzfwv9d8bv6bx32zxdaq3ni-tree-sitter-quint-0-unstable-2025-04-09 \
  /nix/store/y01hs2sa81b6g2al90vpxjfbx2hj4npc-tree-sitter-strace-0-unstable-2025-12-21 \
  /nix/store/hv8dmbc51mnaq515kjx93pfp8c20jy1b-tree-sitter-tact-1.6.0-unstable-2025-05-01 \
  /nix/store/8vcb54wzhf722wsndr48phxdgw0c4p5c-tree-sitter-vue-0.1.0
```
---
### `x86_64-linux`

  :x: 3 packages failed to build:

- evil-helix
- helix
- steelix

  :white_check_mark: 27 packages built:

- diffsitter
- python313Packages.tree-sitter-grammars.tree-sitter-agda
- python313Packages.tree-sitter-grammars.tree-sitter-fstar
- python313Packages.tree-sitter-grammars.tree-sitter-go-template-helm
- python313Packages.tree-sitter-grammars.tree-sitter-gren
- python313Packages.tree-sitter-grammars.tree-sitter-opam
- python313Packages.tree-sitter-grammars.tree-sitter-quint
- python313Packages.tree-sitter-grammars.tree-sitter-strace
- python313Packages.tree-sitter-grammars.tree-sitter-tact
- python313Packages.tree-sitter-grammars.tree-sitter-vue
- python314Packages.tree-sitter-grammars.tree-sitter-agda
- python314Packages.tree-sitter-grammars.tree-sitter-fstar
- python314Packages.tree-sitter-grammars.tree-sitter-go-template-helm
- python314Packages.tree-sitter-grammars.tree-sitter-gren
- python314Packages.tree-sitter-grammars.tree-sitter-opam
- python314Packages.tree-sitter-grammars.tree-sitter-quint
- python314Packages.tree-sitter-grammars.tree-sitter-strace
- python314Packages.tree-sitter-grammars.tree-sitter-tact
- python314Packages.tree-sitter-grammars.tree-sitter-vue
- tree-sitter-grammars.tree-sitter-agda
- tree-sitter-grammars.tree-sitter-fstar
- tree-sitter-grammars.tree-sitter-gren
- tree-sitter-grammars.tree-sitter-opam
- tree-sitter-grammars.tree-sitter-quint
- tree-sitter-grammars.tree-sitter-strace
- tree-sitter-grammars.tree-sitter-tact
- tree-sitter-grammars.tree-sitter-vue

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- evil-helix
- helix
- steelix

  :white_check_mark: 27 packages built:

- diffsitter
- python313Packages.tree-sitter-grammars.tree-sitter-agda
- python313Packages.tree-sitter-grammars.tree-sitter-fstar
- python313Packages.tree-sitter-grammars.tree-sitter-go-template-helm
- python313Packages.tree-sitter-grammars.tree-sitter-gren
- python313Packages.tree-sitter-grammars.tree-sitter-opam
- python313Packages.tree-sitter-grammars.tree-sitter-quint
- python313Packages.tree-sitter-grammars.tree-sitter-strace
- python313Packages.tree-sitter-grammars.tree-sitter-tact
- python313Packages.tree-sitter-grammars.tree-sitter-vue
- python314Packages.tree-sitter-grammars.tree-sitter-agda
- python314Packages.tree-sitter-grammars.tree-sitter-fstar
- python314Packages.tree-sitter-grammars.tree-sitter-go-template-helm
- python314Packages.tree-sitter-grammars.tree-sitter-gren
- python314Packages.tree-sitter-grammars.tree-sitter-opam
- python314Packages.tree-sitter-grammars.tree-sitter-quint
- python314Packages.tree-sitter-grammars.tree-sitter-strace
- python314Packages.tree-sitter-grammars.tree-sitter-tact
- python314Packages.tree-sitter-grammars.tree-sitter-vue
- tree-sitter-grammars.tree-sitter-agda
- tree-sitter-grammars.tree-sitter-fstar
- tree-sitter-grammars.tree-sitter-gren
- tree-sitter-grammars.tree-sitter-opam
- tree-sitter-grammars.tree-sitter-quint
- tree-sitter-grammars.tree-sitter-strace
- tree-sitter-grammars.tree-sitter-tact
- tree-sitter-grammars.tree-sitter-vue

---
### `x86_64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- evil-helix
- helix
- steelix

  :white_check_mark: 27 packages built:

- diffsitter
- python313Packages.tree-sitter-grammars.tree-sitter-agda
- python313Packages.tree-sitter-grammars.tree-sitter-fstar
- python313Packages.tree-sitter-grammars.tree-sitter-go-template-helm
- python313Packages.tree-sitter-grammars.tree-sitter-gren
- python313Packages.tree-sitter-grammars.tree-sitter-opam
- python313Packages.tree-sitter-grammars.tree-sitter-quint
- python313Packages.tree-sitter-grammars.tree-sitter-strace
- python313Packages.tree-sitter-grammars.tree-sitter-tact
- python313Packages.tree-sitter-grammars.tree-sitter-vue
- python314Packages.tree-sitter-grammars.tree-sitter-agda
- python314Packages.tree-sitter-grammars.tree-sitter-fstar
- python314Packages.tree-sitter-grammars.tree-sitter-go-template-helm
- python314Packages.tree-sitter-grammars.tree-sitter-gren
- python314Packages.tree-sitter-grammars.tree-sitter-opam
- python314Packages.tree-sitter-grammars.tree-sitter-quint
- python314Packages.tree-sitter-grammars.tree-sitter-strace
- python314Packages.tree-sitter-grammars.tree-sitter-tact
- python314Packages.tree-sitter-grammars.tree-sitter-vue
- tree-sitter-grammars.tree-sitter-agda
- tree-sitter-grammars.tree-sitter-fstar
- tree-sitter-grammars.tree-sitter-gren
- tree-sitter-grammars.tree-sitter-opam
- tree-sitter-grammars.tree-sitter-quint
- tree-sitter-grammars.tree-sitter-strace
- tree-sitter-grammars.tree-sitter-tact
- tree-sitter-grammars.tree-sitter-vue

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- evil-helix
- helix
- steelix

  :white_check_mark: 27 packages built:

- diffsitter
- python313Packages.tree-sitter-grammars.tree-sitter-agda
- python313Packages.tree-sitter-grammars.tree-sitter-fstar
- python313Packages.tree-sitter-grammars.tree-sitter-go-template-helm
- python313Packages.tree-sitter-grammars.tree-sitter-gren
- python313Packages.tree-sitter-grammars.tree-sitter-opam
- python313Packages.tree-sitter-grammars.tree-sitter-quint
- python313Packages.tree-sitter-grammars.tree-sitter-strace
- python313Packages.tree-sitter-grammars.tree-sitter-tact
- python313Packages.tree-sitter-grammars.tree-sitter-vue
- python314Packages.tree-sitter-grammars.tree-sitter-agda
- python314Packages.tree-sitter-grammars.tree-sitter-fstar
- python314Packages.tree-sitter-grammars.tree-sitter-go-template-helm
- python314Packages.tree-sitter-grammars.tree-sitter-gren
- python314Packages.tree-sitter-grammars.tree-sitter-opam
- python314Packages.tree-sitter-grammars.tree-sitter-quint
- python314Packages.tree-sitter-grammars.tree-sitter-strace
- python314Packages.tree-sitter-grammars.tree-sitter-tact
- python314Packages.tree-sitter-grammars.tree-sitter-vue
- tree-sitter-grammars.tree-sitter-agda
- tree-sitter-grammars.tree-sitter-fstar
- tree-sitter-grammars.tree-sitter-gren
- tree-sitter-grammars.tree-sitter-opam
- tree-sitter-grammars.tree-sitter-quint
- tree-sitter-grammars.tree-sitter-strace
- tree-sitter-grammars.tree-sitter-tact
- tree-sitter-grammars.tree-sitter-vue
