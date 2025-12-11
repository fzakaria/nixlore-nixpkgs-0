From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.langgraph-runtime-inmem: 0.19.0 -> 0.20.1
Date: Thu, 11 Dec 2025 22:11:37 +0000
Message-ID: <469497.c3643998909@nixpkgs.nixlore.dev>
In-Reply-To: <469497@nixpkgs.nixlore.dev>
References: <469497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469497#issuecomment-3643998909
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 469497`
Commit: [`393ad71fa6045eaab39ccd4a2a3bdc15e8c854ef`](https://github.com/NixOS/nixpkgs/commit/393ad71fa6045eaab39ccd4a2a3bdc15e8c854ef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/393ad71fa6045eaab39ccd4a2a3bdc15e8c854ef..pull/469497/head))
Merge: [`70e1489ed290d57cbc3a3950e316bd433ac917f1`](https://github.com/NixOS/nixpkgs/commit/70e1489ed290d57cbc3a3950e316bd433ac917f1)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20148849604

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469497-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/yrp5nd1lfm136llba8zmxw3a0vkvxjmz-python3.13-langgraph-cli-0.4.9 \
  /nix/store/50ibhrfv1a8vdmhgmc21f4mgg94d82az-python3.13-langgraph-cli-0.4.9-dist \
  /nix/store/mn6alvc20zm18kkjg1kggq1hxir49hcz-python3.12-langgraph-cli-0.4.9 \
  /nix/store/v6sp5gl5vkjl9fsr48yl8val0zlbz7ia-python3.12-langgraph-cli-0.4.9-dist \
  /nix/store/cr72zyh1961nfpdd5dpqj9nkxa5sva81-python3.12-langgraph-runtime-inmem-0.20.1 \
  /nix/store/d45k6fsy4ygqnxyjgprsyla9khzybdmq-python3.12-langgraph-runtime-inmem-0.20.1-dist \
  /nix/store/crgzcigydvlm8ckw8gasmmxrmhc2dik5-python3.13-langgraph-runtime-inmem-0.20.1 \
  /nix/store/ih860kdn5spkfz9yxlds95ghfrgwlfhn-python3.13-langgraph-runtime-inmem-0.20.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-469497-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qaqirzj48f17ns6mz3navp6h5f9r79ny-python3.13-langgraph-cli-0.4.9 \
  /nix/store/4dbvan9a7rl4im1mlfj14hi7yiw1ywk3-python3.13-langgraph-cli-0.4.9-dist \
  /nix/store/22cvh89iln662hw9rygxl9vyz0arkcbs-python3.12-langgraph-cli-0.4.9 \
  /nix/store/g34lpcdsdjp5fffvrbkvj9hji5z28bvm-python3.12-langgraph-cli-0.4.9-dist \
  /nix/store/cmplq853j5yv3wg5vpyqfgxr2n9g06ly-python3.12-langgraph-runtime-inmem-0.20.1 \
  /nix/store/3axrikmj8q68gfk6xsbq6r0k0z4i89g4-python3.12-langgraph-runtime-inmem-0.20.1-dist \
  /nix/store/bimp6lyhmy947l7f6d8g022j6piipi85-python3.13-langgraph-runtime-inmem-0.20.1 \
  /nix/store/wvw2m9rnbjiyb97ynb4jlg9rxm3148p3-python3.13-langgraph-runtime-inmem-0.20.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469497-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/yxgck91a641pjx6ixr7ah1a8xli33c4b-python3.13-langgraph-cli-0.4.9 \
  /nix/store/cf518xxr53rf8k99ijbnds6d5kf89c26-python3.13-langgraph-cli-0.4.9-dist \
  /nix/store/iw0vm2kzlhbkvcafj00r3yw6m9cvsca6-python3.12-langgraph-cli-0.4.9 \
  /nix/store/6lq8c78f8lwhw5fg1h16qi3zri5824rz-python3.12-langgraph-cli-0.4.9-dist \
  /nix/store/459ya3v682icp2j679k0sng4s1g2n5ci-python3.12-langgraph-runtime-inmem-0.20.1 \
  /nix/store/b29b5fm903fmf32k9d6p94i92cwvzvmp-python3.12-langgraph-runtime-inmem-0.20.1-dist \
  /nix/store/56i6w03mwcxylgdalvdqyhaw316h2i82-python3.13-langgraph-runtime-inmem-0.20.1 \
  /nix/store/yg9arfpzvswgkz3ix1bp27ibayxp6f12-python3.13-langgraph-runtime-inmem-0.20.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-469497-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fv4a1f4lfn01nxvr1lrk4c737whw8zmr-python3.13-langgraph-cli-0.4.9 \
  /nix/store/xqp12nzgb4xnrxxv9y8n75fxbkbvrjks-python3.13-langgraph-cli-0.4.9-dist \
  /nix/store/zfw16rgfgmrm1va794b25skxj5fy9lf3-python3.12-langgraph-cli-0.4.9 \
  /nix/store/0wvs6i3agkks45qd9fd6wnddfj0ck5sc-python3.12-langgraph-cli-0.4.9-dist \
  /nix/store/8ggh6ikj1d0vbb2snkm3nh7783ambgml-python3.12-langgraph-runtime-inmem-0.20.1 \
  /nix/store/sm04lj2lpsvni6ia0dx4v0w4qbcl79iz-python3.12-langgraph-runtime-inmem-0.20.1-dist \
  /nix/store/f973w83yx8hyi8xhs4pd99n239nbnqn3-python3.13-langgraph-runtime-inmem-0.20.1 \
  /nix/store/7z7xvgal6qjbzclnlp0inj1sa883xx29-python3.13-langgraph-runtime-inmem-0.20.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- python312Packages.langgraph-cli
- python312Packages.langgraph-cli.dist
- python312Packages.langgraph-runtime-inmem
- python312Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- python312Packages.langgraph-cli
- python312Packages.langgraph-cli.dist
- python312Packages.langgraph-runtime-inmem
- python312Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- python312Packages.langgraph-cli
- python312Packages.langgraph-cli.dist
- python312Packages.langgraph-runtime-inmem
- python312Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- langgraph-cli (python313Packages.langgraph-cli)
- langgraph-cli.dist (python313Packages.langgraph-cli.dist)
- python312Packages.langgraph-cli
- python312Packages.langgraph-cli.dist
- python312Packages.langgraph-runtime-inmem
- python312Packages.langgraph-runtime-inmem.dist
- python313Packages.langgraph-runtime-inmem
- python313Packages.langgraph-runtime-inmem.dist
