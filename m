From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tree-sitter-grammars: fix build
Date: Wed, 27 May 2026 16:35:44 +0000
Message-ID: <524887.c4556556742@nixpkgs.nixlore.dev>
In-Reply-To: <524887@nixpkgs.nixlore.dev>
References: <524887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524887#issuecomment-4556556742
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524887`
Commit: [`3707abfbe3a2f2a76ee213e26dda3e69ffa38d19`](https://github.com/NixOS/nixpkgs/commit/3707abfbe3a2f2a76ee213e26dda3e69ffa38d19) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3707abfbe3a2f2a76ee213e26dda3e69ffa38d19..pull/524887/head))
Merge: [`a567f20b8786234fbd6d127df157fec73282477a`](https://github.com/NixOS/nixpkgs/commit/a567f20b8786234fbd6d127df157fec73282477a)

Logs: https://github.com/stepbrobd/nixpkgs-review-gha/actions/runs/26522067380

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
  /nix/store/fhw3x0plniy0ikjnz1hiilfc4f481n3p-evil-helix-20250915 \
  /nix/store/r2bd812ixl3mpplllcn80lpwvf5brvpg-helix-25.07.1 \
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
  /nix/store/l1mfv3xf32yzg5wwqgr1n294k16qdyxc-steelix-0-unstable-2026-05-09 \
  /nix/store/phlzlyy8bxii02jbnjqvq911rbmgaznn-tree-sitter-agda-1.3.3 \
  /nix/store/g2kamr29qm0zxkrqkdfsa029zsq1cfp2-tree-sitter-fstar-0-unstable-2026-03-14 \
  /nix/store/lr128nyqn91z25cgi49p4bv5m4k14xb0-tree-sitter-gren-2.0.0-unstable-2025-05-03 \
  /nix/store/qxhiwv1b2h8c9ga87429x0fyx08hnbcp-tree-sitter-opam-0-unstable-2026-04-05 \
  /nix/store/yx6l8y290w2g1h8w8dkfas2npmn65l9y-tree-sitter-quint-0-unstable-2025-04-09 \
  /nix/store/y289rmx8yrdx9w0lv36b2yvm22m6lap8-tree-sitter-strace-0-unstable-2025-12-21 \
  /nix/store/3ca9a4yad1ya2d6x400bp2l4hg7zf478-tree-sitter-tact-1.6.0-unstable-2025-05-01 \
  /nix/store/cr1wfx8frfpfi6gd9yhv497y4q5ky1mn-tree-sitter-vue-0.1.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-524887-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cache.ysun.co/public' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  public:Y9EARSt+KLUY1JrY4X8XWmzs6uD+Zh2hRqN9eCUg55U=
  ' \
  /nix/store/qc7b3v59qbfbxshyvxdyyyg5krq3s93m-diffsitter-0.8.4 \
  /nix/store/qzgwyalr68818kzrdmmmqryzqqzm0934-evil-helix-20250915 \
  /nix/store/agmbsxqjh3izxnsvp9cfyyirns0xqnd0-helix-25.07.1 \
  /nix/store/63sas8wk1zw9fzblx6abs0pspxhgpkif-python3.13-python-tree-sitter-agda-1.3.3 \
  /nix/store/7xh8llfvizqnvs1w781p34vi2q6nisri-python3.13-python-tree-sitter-agda-1.3.3-dist \
  /nix/store/lfwfv92w5ss650akgx13jqniaxy4d9cg-python3.13-python-tree-sitter-fstar-0+unstable20260314 \
  /nix/store/1x7c68krivszfl343y245xjir889bm8a-python3.13-python-tree-sitter-fstar-0+unstable20260314-dist \
  /nix/store/h8212j3l5kx7n7n48f1y7xfclg5n3knq-python3.13-python-tree-sitter-go-template-helm-0+unstable20260321 \
  /nix/store/das9i6nc5vwsydl97nc1hzmrxnn30fa7-python3.13-python-tree-sitter-go-template-helm-0+unstable20260321-dist \
  /nix/store/744p0xknrfwjdxif0lnmdmvr6agyjsx7-python3.13-python-tree-sitter-gren-2.0.0+unstable20250503 \
  /nix/store/b4cfaxfivqwhav6jkfkvl7vb9psg76k4-python3.13-python-tree-sitter-gren-2.0.0+unstable20250503-dist \
  /nix/store/xsv5pzkzascmd97p7m2pq3ca2w14pknr-python3.13-python-tree-sitter-opam-0+unstable20260405 \
  /nix/store/vyrqbny7327i8kfcypq65fsq2advzjm6-python3.13-python-tree-sitter-opam-0+unstable20260405-dist \
  /nix/store/brcwa9n10ba6ppf72mkg0h361bzwqzdn-python3.13-python-tree-sitter-quint-0+unstable20250409 \
  /nix/store/ddrksp5cm1n0lszy39rp9gcgrqkb45pp-python3.13-python-tree-sitter-quint-0+unstable20250409-dist \
  /nix/store/rkhcyaisnwhxarfrx1cxg189wjgz9q9y-python3.13-python-tree-sitter-strace-0+unstable20251221 \
  /nix/store/mvrv085q2738cydzccv0kwqnx843387c-python3.13-python-tree-sitter-strace-0+unstable20251221-dist \
  /nix/store/am64zwj7rn2c223y15816qzzlznb4bi3-python3.13-python-tree-sitter-tact-1.6.0+unstable20250501 \
  /nix/store/3x1zdba8ky3b2kvzz35ab9jf33w347k9-python3.13-python-tree-sitter-tact-1.6.0+unstable20250501-dist \
  /nix/store/y9yvg4kz512zgx2hlpf9h28h05fpyjwm-python3.13-python-tree-sitter-vue-0.1.0 \
  /nix/store/0vpk9p5f7l29pviqyi57y03zzmny83gj-python3.13-python-tree-sitter-vue-0.1.0-dist \
  /nix/store/4zhwl0zm7bfbicii1ygci2n26y5f6fmh-python3.14-python-tree-sitter-agda-1.3.3 \
  /nix/store/nca8svvv8yv2aiqapxkz7ryf6i0a6yfk-python3.14-python-tree-sitter-agda-1.3.3-dist \
  /nix/store/hvpxj2n5q98nj0lqwkghjd0jfbymh023-python3.14-python-tree-sitter-fstar-0+unstable20260314 \
  /nix/store/3pj015b8cr1mksarnl1qz1vzar5jl68a-python3.14-python-tree-sitter-fstar-0+unstable20260314-dist \
  /nix/store/m99d0pnbag3hlg8ci5nfsjghmdilvr6i-python3.14-python-tree-sitter-go-template-helm-0+unstable20260321 \
  /nix/store/9r7warbj2mgx6ml1dvf0y26v1qag1vwh-python3.14-python-tree-sitter-go-template-helm-0+unstable20260321-dist \
  /nix/store/ic5ypsiy53j5f3az5vck43gmxx5nbgdg-python3.14-python-tree-sitter-gren-2.0.0+unstable20250503 \
  /nix/store/vy3622kzzxzna1qz8a8xakb5mk32bdw4-python3.14-python-tree-sitter-gren-2.0.0+unstable20250503-dist \
  /nix/store/6f6rdn4anzhkpmw3wvs8wvdqaw7iy3db-python3.14-python-tree-sitter-opam-0+unstable20260405 \
  /nix/store/593b615cgdkszggi16m5i4gq20jpls93-python3.14-python-tree-sitter-opam-0+unstable20260405-dist \
  /nix/store/pyc32bc853fgvzgrpl2nhif3d82avv6m-python3.14-python-tree-sitter-quint-0+unstable20250409 \
  /nix/store/9zp6fs5gn8si8g6k0yxw10516dh8rafv-python3.14-python-tree-sitter-quint-0+unstable20250409-dist \
  /nix/store/mkz1vkzf07p1hjrmf4gfgbq143x7b4yr-python3.14-python-tree-sitter-strace-0+unstable20251221 \
  /nix/store/f4wfai653nxhas0jpkqv72mikm53icvn-python3.14-python-tree-sitter-strace-0+unstable20251221-dist \
  /nix/store/wmgyszbsg5y4sw0s6yjfjd1s5bvvlhh9-python3.14-python-tree-sitter-tact-1.6.0+unstable20250501 \
  /nix/store/378r07z0qfrgs3fvlabhjwn9lg8s4afc-python3.14-python-tree-sitter-tact-1.6.0+unstable20250501-dist \
  /nix/store/gi2mxah3k6bbf4wxx70blli48wc874hy-python3.14-python-tree-sitter-vue-0.1.0 \
  /nix/store/mk5dzhh2hgkm4bsvkwpzrhqar1s2r4wf-python3.14-python-tree-sitter-vue-0.1.0-dist \
  /nix/store/askf8dr0iw0n1nkf4drcmnq61gan8anp-steelix-0-unstable-2026-05-09 \
  /nix/store/mgn5iz12wp78bdmwa23fqma3m6cpxvv8-tree-sitter-agda-1.3.3 \
  /nix/store/vms72k7gs2m6syqlb7r07chj3h96nilc-tree-sitter-fstar-0-unstable-2026-03-14 \
  /nix/store/vib8zz8hl2l7nzg8ddiqr3bhgqlmdy0i-tree-sitter-gren-2.0.0-unstable-2025-05-03 \
  /nix/store/c6csl62kjvbyklwpvc347bh1xiqcs55n-tree-sitter-opam-0-unstable-2026-04-05 \
  /nix/store/kz7cji41f1xf3x4zgjybxajy4iqass1m-tree-sitter-quint-0-unstable-2025-04-09 \
  /nix/store/0z8dy0d1pb2v9hwapp4g9m80c6xshhbd-tree-sitter-strace-0-unstable-2025-12-21 \
  /nix/store/7f5a0ix82yx6qgzpjgaghdy2sq1awfsa-tree-sitter-tact-1.6.0-unstable-2025-05-01 \
  /nix/store/b38agsggdnzk10lg5ba77yn7qs854wsc-tree-sitter-vue-0.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 30 packages built:

- diffsitter
- evil-helix
- helix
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
- steelix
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

  :white_check_mark: 30 packages built:

- diffsitter
- evil-helix
- helix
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
- steelix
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

  :white_check_mark: 30 packages built:

- diffsitter
- evil-helix
- helix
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
- steelix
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

  :white_check_mark: 30 packages built:

- diffsitter
- evil-helix
- helix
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
- steelix
- tree-sitter-grammars.tree-sitter-agda
- tree-sitter-grammars.tree-sitter-fstar
- tree-sitter-grammars.tree-sitter-gren
- tree-sitter-grammars.tree-sitter-opam
- tree-sitter-grammars.tree-sitter-quint
- tree-sitter-grammars.tree-sitter-strace
- tree-sitter-grammars.tree-sitter-tact
- tree-sitter-grammars.tree-sitter-vue
