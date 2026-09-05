From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] typescript_5: rename from typescript, add alias
Date: Sat, 05 Sep 2026 21:47:33 +0000
Message-ID: <560311.c5555005013@nixpkgs.nixlore.dev>
In-Reply-To: <560311@nixpkgs.nixlore.dev>
References: <560311@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560311#issuecomment-5555005013
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`85fc054`](https://github.com/Defelo/nixpkgs-review-gha/commit/85fc0549658e31285fa30c00900130eb054e9e58))

Command: `nixpkgs-review pr 560311`
Commit: [`22c20f9747c4b2534015f4d216ff86348adbd005`](https://github.com/NixOS/nixpkgs/commit/22c20f9747c4b2534015f4d216ff86348adbd005) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/22c20f9747c4b2534015f4d216ff86348adbd005..pull/560311/head))
Merge: [`ed834336a5c013d47c3f90581524deac5a406b22`](https://github.com/NixOS/nixpkgs/commit/ed834336a5c013d47c3f90581524deac5a406b22)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/33991110861/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/wvx3cr1pmwicv5yxk6hbqmr2fhxlcads-mcp-server-memory-2026.8.18 \
  /nix/store/p2xfqzc8ri5wr1jdkp1r387v1gpli13g-surrealist-3.6.1 \
  /nix/store/0pi9qj9prf3j757jhgv7x269hd7m1vvq-typescript-language-server-5.3.0 \
  /nix/store/w0r4fr4h1bsn3hwngbm8dvlwdx7gl4jl-weylus-unstable-2025-10-08 \
  /nix/store/h12iid8lblz0w0wirv28725dvbrmajqb-autobrr-1.84.0 \
  /nix/store/9l42ck1qwpghv5lvyjlh2ynr4wllzw5y-aeson-typescript-0.6.4.0 \
  /nix/store/i1a2g8lk2dyfi4xg12hdn478dpq9zzb9-adw-bluetooth-1.1.2 \
  /nix/store/pb2d6x25qd3q1ni09704lmjiix6g3wkl-ironcalc-0.7.1-unstable-2026-04-29 \
  /nix/store/dxyd6bdf624q5j5fg8yy3id0hqnn0nbq-qui-1.26.0 \
  /nix/store/b8karriacqxhz7fqyja3vz7v0kbxrf11-gnome-weather-50.0 \
  /nix/store/d5fll8bpa6hmk0k5g05181cbi0czqqdk-imgbrd-grabber-7.13.0 \
  /nix/store/qh55b8by48if20qn3g58xv9jyikvvzkc-element-desktop-1.12.26 \
  /nix/store/8rscb2yynf8bzfdp3pj976lrvxwmxsya-aeson-typescript-0.6.4.0-doc \
  /nix/store/07gl05y8gz97wgviccx991dxxkxy6bv7-typescript-5.9.3 \
  /nix/store/kp97zwn0z5mibq3mxcr6bxs63lk5qndf-vscode-html-languageserver-1.136.1 \
  /nix/store/61a8gsa0nxhpl6aqbx102v5v441132ya-convertx-0.18.0 \
  /nix/store/zvhjn8c943vjk84xqx1zzxyhj94rg4lx-mqtt-explorer-0.4.0-beta.6 \
  /nix/store/9j36anxl6n6nsr53qwfzaxsyh52c8046-vscode-css-languageserver-1.136.1 \
  /nix/store/q3lzxqzbkfkzvjbp1070rb1d1bm5la1k-vscode-json-languageserver-1.136.1 \
  /nix/store/y6zp5qxcl27j1jb2sig8v3g42znskqkg-decibels-49.6.1 \
  /nix/store/hjk4mc0sqiyf7r6wxq96nb27chfcxjzc-mediaharbor-2.1.0 \
  /nix/store/jammfzfakjasqmab48lwg610m57vcvj4-servant-typescript-0.1.0.3-doc \
  /nix/store/pl7q81k7cwgxhy1by0f0p4f2vvwvcw72-angular-language-server-22.1.0 \
  /nix/store/l9qgh853wdbjc25d18xfm4hk4byw4l27-servant-typescript-0.1.0.3 \
  /nix/store/v2zs75lswwry8awvw5b887860whfvgar-ags-1.8.2 \
  /nix/store/2c778vc3kpi9sdaiixzppr46h2gdp08f-mcp-server-filesystem-2026.8.18 \
  /nix/store/3nns3g6c6pzaw4wj6bhpryfg79ry9z9n-mcp-server-sequential-thinking-2026.8.18 \
  /nix/store/m4ay1mrrb3w6lrbkfn884k5qhbjgr24j-ycmd-0-unstable-2025-10-24 \
  /nix/store/0nhda4am2gv85rlxrnd2ksy4mr8x9s6r-authentik-2026.5.6 \
  /nix/store/1nam8c3s2yqqs0nkskhg8gnnpfaivnvg-spectral-language-server-1.0.8-unstable-2023-06-06 \
  /nix/store/iqii4my3kxnylwkw2rvw51gv8mkf2s0v-ignition-2.4.1 \
  /nix/store/95k2sdzwws834hxrqgp4cympd8p9ai6p-karousel-0.17 \
  /nix/store/bg7zwjwsjpvywzjxw0zicxqwi7702p6l-github-desktop-3.6.5 \
  /nix/store/lqswjjlwwq4jr928dd99aqggd3pisjgm-gnome-shell-extension-pop-shell-1.2.0-unstable-2026-03-31 \
  /nix/store/kgwfcgdssg3nz1jq8whxz2f2j0rh3arr-opcua-commander-0.40.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/wibkapp1z2x71d2i757bcmmc6iwqglyb-servant-typescript-0.1.0.3 \
  /nix/store/1dv3hrh0xkr0b7xgq3z9lb5pvjram9dl-karousel-0.17 \
  /nix/store/kzxpw7s7jm2zz69yjf1ypc3ws67dfrh8-aeson-typescript-0.6.4.0-doc \
  /nix/store/5jzxga7sqccz7396dcfx82p828npp1vx-opcua-commander-0.40.0 \
  /nix/store/ymjfpz0c9x9x4yblbi4qbhdxx034hd33-weylus-unstable-2025-10-08 \
  /nix/store/4szp3ajnlw5i2k2gblb4pncaiy5sk8l5-qui-1.26.0 \
  /nix/store/6xpkl9hv6m15jmxb7srw66z6cakgjb4m-adw-bluetooth-1.1.2 \
  /nix/store/3hpz28r2kyrf3xqcghqg8sk63zkriirs-gnome-shell-extension-pop-shell-1.2.0-unstable-2026-03-31 \
  /nix/store/1afiiscffhk1lrb96wsq9njkxy1ak1x3-typescript-5.9.3 \
  /nix/store/zw4cdwjkyqm5hj6z5vwcdgfvap3w27ak-mcp-server-sequential-thinking-2026.8.18 \
  /nix/store/fbs3wh1z6lg6k299628pkzl2jqg12jdz-servant-typescript-0.1.0.3-doc \
  /nix/store/kjz9nfcp37pa3p5f5448gmqbvl6a4l52-mcp-server-memory-2026.8.18 \
  /nix/store/5krff3wnya2mqqywvwwb80xw5ai579v9-ags-1.8.2 \
  /nix/store/91bm1814y5sw5javd9ibs6qkc4s64cpw-authentik-2026.5.6 \
  /nix/store/if95a3xbd934ng8g2hm3w91akzjk9csk-ignition-2.4.1 \
  /nix/store/clpyh5bv45mscqkddm88209cmargzb2r-typescript-language-server-5.3.0 \
  /nix/store/waivqc478hwpq7m3cvxxqxs2nfd2mrhg-element-desktop-1.12.26 \
  /nix/store/skwl3dspa6r1agyw59wvfjn211zwx7jz-mqtt-explorer-0.4.0-beta.6 \
  /nix/store/q1dh04kk1i4lpvbdg1ilmw0b1kv55lr0-vscode-html-languageserver-1.136.1 \
  /nix/store/fnmpdixqy87k1r824a5fzagg8k1x7ybg-gnome-weather-50.0 \
  /nix/store/795avq0yzmprv535ihb1li6wzyvfi6lv-imgbrd-grabber-7.13.0 \
  /nix/store/if1fc1f22rm0nl38pkn0ak511pg4iy90-ycmd-0-unstable-2025-10-24 \
  /nix/store/8pmngdxrvp1flpa7iamllwkzq06q3ddr-autobrr-1.84.0 \
  /nix/store/iv97k511cnpvf4zsz7zxp8fsi8f5z8ig-aeson-typescript-0.6.4.0 \
  /nix/store/jfbfm6hrdbp6f461w5gfi2wn7lfqj9ph-decibels-49.6.1 \
  /nix/store/xy414ifn2wya1c1q1yighgpdxgra4blq-vscode-css-languageserver-1.136.1 \
  /nix/store/2dpi5kprhlpzdwdm1rjhv4rpl1c1wrqn-spectral-language-server-1.0.8-unstable-2023-06-06 \
  /nix/store/bcs5pxbcad5i82ljxdhw8pasaw129ra4-surrealist-3.6.1 \
  /nix/store/npbxqbbdvzq6xcn12w00b4csz770igrp-github-desktop-3.6.5 \
  /nix/store/gy0wzz2p06c1dp0846yll1aszngvas2n-mcp-server-filesystem-2026.8.18 \
  /nix/store/57mg7x58z2ia22h73ahym4m85r493npm-angular-language-server-22.1.0 \
  /nix/store/k56c2mpib792dg3m1nfvmnx9zbqssdjh-vscode-json-languageserver-1.136.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/sk3h9i72775zhhll9fmxk7mqkq06lcwn-aeson-typescript-0.6.4.0 \
  /nix/store/kqjbhci0abg29ycifqplq8l85knhvmfb-gnome-weather-50.0 \
  /nix/store/c4dazzyfiwfbxgi4y0qdzz8wkjikra8m-mcp-server-filesystem-2026.8.18 \
  /nix/store/077gmvrs7pbdyia77isb0r7i0ycalv6c-typescript-5.9.3 \
  /nix/store/8zi5yxn5fbdzyp9dnzgbzphxk5c4sgry-spectral-language-server-1.0.8-unstable-2023-06-06 \
  /nix/store/34jx57m8728vb45qryly4xb1py1zyfbk-qui-1.26.0 \
  /nix/store/5z6wggfgyjpixn0gqmjf5h5wxlw0531r-typescript-language-server-5.3.0 \
  /nix/store/hggf74smq4v3i5yhywmi0zmf40irzxlz-aeson-typescript-0.6.4.0-doc \
  /nix/store/ma2zq3qmhfabrnkai0wv8gg6yfqp5r5b-servant-typescript-0.1.0.3-doc \
  /nix/store/aszk98ynqd0h7qmkrmqacc0ry7alnlg7-opcua-commander-0.40.0 \
  /nix/store/1bwzz26fcdgi55wr3akxhyfxnhl5rbqm-element-desktop-1.12.26 \
  /nix/store/dm1660sbx8warhk0cn0yn524fs1m25s3-autobrr-1.84.0 \
  /nix/store/8mbr6gfl6abjgpmvppxrd410iiryy39v-servant-typescript-0.1.0.3 \
  /nix/store/6hn7i9aygi5bm59c02nmbhvzgf46dif9-weylus-unstable-2025-10-08 \
  /nix/store/2m78c7wfj793lhd7kkkad91xfpq7zf84-angular-language-server-22.1.0 \
  /nix/store/gc9dm0m488nbg3shnm15sasrk5w6sym2-mcp-server-memory-2026.8.18 \
  /nix/store/ymjawh0k18ns8mm34j4ddrnrnrbwp82x-mqtt-explorer-0.4.0-beta.6 \
  /nix/store/84yiiyqy0m6rsdxb3lxj6ns9q3qgb39h-imgbrd-grabber-7.13.0 \
  /nix/store/am8kr3n8rkdqpzxkjhmn8agxymci6n8q-vscode-html-languageserver-1.136.1 \
  /nix/store/zqaka4d37nh4nr4ijb5dx8qdqn3b873i-vscode-css-languageserver-1.136.1 \
  /nix/store/22iywhr619ajbdglm74l9bv1njjp52a3-mcp-server-sequential-thinking-2026.8.18 \
  /nix/store/ipi1ymlj3bc8m76mmqflmpdz39sw3wb6-ycmd-0-unstable-2025-10-24 \
  /nix/store/fp3w9z1r43r18rq0qp230mc1lyhfbws1-vscode-json-languageserver-1.136.1
```
---
### `x86_64-linux`
:white_check_mark: 33 packages built:

- adw-bluetooth
- ags_1
- angular-language-server
- authentik
- autobrr
- convertx
- decibels
- element-desktop
- github-desktop
- gnome-weather
- gnomeExtensions.pop-shell
- haskellPackages.aeson-typescript
- haskellPackages.servant-typescript
- ignition
- imgbrd-grabber
- ironcalc
- kdePackages.karousel
- mcp-server-filesystem
- mcp-server-memory
- mcp-server-sequential-thinking
- mediaharbor
- mqtt-explorer
- opcua-commander
- qui
- spectral-language-server
- surrealist
- typescript (typescript_5)
- typescript-language-server
- vscode-css-languageserver
- vscode-html-languageserver
- vscode-json-languageserver
- weylus
- ycmd

---
### `aarch64-linux`
:x: 2 packages failed to build:

- convertx
- mediaharbor
:white_check_mark: 30 packages built:

- adw-bluetooth
- ags_1
- angular-language-server
- authentik
- autobrr
- decibels
- element-desktop
- github-desktop
- gnome-weather
- gnomeExtensions.pop-shell
- haskellPackages.aeson-typescript
- haskellPackages.servant-typescript
- ignition
- imgbrd-grabber
- kdePackages.karousel
- mcp-server-filesystem
- mcp-server-memory
- mcp-server-sequential-thinking
- mqtt-explorer
- opcua-commander
- qui
- spectral-language-server
- surrealist
- typescript (typescript_5)
- typescript-language-server
- vscode-css-languageserver
- vscode-html-languageserver
- vscode-json-languageserver
- weylus
- ycmd

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 21 packages built:

- angular-language-server
- autobrr
- element-desktop
- gnome-weather
- haskellPackages.aeson-typescript
- haskellPackages.servant-typescript
- imgbrd-grabber
- mcp-server-filesystem
- mcp-server-memory
- mcp-server-sequential-thinking
- mqtt-explorer
- opcua-commander
- qui
- spectral-language-server
- typescript (typescript_5)
- typescript-language-server
- vscode-css-languageserver
- vscode-html-languageserver
- vscode-json-languageserver
- weylus
- ycmd
