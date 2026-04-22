From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tree-sitter-zeek: 0.2.11 -> 0.2.12
Date: Wed, 22 Apr 2026 21:23:33 +0000
Message-ID: <506036.c4300057603@nixpkgs.nixlore.dev>
In-Reply-To: <506036@nixpkgs.nixlore.dev>
References: <506036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506036#issuecomment-4300057603
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 506036`
Commit: [`518be0fe709660efbad4dd51c9f83c1a145a7b40`](https://github.com/NixOS/nixpkgs/commit/518be0fe709660efbad4dd51c9f83c1a145a7b40) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/518be0fe709660efbad4dd51c9f83c1a145a7b40..pull/506036/head))
Merge: [`b7272f9c531a9579eed520c92bb8557ecee2476a`](https://github.com/NixOS/nixpkgs/commit/b7272f9c531a9579eed520c92bb8557ecee2476a)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24803040306

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506036-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bdmis5001l8c4dya3xn7gxfgy4hlmrzm-harlequin-2.5.2 \
  /nix/store/xzdwzvvkfmdybkdkkrjxxzpq0x661czw-harlequin-2.5.2-dist \
  /nix/store/8zrsjc90037dlrdiy6463sfhhz4y5qzs-jiratui-1.3.0 \
  /nix/store/h8nrg7gjlgnn2xj70112parnzczp1jqr-jiratui-1.3.0-dist \
  /nix/store/0gc3fi2sjfmg4svfsvc7aznfhbhdzcnb-posting-2.10.0 \
  /nix/store/nizah7yrw5w2dmpgj4464k6cc61l9lvd-posting-2.10.0-dist \
  /nix/store/qwrihyp5w4s9y7hmmp2gjw2zj18z3rqp-python3.13-textual-fastdatatable-0.14.0 \
  /nix/store/65g01rlybn5vq34w32y4vkaxm34mfci0-python3.13-textual-fastdatatable-0.14.0-dist \
  /nix/store/67w2s9fxpcassix8xh7xhviacc4rraav-python3.13-textual-textarea-0.17.2 \
  /nix/store/yf8r6yig5pr8q15xi3010gvcmzgxgmzs-python3.13-textual-textarea-0.17.2-dist \
  /nix/store/0jrpf6bdjamjfqm9gm8gr89hp27zm2sc-python3.13-tree-sitter-zeek-0.2.12 \
  /nix/store/srgnspm0gqn837jmp070xsak0ginxki9-python3.13-tree-sitter-zeek-0.2.12-dist \
  /nix/store/88wl4kmglcm59kpbfqrvlgnx9qjwrgxr-python3.14-textual-fastdatatable-0.14.0 \
  /nix/store/hcab2jxq3afag3bi6wf6bariz6angyf8-python3.14-textual-fastdatatable-0.14.0-dist \
  /nix/store/6ay1g4qykw5098mhi0lwmgnqga31i25f-python3.14-textual-textarea-0.17.2 \
  /nix/store/6xi64yna53pgsng9q87ih4qhg84y7kwc-python3.14-textual-textarea-0.17.2-dist \
  /nix/store/kqm2bbm7mi7lh6z2jjvfg5scsl2n13yk-python3.14-tree-sitter-zeek-0.2.12 \
  /nix/store/im4wjl8ncs1jjv60p6vppy3i9i7xcn3a-python3.14-tree-sitter-zeek-0.2.12-dist \
  /nix/store/57lm3s4s4kkj8rcgpsrgn16c95jjfwdl-sqlit-tui-1.3.1.1 \
  /nix/store/0j2iypx7ypg48vy7izzjvzxcpqhgzss2-sqlit-tui-1.3.1.1-dist \
  /nix/store/hfyp6wc1zh8cj1l2cafj4a5af6crg1kk-zeekscript-1.3.3 \
  /nix/store/a9aky219b32kanpcn23iax1dggc7jpz6-zeekscript-1.3.3-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-506036-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wibyf684rbjjxbm31zq8bj1xa2x58g39-harlequin-2.5.2 \
  /nix/store/624cb7af6x70fpxxwnqivbg9fpy93m0n-harlequin-2.5.2-dist \
  /nix/store/vji8q56v20x7sy7k40g7adqhijgkc8vy-jiratui-1.3.0 \
  /nix/store/a83284895dxzlp96nsd8gqv82hhn7y9f-jiratui-1.3.0-dist \
  /nix/store/l1pav4i0xn6wrs2z82v9v3g71j096wyg-posting-2.10.0 \
  /nix/store/pp7cwfr3lmy64d4p9r50n5wjyjnia6sm-posting-2.10.0-dist \
  /nix/store/nrgzb9alzg7dmnn95znkyxhldix1fsk7-python3.13-textual-fastdatatable-0.14.0 \
  /nix/store/7xzhy7i541hgwm6cx8zvkf2n4fdnwb7a-python3.13-textual-fastdatatable-0.14.0-dist \
  /nix/store/22hl8xgqvy6gf3hplfh1l91g3xaymswb-python3.13-textual-textarea-0.17.2 \
  /nix/store/3bmmak2f3pqps1zgz4qv1b7giwkdf862-python3.13-textual-textarea-0.17.2-dist \
  /nix/store/bf6h1hl9q002ak7rrxr2v5a4n7j7xh14-python3.13-tree-sitter-zeek-0.2.12 \
  /nix/store/yk5q370rik19a4rl01ma4ykvlin88rmz-python3.13-tree-sitter-zeek-0.2.12-dist \
  /nix/store/s5yw12khllrz812h81wksz31m274drs4-python3.14-textual-fastdatatable-0.14.0 \
  /nix/store/bhnf3r7b31qp3dgprmmgrlp22gqh5fpj-python3.14-textual-fastdatatable-0.14.0-dist \
  /nix/store/dfyr40b2xilqy1ys5kzpavhgjrpr0d12-python3.14-textual-textarea-0.17.2 \
  /nix/store/1swryzs1h6zrwxr3fvc7q93qbgpn9qzd-python3.14-textual-textarea-0.17.2-dist \
  /nix/store/6q550naxm33hfv5aybx34hbfkh0mzdrj-python3.14-tree-sitter-zeek-0.2.12 \
  /nix/store/m7wc37mqxrgnabmxaz7a53m2f4bspdkb-python3.14-tree-sitter-zeek-0.2.12-dist \
  /nix/store/l8h3dr9n39m5qg3b7qk967mhdni2hgfl-sqlit-tui-1.3.1.1 \
  /nix/store/wy4vv35yf43c4w3ayb3prwyxcl2b8ary-sqlit-tui-1.3.1.1-dist \
  /nix/store/a7jphn1hmdv6hlnq3i1np362rvfpkp4c-zeekscript-1.3.3 \
  /nix/store/2jhpfrcmmidy4q79xlzrxmv3sq29c0r8-zeekscript-1.3.3-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-506036-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3hsvw0xk0bny276xwcs514mjdmwfbqmx-jiratui-1.3.0 \
  /nix/store/f6n9r4p20b25jir6032qb3cdyyvb1skj-jiratui-1.3.0-dist \
  /nix/store/q5050xdyinhmk14qp4pwshn6qfzps7ab-posting-2.10.0 \
  /nix/store/g9lbydy7h2zcrbqp7m79hsn3hgcfwc3d-posting-2.10.0-dist \
  /nix/store/k9zkj5ksaq5aa1imgxkv5kw82dp0rpb6-python3.13-textual-textarea-0.17.2 \
  /nix/store/z3mxrh74nnm3c2vjggqgrwxa9k0qb0id-python3.13-textual-textarea-0.17.2-dist \
  /nix/store/sa9f6sdskryncx8g1n7zmrq2092i4ibk-python3.13-tree-sitter-zeek-0.2.12 \
  /nix/store/3ln580kvlhkb4h57i8r92bjfza18ph6b-python3.13-tree-sitter-zeek-0.2.12-dist \
  /nix/store/5wlk4bp2zx20zhrin3idhfsz380xymdr-python3.14-textual-textarea-0.17.2 \
  /nix/store/13f8pgxlbxsksf0q2pzcq9nyy4nfxgcn-python3.14-textual-textarea-0.17.2-dist \
  /nix/store/g5kpv7k6dr68r6fjmbyrjn3xswfadl5z-python3.14-tree-sitter-zeek-0.2.12 \
  /nix/store/hnx1q3wvq7drjiqp70w0bb6phygcg2pl-python3.14-tree-sitter-zeek-0.2.12-dist \
  /nix/store/9s6h2n6a3ccipvcgd8mdcxsa5v8j4rqz-zeekscript-1.3.3 \
  /nix/store/04557pg0ws5x4gf7lp59y3mqj9l6xbb8-zeekscript-1.3.3-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-506036-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ng7aa7w5n7pfknm40yjrj9dwmxq43hij-harlequin-2.5.2 \
  /nix/store/xyvyh2snbb5qb0n8j210gd9yphj52jmy-harlequin-2.5.2-dist \
  /nix/store/fcgidv7xrqxmfrhbhh8krly46iz7a46w-jiratui-1.3.0 \
  /nix/store/qdw09iklr3nqm7d1gwvh0chdjxycamyh-jiratui-1.3.0-dist \
  /nix/store/8dd8rig40jv557771pds31ly8b5g920i-posting-2.10.0 \
  /nix/store/fs02f1rfwfizzs2b8dicjagjlc297zmd-posting-2.10.0-dist \
  /nix/store/wrj9qk9c1viasx1ycvgyw1jv9fgdc74f-python3.13-textual-fastdatatable-0.14.0 \
  /nix/store/a5k8j415f58i93r8kkxndmq8079q71x2-python3.13-textual-fastdatatable-0.14.0-dist \
  /nix/store/i0330p9c7bc74llkl9mwcxdz8gghr8dg-python3.13-textual-textarea-0.17.2 \
  /nix/store/2g68mhan9wrr3114v37qlmiqhidw34lc-python3.13-textual-textarea-0.17.2-dist \
  /nix/store/vk9qzby2hwvmrv6d4ggb1xz9bzc8zyrc-python3.13-tree-sitter-zeek-0.2.12 \
  /nix/store/1y02j53qb8j326jyw4dww5h866nljhf7-python3.13-tree-sitter-zeek-0.2.12-dist \
  /nix/store/4c4nl9s9nglwdhb2hczd2wd62639v4y7-python3.14-textual-fastdatatable-0.14.0 \
  /nix/store/ii25sl46i79z7i2sb96kmh6qxvicbsdy-python3.14-textual-fastdatatable-0.14.0-dist \
  /nix/store/4f7y8850zgg2av37lmxn7larzjai3z9s-python3.14-textual-textarea-0.17.2 \
  /nix/store/mxjhinqqp9ll6vs126j60l2b05i3ifqy-python3.14-textual-textarea-0.17.2-dist \
  /nix/store/iid8j7dkjzfia8cmjv3vcq802jr24vdx-python3.14-tree-sitter-zeek-0.2.12 \
  /nix/store/10x4phfp6kz4f87kwlk9zb0c2lsswz4r-python3.14-tree-sitter-zeek-0.2.12-dist \
  /nix/store/sv2x80wkk0ygdvpqzyjkr3vd36zyafz0-sqlit-tui-1.3.1.1 \
  /nix/store/3nbmii5ps7bmwl265jhny37kisal6y1s-sqlit-tui-1.3.1.1-dist \
  /nix/store/jivxcdxw41g0m91m5g55hf9105gihb7q-zeekscript-1.3.3 \
  /nix/store/0n0v334bc9yhz916bds0l9cwnyiz4sdx-zeekscript-1.3.3-dist
```
---
### `x86_64-linux`

  :white_check_mark: 22 packages built:

- harlequin
- harlequin.dist
- jiratui
- jiratui.dist
- posting
- posting.dist
- python313Packages.textual-fastdatatable
- python313Packages.textual-fastdatatable.dist
- python313Packages.textual-textarea
- python313Packages.textual-textarea.dist
- python313Packages.tree-sitter-zeek
- python313Packages.tree-sitter-zeek.dist
- python314Packages.textual-fastdatatable
- python314Packages.textual-fastdatatable.dist
- python314Packages.textual-textarea
- python314Packages.textual-textarea.dist
- python314Packages.tree-sitter-zeek
- python314Packages.tree-sitter-zeek.dist
- sqlit-tui
- sqlit-tui.dist
- zeekscript
- zeekscript.dist

---
### `aarch64-linux`

  :white_check_mark: 22 packages built:

- harlequin
- harlequin.dist
- jiratui
- jiratui.dist
- posting
- posting.dist
- python313Packages.textual-fastdatatable
- python313Packages.textual-fastdatatable.dist
- python313Packages.textual-textarea
- python313Packages.textual-textarea.dist
- python313Packages.tree-sitter-zeek
- python313Packages.tree-sitter-zeek.dist
- python314Packages.textual-fastdatatable
- python314Packages.textual-fastdatatable.dist
- python314Packages.textual-textarea
- python314Packages.textual-textarea.dist
- python314Packages.tree-sitter-zeek
- python314Packages.tree-sitter-zeek.dist
- sqlit-tui
- sqlit-tui.dist
- zeekscript
- zeekscript.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 14 packages built:

- jiratui
- jiratui.dist
- posting
- posting.dist
- python313Packages.textual-textarea
- python313Packages.textual-textarea.dist
- python313Packages.tree-sitter-zeek
- python313Packages.tree-sitter-zeek.dist
- python314Packages.textual-textarea
- python314Packages.textual-textarea.dist
- python314Packages.tree-sitter-zeek
- python314Packages.tree-sitter-zeek.dist
- zeekscript
- zeekscript.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 22 packages built:

- harlequin
- harlequin.dist
- jiratui
- jiratui.dist
- posting
- posting.dist
- python313Packages.textual-fastdatatable
- python313Packages.textual-fastdatatable.dist
- python313Packages.textual-textarea
- python313Packages.textual-textarea.dist
- python313Packages.tree-sitter-zeek
- python313Packages.tree-sitter-zeek.dist
- python314Packages.textual-fastdatatable
- python314Packages.textual-fastdatatable.dist
- python314Packages.textual-textarea
- python314Packages.textual-textarea.dist
- python314Packages.tree-sitter-zeek
- python314Packages.tree-sitter-zeek.dist
- sqlit-tui
- sqlit-tui.dist
- zeekscript
- zeekscript.dist
