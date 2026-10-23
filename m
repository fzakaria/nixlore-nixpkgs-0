From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.docling-core: 2.90.0 -> 2.92.0
Date: Fri, 23 Oct 2026 14:31:30 +0000
Message-ID: <551109.c6367301646@nixpkgs.nixlore.dev>
In-Reply-To: <551109@nixpkgs.nixlore.dev>
References: <551109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551109#issuecomment-6367301646
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 551109`
Commit: [`e3a9b824fe2878874bc57f3c06ec66ba70117e0c`](https://github.com/NixOS/nixpkgs/commit/e3a9b824fe2878874bc57f3c06ec66ba70117e0c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e3a9b824fe2878874bc57f3c06ec66ba70117e0c..pull/551109/head))
Merge: [`29b81211e6d6124e04a76fe18378b92a6eb0c26c`](https://github.com/NixOS/nixpkgs/commit/29b81211e6d6124e04a76fe18378b92a6eb0c26c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39954546403/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ax7q0scypmg84glwbnhpbj185r0rrqrg-python3.14-llama-index-node-parser-docling-0.4.2 \
  /nix/store/rb87az0nh38rcchf9vyl0dlxbfk14syf-python3.13-docling-parse-7.8.1-dist \
  /nix/store/f7pxv6p1zcvrmjx79854zylw1m5wifdm-python3.13-llama-index-node-parser-docling-0.4.2 \
  /nix/store/vbwa0w2sbmskihlvfl7fmddgl4y4kvmc-python3.13-docling-ibm-models-3.14.0 \
  /nix/store/vgkwsy4ll0g2wbc2s1nn08yq8iz9qnzq-python3.14-docling-core-2.92.0-dist \
  /nix/store/7whcgbj5c00awqnl0v7smdq6x3ahwzy4-python3.14-docling-core-2.92.0 \
  /nix/store/xv1z1x1i0nv3hfvbyxd6chp2n1pdyn6x-python3.14-llama-index-node-parser-docling-0.4.2-dist \
  /nix/store/33klikql8w7mdml4403zcz1lzmygpwj0-python3.13-deepsearch-toolkit-2.0.1-dist \
  /nix/store/40z0gkffr4w0949qmz8g5kf2a5c6pyay-python3.14-docling-ibm-models-3.14.0-dist \
  /nix/store/r87wp4b9qd5j0pdbdhg9rd9w2qf1y5d2-python3.13-docling-ibm-models-3.14.0-dist \
  /nix/store/32qgr1q9z1gwqjp5xp2nzvadrrhgn4y0-python3.13-docling-core-2.92.0 \
  /nix/store/mgla6xknqsjvgbpy5wxxsqawkk83f8c4-python3.13-docling-parse-7.8.1 \
  /nix/store/jfd6cgsagr85asx2xhapza19xpj3b6yi-python3.14-docling-ibm-models-3.14.0 \
  /nix/store/r1gim7g6ary21jpb4q3wknw59jhs8mwc-python3.13-docling-core-2.92.0-dist \
  /nix/store/5rxazw8a2gwh4gwff90wxlb365gy83pz-python3.13-llama-index-node-parser-docling-0.4.2-dist \
  /nix/store/zwmyvydlwz6k44ys0g0z6zc7559l4s28-python3.14-deepsearch-toolkit-2.0.1 \
  /nix/store/yxr2q89bf52idzk5pil8fs1q1ny5jdkd-python3.14-docling-parse-7.8.1 \
  /nix/store/5v60sdydq2zxj59y70hl3zz9n4sn29ff-python3.13-deepsearch-toolkit-2.0.1 \
  /nix/store/ay34qnr4q7d3jlsgk1496amy2jmb4xbc-python3.14-docling-parse-7.8.1-dist \
  /nix/store/bpmb84wyiarn11s2igfghn8k8r2cvqvv-python3.14-deepsearch-toolkit-2.0.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7cfcaynqs7zz1i74gr5fc9plaawr1j3s-python3.14-docling-parse-7.8.1 \
  /nix/store/2z19p4m2by1qgc5wv57f8v5n5lkz3vdk-python3.13-deepsearch-toolkit-2.0.1-dist \
  /nix/store/crkrsbmjlxfip2102apk7sjmxyyhzlws-python3.14-docling-ibm-models-3.14.0 \
  /nix/store/9ylwirjsphq93zypbgw47z6a445xp24a-python3.13-deepsearch-toolkit-2.0.1 \
  /nix/store/94rwm9pkvrl0k18m48wqy4mlvphnrj7v-python3.13-docling-parse-7.8.1 \
  /nix/store/lfkc5jp9ilm2n8b54djh87n361z7c592-python3.13-llama-index-node-parser-docling-0.4.2-dist \
  /nix/store/ylydns5yy1xdm146wfiq34cfyki9hpw7-python3.14-docling-ibm-models-3.14.0-dist \
  /nix/store/8ci24w2r4dmzlzsw0vv0hjvyf3agya0m-python3.14-docling-core-2.92.0-dist \
  /nix/store/8cd0ilvwrr8gxi5a59lxzi7fa1lk8icn-python3.13-docling-parse-7.8.1-dist \
  /nix/store/dqk2q7ll28yxixsr1zq9xyjjfk303yqq-python3.13-docling-core-2.92.0 \
  /nix/store/c9j01p6f3dha5a3xrfqvbn38z3ddif3b-python3.14-llama-index-node-parser-docling-0.4.2-dist \
  /nix/store/164hdhjk5rb7wdharln8597k5b9jh52p-python3.14-deepsearch-toolkit-2.0.1 \
  /nix/store/s31mlb7w8ypjif2plqgpwp5057gp64iq-python3.14-llama-index-node-parser-docling-0.4.2 \
  /nix/store/ql5r79v49265qgb5fg3sw0j8zjqbsnyg-python3.13-docling-ibm-models-3.14.0-dist \
  /nix/store/dr49zc1mxqsjck4xba8wk42x170ddfzs-python3.13-docling-ibm-models-3.14.0 \
  /nix/store/nnxkxldi1bla620ji9p4ia1v86zybwzf-python3.13-docling-core-2.92.0-dist \
  /nix/store/s8sxcz9qw2hx99dwky7w189wxghrrbhc-python3.14-deepsearch-toolkit-2.0.1-dist \
  /nix/store/kawh5fgn0vdxi4x9jfs5lgv16gd1gap5-python3.14-docling-core-2.92.0 \
  /nix/store/clqdphm2lv6g4p929v0d7y00vdlhmkpp-python3.13-llama-index-node-parser-docling-0.4.2 \
  /nix/store/wgyj8gcj621y550igw596ffpp8l322d1-python3.14-docling-parse-7.8.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/78jvgdwy2d8zs8f8mdrl701sdk2nxwnl-python3.14-docling-parse-7.8.1 \
  /nix/store/xp2fp3g4q2w9c1p1pkb6vd5gigicfmp9-python3.13-docling-parse-7.8.1 \
  /nix/store/dh5whxzrq73byj2rqhxl0w0yfdwi520s-python3.13-llama-index-node-parser-docling-0.4.2 \
  /nix/store/550wvgrz3ckz9k259k4vf0jd7q9gxmqa-python3.13-llama-index-node-parser-docling-0.4.2-dist \
  /nix/store/88kgacamqz0fc6lams47k3wryngjiqnj-python3.13-docling-core-2.92.0 \
  /nix/store/fp4rvlfs48r5arh5x6q9bqc6myk81lgf-python3.14-docling-core-2.92.0-dist \
  /nix/store/2vh0gkyzai80pglvr076pk1rzq92i2pj-python3.13-docling-ibm-models-3.14.0 \
  /nix/store/r3bg4scaj1a25107qi329i184yaawp7d-python3.14-docling-ibm-models-3.14.0 \
  /nix/store/rjbrz2d2bg3858x90zrxqvcpmf2287xk-python3.13-docling-core-2.92.0-dist \
  /nix/store/b6ibcl2rg90m8qgmydljcm6fzwyxv816-python3.14-llama-index-node-parser-docling-0.4.2 \
  /nix/store/plmld84a53f19fpfjcqc8nhw27i92krm-python3.14-docling-parse-7.8.1-dist \
  /nix/store/p1f8wjka7ghd1hk03gm0albx0dqqdaqb-python3.14-deepsearch-toolkit-2.0.1-dist \
  /nix/store/gy4lglyhzbkmw9vna27qqmrkfkz2d3n8-python3.14-docling-ibm-models-3.14.0-dist \
  /nix/store/gp2cfw1b7cz87d66mm7fycw0293x6byh-python3.14-deepsearch-toolkit-2.0.1 \
  /nix/store/l59w6m9z5d6js3qi7kyghah0nsqmhrjj-python3.14-llama-index-node-parser-docling-0.4.2-dist \
  /nix/store/7djkymdx6lfb8giq4ad28faa1zbqkxmq-python3.13-docling-parse-7.8.1-dist \
  /nix/store/l8bish9ki4167ljlvpr71nk8ww95ls79-python3.13-deepsearch-toolkit-2.0.1 \
  /nix/store/ci4y5a2hwmwynyp0fxdsmyx3x396nlcf-python3.13-docling-ibm-models-3.14.0-dist \
  /nix/store/xl2r6mxlz76l55l8xqx5qbvzx0lfnnkr-python3.13-deepsearch-toolkit-2.0.1-dist \
  /nix/store/ybfq9l2jqkfngqggm7ygq9al4knga2y3-python3.14-docling-core-2.92.0
```
---
### `x86_64-linux`

  :x: 14 packages failed to build:

- python313Packages.docling
- docling-serve
- docling
- python313Packages.docling-mcp
- python313Packages.docling-slim
- python313Packages.docling-jobkit
- python313Packages.docling-serve
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-serve
- python314Packages.docling-slim
- python313Packages.llama-index-readers-docling
- python314Packages.llama-index-readers-docling

  :white_check_mark: 10 packages built:

- python313Packages.deepsearch-toolkit
- python313Packages.docling-core
- python313Packages.docling-ibm-models
- python313Packages.docling-parse
- python314Packages.deepsearch-toolkit
- python314Packages.docling-core
- python314Packages.docling-ibm-models
- python314Packages.docling-parse
- python313Packages.llama-index-node-parser-docling
- python314Packages.llama-index-node-parser-docling

---
### `aarch64-linux`

  :x: 14 packages failed to build:

- docling
- python313Packages.docling
- docling-serve
- python313Packages.docling-mcp
- python313Packages.docling-slim
- python313Packages.docling-jobkit
- python313Packages.docling-serve
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-serve
- python314Packages.docling-slim
- python313Packages.llama-index-readers-docling
- python314Packages.llama-index-readers-docling

  :white_check_mark: 10 packages built:

- python313Packages.deepsearch-toolkit
- python313Packages.docling-ibm-models
- python313Packages.docling-core
- python313Packages.docling-parse
- python314Packages.deepsearch-toolkit
- python314Packages.docling-core
- python314Packages.docling-ibm-models
- python314Packages.docling-parse
- python314Packages.llama-index-node-parser-docling
- python313Packages.llama-index-node-parser-docling

---
### `aarch64-darwin` (sandbox = true)

  :x: 11 packages failed to build:

- docling
- python313Packages.docling
- python313Packages.docling-jobkit
- python313Packages.docling-mcp
- python313Packages.docling-slim
- python313Packages.llama-index-readers-docling
- python314Packages.docling
- python314Packages.docling-jobkit
- python314Packages.docling-mcp
- python314Packages.docling-slim
- python314Packages.llama-index-readers-docling

  :white_check_mark: 10 packages built:

- python313Packages.deepsearch-toolkit
- python313Packages.docling-core
- python313Packages.docling-ibm-models
- python313Packages.docling-parse
- python313Packages.llama-index-node-parser-docling
- python314Packages.deepsearch-toolkit
- python314Packages.docling-core
- python314Packages.docling-ibm-models
- python314Packages.docling-parse
- python314Packages.llama-index-node-parser-docling
