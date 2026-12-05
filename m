From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cyclopts: 5.6.0 -> 5.7.3
Date: Sat, 05 Dec 2026 12:32:27 +0000
Message-ID: <597849.c7438025337@nixpkgs.nixlore.dev>
In-Reply-To: <597849@nixpkgs.nixlore.dev>
References: <597849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597849#issuecomment-7438025337
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 597849`
Commit: [`b19bf3056b691353446be685deab7115deb827db`](https://github.com/NixOS/nixpkgs/commit/b19bf3056b691353446be685deab7115deb827db) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b19bf3056b691353446be685deab7115deb827db..pull/597849/head))
Merge: [`686147d134353d967445b8111991bb05f09884e7`](https://github.com/NixOS/nixpkgs/commit/686147d134353d967445b8111991bb05f09884e7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/47516115599/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lq6lsdn8720jwxsfhb4pmzq7ijqxq48c-past-time-0.4.0 \
  /nix/store/5ff409ncqqy7gilxkjg1z9s7amspn3l1-python3.13-connect-box3-0.2.2 \
  /nix/store/8lza3q02gh95gykbh1x2fj8r6yb676yl-python3.13-pyvista-0.49.3 \
  /nix/store/5d3m0827kzjlbspscj55yjmsgqqjmg4z-hindsight-api-slim-1.3.0 \
  /nix/store/zbffalv1zxh6yal617xxwwxp84yijcga-python3.13-emerge-3.0.8 \
  /nix/store/ks6m54abd3fp0l9f3ajxgnmqwy2lz7z3-hindsight-api-slim-1.3.0-dist \
  /nix/store/ihi8a1vwxbvkf9awydp094zagx8xw47n-python3.14-pykrige-1.7.3-dist \
  /nix/store/pbkgxf1mp28pljjkh73i03agxw5z0v05-python3.14-fast-simplification-0.1.13 \
  /nix/store/rggpp69ygnpsgdrp3vbxwxp42chibavh-python3.14-emerge-3.0.8 \
  /nix/store/a4myz86jd64adq4va8z079020rfx11ci-python3.13-cyclopts-5.7.3 \
  /nix/store/gqihqxp9hbb4qrry595ixgs4jn293g7p-python3.13-emmiai-noether-2026.4.0-dist \
  /nix/store/wz6glzyhx163bmr9rxs41kdxg5d8xs1p-powerview-2026.2.1-dist \
  /nix/store/r71qcfyc29a8ypw3hfg4y5d67m558pif-python3.14-connect-box3-0.2.2-dist \
  /nix/store/rpphb11hfd8bdhxjv3avhvskni6h8sdm-python3.14-gstools-1.7.0-dist \
  /nix/store/skqgmvc1f4yfk41iqb1xbs41i1z9z5sj-python3.14-pyvista-0.49.3 \
  /nix/store/rga7anp0naa33xfg389yr53cd1c2vlga-mcp-nixos-3.0.2-dist \
  /nix/store/13pnr0bghnrnzspzvgs80v87qbmjrwk9-ark-pixel-font-2025.08.24 \
  /nix/store/98mbivq9cjds4zcai9br3xg6fwnd54ax-python3.13-prefect-3.9.5-dist \
  /nix/store/cp6gdbb8l09qvb00swmywkw6nmgd9nyi-pdf-mcp-1.21.0-dist \
  /nix/store/lm1ylcn1r9affawpvy64mh7c1lfgmfmr-python3.14-emsutil-1.1.6-dist \
  /nix/store/8vc0wrz91a4ch6vb77w8314ibm9piaf7-python3.14-connect-box3-0.2.2 \
  /nix/store/5i7gg5hc6jb38702x048b9xv6s55hhzg-python3.14-emmiai-noether-2026.4.0 \
  /nix/store/d8hd0nj6xdgwld59g92c3r1kl6b0gll4-python3.13-pyvista-0.49.3-dist \
  /nix/store/kddgbwih9fh4mvs3d1kgjpq9xysd96vg-python3.13-emmiai-noether-2026.4.0 \
  /nix/store/7gwah67bzmd6a6f5v8vz8i38nzzig469-python3.14-prefect-3.9.5-dist \
  /nix/store/lq1p2k13dfc4r0483cxh1wymdql92gcg-ghcherry-1.6.0 \
  /nix/store/jkk170g5fljnn65981m238lr4173l2z1-python3.14-emerge-3.0.8-dist \
  /nix/store/s1w3myibixhd93lbma7zxfqmalg9fj9a-ghcherry-1.6.0-dist \
  /nix/store/1c5k5xjxhdkg968w5xzvf651lfggkaw6-python3.13-fast-simplification-0.1.13 \
  /nix/store/219lnlbzp078vgj6hyzv4b9fxd7hkyf4-python3.14-prefect-3.9.5-dist \
  /nix/store/27jyj5fd7c5vfcix0ah1qj054l4rz204-python3.13-gstools-1.7.0-dist \
  /nix/store/c3xkgkh891qdab6mxd147jl0j776a55r-mcp-nixos-3.0.2 \
  /nix/store/dzvfmvxq0xyvb4c4qxn2k9q9i69h6fwq-python3.14-prefect-3.9.5 \
  /nix/store/wjnknj893wpr28lvi9p39h3wblx8mmm3-python3.14-pyvista-0.49.3-dist \
  /nix/store/hgql2p95wvbf7z87sr0dfg905sbc6w06-python3.14-emsutil-1.1.6 \
  /nix/store/k2ar3d506v1ra3liija8bsmfynw3md64-python3.14-gstools-1.7.0 \
  /nix/store/qnqjaaavkcwsa070d5ajwddh1x04j59s-python3.14-fast-simplification-0.1.13-dist \
  /nix/store/gcpgglz8zhajsybll3f1gxmr6f0r9nxy-mcp-clickhouse-0.6.0-dist \
  /nix/store/nmc5bpx5442hzfr3pf19ib58qd5zarvi-python3.13-emsutil-1.1.6-dist \
  /nix/store/f8gbzkbv1xkb8l5s5r0nml6f5lkkia3w-python3.14-connect-box3-0.2.2-dist \
  /nix/store/xh6ajj7wa3j89v59pvkvkzqxff0drci9-python3.14-prefect-3.9.5 \
  /nix/store/cwa9ix3adzi534inwrga13l3z48a32cv-python3.14-pykrige-1.7.3 \
  /nix/store/bsf7ygyy9llh9d2y0a00mj4xgmhi17ag-powerview-2026.2.1 \
  /nix/store/hyqwf9f9ragwccqg79cm1xqgllm03xfx-bambuddy-1.3.2 \
  /nix/store/yx78cjhszzi5h0kxxpi1hfkd91v6b1qd-python3.13-connect-box3-0.2.2-dist \
  /nix/store/rjdgjw4j3irqxqdlcs03siz0wwjkl3zm-python3.14-connect-box3-0.2.2 \
  /nix/store/z716p2jvpa76cdqsniwmcf05jg4pwnp7-python3.13-fast-simplification-0.1.13-dist \
  /nix/store/cvccsf7gfyzvgwkxcxar3rrivwdy9dfb-past-time-0.4.0-dist \
  /nix/store/zvhc6bsq9gf7yq841sk0q882z6x31flh-python3.13-prefect-3.9.5 \
  /nix/store/10hfdj6bzv7v50qdibxfk09cvimn7l5z-pdf-mcp-1.21.0 \
  /nix/store/iz4g2lf2bv1hfn56jbvh3qnyhk2s03cl-mcp-clickhouse-0.6.0 \
  /nix/store/6n0s52bk6nrp9wjms0rrdfyxm3836dqa-python3.13-pykrige-1.7.3-dist \
  /nix/store/sskgfcmmq9acs4sjxar1787lhl5ykp05-python3.14-cyclopts-5.7.3-dist \
  /nix/store/7h9l78qm65rsm711lgf5jwrc1qihxrpb-python3.13-emsutil-1.1.6 \
  /nix/store/0hd947qh3hqsdq3gvqf7nnhkrjv9csgh-python3.14-cyclopts-5.7.3 \
  /nix/store/myyym2yc62gi4i4v8mlrh07s2irkxx74-python3.14-emmiai-noether-2026.4.0-dist \
  /nix/store/bq7hzys0qsvvvgvxz81qkaf8n7mmnnf7-python3.13-gstools-1.7.0 \
  /nix/store/nji31nw2wfc4pqbsinj3zzaw9cxgv9p1-python3.13-cyclopts-5.7.3-dist \
  /nix/store/p6zd4q38n671qr8h294zpkr4vaqli0ac-python3.13-pykrige-1.7.3 \
  /nix/store/wj00kafk99zdsgl0m0175zd8ad5qmi1g-python3.13-emerge-3.0.8-dist
```
---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- ha-mcp
- python313Packages.ha-mcp
- python314Packages.ha-mcp

  :white_check_mark: 31 packages built:

- ark-pixel-font
- bambuddy
- connect-box
- ghcherry
- hindsight-api-slim
- mcp-clickhouse
- mcp-nixos
- past-time
- pdf-mcp
- powerview
- prefect
- python313Packages.connect-box3
- python313Packages.cyclopts
- python313Packages.emerge
- python313Packages.emmiai-noether
- python313Packages.emsutil
- python313Packages.fast-simplification
- python313Packages.gstools
- python313Packages.prefect
- python313Packages.pykrige
- python313Packages.pyvista
- python314Packages.connect-box3
- python314Packages.cyclopts
- python314Packages.emerge
- python314Packages.emmiai-noether
- python314Packages.emsutil
- python314Packages.fast-simplification
- python314Packages.gstools
- python314Packages.prefect
- python314Packages.pykrige
- python314Packages.pyvista
