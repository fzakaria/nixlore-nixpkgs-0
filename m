From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dbt-common: 1.28.0-unstable-2025-08-14 -> 1.36.0-unstable-2025-11-10; add updateScript
Date: Sun, 16 Nov 2025 00:47:36 +0000
Message-ID: <444827.c3537210975@nixpkgs.nixlore.dev>
In-Reply-To: <444827@nixpkgs.nixlore.dev>
References: <444827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444827#issuecomment-3537210975
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444827`
Commit: [`b6244319e87bd90db3bff61bc7c7d57e1b2af127`](https://github.com/NixOS/nixpkgs/commit/b6244319e87bd90db3bff61bc7c7d57e1b2af127) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b6244319e87bd90db3bff61bc7c7d57e1b2af127..pull/444827/head))
Merge: [`f8b4ed677ae7efd38155c468e7fef1a5b1e3c21b`](https://github.com/NixOS/nixpkgs/commit/f8b4ed677ae7efd38155c468e7fef1a5b1e3c21b)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19397628317

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444827-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rkqcshfg8cpib4mwvn5k3cw0bifcda7r-python3.13-dbt-core-1.10.13 \
  /nix/store/vj4x28jw1j9351c6ls9ig5ibvdb2wzgx-python3.13-dbt-core-1.10.13-dist \
  /nix/store/9g8qkfaps00w4mabm9kp8kxnkc82vdrg-python3.12-dbt-adapters-1.16.7 \
  /nix/store/59vvg1ypnwia0vpax3w4nrvigff75qmf-python3.12-dbt-adapters-1.16.7-dist \
  /nix/store/1fgr48ymp5x189i9asbvfpf155wl4bx5-python3.12-dbt-bigquery-1.9.1 \
  /nix/store/1vsi8709s21nmmg6lq9z3z1hfrh8303j-python3.12-dbt-bigquery-1.9.1-dist \
  /nix/store/5665jhcd14vh09rmbhi5khmnvc87rx0g-python3.12-dbt-common-1.36.0-unstable-2025-11-10 \
  /nix/store/2k8kavp8qyzxzwsc437pgyvy15iq58x1-python3.12-dbt-common-1.36.0-unstable-2025-11-10-dist \
  /nix/store/7pw6iznplx0l0ma1hfa59zvr7313xi0g-python3.12-dbt-core-1.10.13 \
  /nix/store/1ii567fzgndwi1z6wp8yyzlwv9zmldy9-python3.12-dbt-core-1.10.13-dist \
  /nix/store/sbmw0k7hrlccqxv0x6ibkv47bfbzbicr-python3.12-dbt-postgres-1.9.0 \
  /nix/store/f8xg3h0fam0apv6i1cn5fm3330vr2had-python3.12-dbt-postgres-1.9.0-dist \
  /nix/store/ilvw0qmq3xrc3hbm9gcsdzaql8m1wwwf-python3.12-dbt-redshift-1.9.0 \
  /nix/store/gscnnfqb7k6yls2m5yirzc1lsr6qyk4k-python3.12-dbt-redshift-1.9.0-dist \
  /nix/store/xmy47gmnv6056y13xrfb7h8lp4pbkh32-python3.12-dbt-snowflake-1.10.2 \
  /nix/store/zz567h8aiib81m4qrl6a7cllf14bwh9d-python3.12-dbt-snowflake-1.10.2-dist \
  /nix/store/z1334l6iq550w1axvv4cbyrskbvdg3sg-python3.13-dbt-adapters-1.16.7 \
  /nix/store/4jx4ma05fm7ml1d8d4mzg0v6gb9sw25z-python3.13-dbt-adapters-1.16.7-dist \
  /nix/store/lvcvf09dqkgdiz31fpjp1pld0hh8imm3-python3.13-dbt-bigquery-1.9.1 \
  /nix/store/h6ni6nn2ki49dfbfghrwydwjnxpp0wff-python3.13-dbt-bigquery-1.9.1-dist \
  /nix/store/qwxghrsqxzks613dsq5apf516s39vn5d-python3.13-dbt-common-1.36.0-unstable-2025-11-10 \
  /nix/store/h6v534dsbmgrp4sz7k28s5ajwzaxg42g-python3.13-dbt-common-1.36.0-unstable-2025-11-10-dist \
  /nix/store/5d9151wqizh5v5i5x243sp4cars900d6-python3.13-dbt-postgres-1.9.0 \
  /nix/store/nv8lila1dq6f6wagg295zghzaycbb4x0-python3.13-dbt-postgres-1.9.0-dist \
  /nix/store/22zz4ibxw0dxnqxf78wpj07vn54y1chr-python3.13-dbt-redshift-1.9.0 \
  /nix/store/0a5sgisk0ndgfwfzvxca3w83gap6v9ng-python3.13-dbt-redshift-1.9.0-dist \
  /nix/store/1hgawmz2v1r4gq4pmha3ldyxl8ydz8r6-python3.13-dbt-snowflake-1.10.2 \
  /nix/store/w7vjpsi3nph2c7dpzw3qdig8ihb34rsf-python3.13-dbt-snowflake-1.10.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444827-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ng3pwvjvr3kswa558665aw626qqy00xk-python3.13-dbt-core-1.10.13 \
  /nix/store/m5nr0ak0xx0ci6bv1s1qflmxs7visr6f-python3.13-dbt-core-1.10.13-dist \
  /nix/store/jynjqs0y20i70mfdlh54224gi2lkghz4-python3.12-dbt-adapters-1.16.7 \
  /nix/store/wvlnwhv4gb4n8m4ms4kw3mpbvfap5gy4-python3.12-dbt-adapters-1.16.7-dist \
  /nix/store/4ifw9fgdx8hq89w5cadn3rhbzf3nyz86-python3.12-dbt-bigquery-1.9.1 \
  /nix/store/gp4ppdgyf93pvaw4ibdx99aqbm7l3d1f-python3.12-dbt-bigquery-1.9.1-dist \
  /nix/store/jx65si3k45ymbjl18dx78rpr51w1317m-python3.12-dbt-common-1.36.0-unstable-2025-11-10 \
  /nix/store/vnrdrm3yq0fpc8g7i2280zgmg900glpi-python3.12-dbt-common-1.36.0-unstable-2025-11-10-dist \
  /nix/store/g6mwa3ldzi6i5qjq55vibhndlzh3a3cb-python3.12-dbt-core-1.10.13 \
  /nix/store/aix5bc63h7c7zyzvbn1id0qhgq13jj0v-python3.12-dbt-core-1.10.13-dist \
  /nix/store/hx483kf7rah62ghnsbx84bp8d6pkqjb1-python3.12-dbt-postgres-1.9.0 \
  /nix/store/9nkmwm7q0l2w5vn1mqbkrnwqgrs1rssb-python3.12-dbt-postgres-1.9.0-dist \
  /nix/store/ajf542s25q0zp7r9f1hg7rkcvl9zkcd3-python3.12-dbt-redshift-1.9.0 \
  /nix/store/6pfhsxjhkcjils6sc041mbwlqlpyiy44-python3.12-dbt-redshift-1.9.0-dist \
  /nix/store/rnkfayybfxchwv7nvig2agzgxz2yclv3-python3.12-dbt-snowflake-1.10.2 \
  /nix/store/2wmfyn1kivfcnbwl2l4f5s8zhrama70s-python3.12-dbt-snowflake-1.10.2-dist \
  /nix/store/m7y590ls56zinxv9037m3as6wnv4wp78-python3.13-dbt-adapters-1.16.7 \
  /nix/store/d2hyzwlqgc2adi0mlza2cw6r1acwrbal-python3.13-dbt-adapters-1.16.7-dist \
  /nix/store/gb070nv63n3vhg1gki8iw040ps3lwk5i-python3.13-dbt-bigquery-1.9.1 \
  /nix/store/4igzz15q0x7xvmywv6fdss7c0sjzyhap-python3.13-dbt-bigquery-1.9.1-dist \
  /nix/store/r091wk9074vrzdrs2pxvxl9rkxv0y505-python3.13-dbt-common-1.36.0-unstable-2025-11-10 \
  /nix/store/6sa4qs9xw758gqmjf6q5g3ammqrlscb0-python3.13-dbt-common-1.36.0-unstable-2025-11-10-dist \
  /nix/store/4q8xj1qcrb6fmzb0cizqhnggwrrd8cyb-python3.13-dbt-postgres-1.9.0 \
  /nix/store/dm6kvf4zjkfgq0cabhb54xvv9gjp3c8h-python3.13-dbt-postgres-1.9.0-dist \
  /nix/store/flpj172ml695sxbfxhw7d1fmkfrkcvpw-python3.13-dbt-redshift-1.9.0 \
  /nix/store/z4zb18glqbxqh15yhngv1p8s0m51x50y-python3.13-dbt-redshift-1.9.0-dist \
  /nix/store/71dd1zg7qlv74n9hl9aq4dhkvxvpi16f-python3.13-dbt-snowflake-1.10.2 \
  /nix/store/ibxrn6s0p9jfm7hpbmxzj7cdiy9pjnnb-python3.13-dbt-snowflake-1.10.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-444827-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/qlb2q9fdapyr9wmzaqvgspllvmfi9lh4-python3.13-dbt-core-1.10.13 \
  /nix/store/2bmnv64j9qda8rjml8wbyr2w4ah7rlv2-python3.13-dbt-core-1.10.13-dist \
  /nix/store/qm3l3c6n897bz0dfnd44bkdzmpsk890c-python3.12-dbt-adapters-1.16.7 \
  /nix/store/49y22r36mas6r5yv4670ak0habn42a2d-python3.12-dbt-adapters-1.16.7-dist \
  /nix/store/ff49pi4fgblmxiqd5bb3iffvql9dzvsp-python3.12-dbt-common-1.36.0-unstable-2025-11-10 \
  /nix/store/bk6fsa7hjwh3wm0k8d5zqbh9hw37w4bx-python3.12-dbt-common-1.36.0-unstable-2025-11-10-dist \
  /nix/store/1aqdpki578h2cphaw839s482my23xqag-python3.12-dbt-core-1.10.13 \
  /nix/store/zzlxqzxq14yi2p2a2mvdlcinf438xj0p-python3.12-dbt-core-1.10.13-dist \
  /nix/store/8phywpp28i78szg4gaxxgiqpfymbh2gg-python3.12-dbt-postgres-1.9.0 \
  /nix/store/gwpilvjh9brybpa3kvyd8shq5ackg7dk-python3.12-dbt-postgres-1.9.0-dist \
  /nix/store/wnfblys7qz2lyiivajfdg8x06p0cq9qp-python3.12-dbt-redshift-1.9.0 \
  /nix/store/wghw7gc94xigm65kd51cy24diq92yir3-python3.12-dbt-redshift-1.9.0-dist \
  /nix/store/k2j7h7bv0s30wc3m843ig0pzjrcdcq9h-python3.12-dbt-snowflake-1.10.2 \
  /nix/store/v2crkckgwsbxkhyi3bslvv9mqzrrlr6c-python3.12-dbt-snowflake-1.10.2-dist \
  /nix/store/4bs0c8ynjrl6zdgvzbmykshmlyz70zbw-python3.13-dbt-adapters-1.16.7 \
  /nix/store/zxdvmcyb3r6dhz79i99j8aldjb8k2793-python3.13-dbt-adapters-1.16.7-dist \
  /nix/store/ah36ms1mr6ichya70id9v6gbxraq5gx2-python3.13-dbt-common-1.36.0-unstable-2025-11-10 \
  /nix/store/v13m9bqwgkas4vabvgqnx6cngvb2m59m-python3.13-dbt-common-1.36.0-unstable-2025-11-10-dist \
  /nix/store/khqn82vayyx10z55g6x5b9miby25qkvz-python3.13-dbt-postgres-1.9.0 \
  /nix/store/rl848b9g11gjpxiavflngh8zl10cy4zy-python3.13-dbt-postgres-1.9.0-dist \
  /nix/store/shnn9rwyn57gssnkdkxsm1jaf54xwjm1-python3.13-dbt-redshift-1.9.0 \
  /nix/store/rj2wdva1xshmkwykkc7vy6dngwl0pl32-python3.13-dbt-redshift-1.9.0-dist \
  /nix/store/7siwzjkhwwdkd4r0hfrxkjp9fqc9r77f-python3.13-dbt-snowflake-1.10.2 \
  /nix/store/263hg2ba8c2hlmmvp4wgafw40kc2d0k7-python3.13-dbt-snowflake-1.10.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-444827-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fbhfva7q2l1i5cpl2ldp8hqdk56ibbzw-python3.13-dbt-core-1.10.13 \
  /nix/store/i879ig48jhl1k1zf9wnykg81i6cwkqgl-python3.13-dbt-core-1.10.13-dist \
  /nix/store/n4k5lf3djygrwrrhfg4kmdchbwf7z1sl-python3.12-dbt-adapters-1.16.7 \
  /nix/store/b9jysjkgvydbmrlj4wdijgz1wqa3zknm-python3.12-dbt-adapters-1.16.7-dist \
  /nix/store/2fawklwyxcl7ldqrqxc7grwb9c39jy15-python3.12-dbt-common-1.36.0-unstable-2025-11-10 \
  /nix/store/47hiji16rw2l36s65ps2l562h4k6wcxn-python3.12-dbt-common-1.36.0-unstable-2025-11-10-dist \
  /nix/store/9mafqkdsdw2gig1ckzbf736ky18i17xq-python3.12-dbt-core-1.10.13 \
  /nix/store/mm6d71qnml5y9mvcb7yjgfmf1sj4zka0-python3.12-dbt-core-1.10.13-dist \
  /nix/store/wrb43sjq7ar5p5j3r8ji599b7n3gmgqv-python3.12-dbt-postgres-1.9.0 \
  /nix/store/sgjwzvlnmqc4qqj4b8k7a6qp0v7cawbi-python3.12-dbt-postgres-1.9.0-dist \
  /nix/store/6jgbqc10xfvkdbk6hrxwhhx4aif05iwk-python3.12-dbt-redshift-1.9.0 \
  /nix/store/svs6fa2phpiz5jm0vnvm2hpb22wyhkb4-python3.12-dbt-redshift-1.9.0-dist \
  /nix/store/nmm76xx46l20yy9w1m3yjjshzkw2329w-python3.12-dbt-snowflake-1.10.2 \
  /nix/store/r6mw4n5s2mcxmwdq63jfid1q2mi2wd14-python3.12-dbt-snowflake-1.10.2-dist \
  /nix/store/h04kg7v33668gmw0y55ksk52sp3xgrf9-python3.13-dbt-adapters-1.16.7 \
  /nix/store/qg10dsb8ndjyv8wdkhdr41hnhsh242ak-python3.13-dbt-adapters-1.16.7-dist \
  /nix/store/l0rfnlvanmrv7pbnwi65wadnad3g2qjp-python3.13-dbt-common-1.36.0-unstable-2025-11-10 \
  /nix/store/1kbqxdd459hz6syh912889v6s4sgr9d3-python3.13-dbt-common-1.36.0-unstable-2025-11-10-dist \
  /nix/store/a7y1cmpvjn3blaf50j8q45lnj312xz21-python3.13-dbt-postgres-1.9.0 \
  /nix/store/p95qpd673xsv7vl4cgz646km9p1i8l8f-python3.13-dbt-postgres-1.9.0-dist \
  /nix/store/cazl6dishbqbx8pq4my33697msirmpzr-python3.13-dbt-redshift-1.9.0 \
  /nix/store/3xj2krihjr6rj0v7k08g0vcfgwshlczs-python3.13-dbt-redshift-1.9.0-dist \
  /nix/store/migcn8jhcl6svz6rgmn8b5ah17rfzr19-python3.13-dbt-snowflake-1.10.2 \
  /nix/store/d7hrgkwy6vj8svdk2bnan34bls2gwz08-python3.13-dbt-snowflake-1.10.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 28 packages built:

- dbt (python313Packages.dbt-core)
- dbt.dist (python313Packages.dbt-core.dist)
- python312Packages.dbt-adapters
- python312Packages.dbt-adapters.dist
- python312Packages.dbt-bigquery
- python312Packages.dbt-bigquery.dist
- python312Packages.dbt-common
- python312Packages.dbt-common.dist
- python312Packages.dbt-core
- python312Packages.dbt-core.dist
- python312Packages.dbt-postgres
- python312Packages.dbt-postgres.dist
- python312Packages.dbt-redshift
- python312Packages.dbt-redshift.dist
- python312Packages.dbt-snowflake
- python312Packages.dbt-snowflake.dist
- python313Packages.dbt-adapters
- python313Packages.dbt-adapters.dist
- python313Packages.dbt-bigquery
- python313Packages.dbt-bigquery.dist
- python313Packages.dbt-common
- python313Packages.dbt-common.dist
- python313Packages.dbt-postgres
- python313Packages.dbt-postgres.dist
- python313Packages.dbt-redshift
- python313Packages.dbt-redshift.dist
- python313Packages.dbt-snowflake
- python313Packages.dbt-snowflake.dist

---
### `aarch64-linux`

  :white_check_mark: 28 packages built:

- dbt (python313Packages.dbt-core)
- dbt.dist (python313Packages.dbt-core.dist)
- python312Packages.dbt-adapters
- python312Packages.dbt-adapters.dist
- python312Packages.dbt-bigquery
- python312Packages.dbt-bigquery.dist
- python312Packages.dbt-common
- python312Packages.dbt-common.dist
- python312Packages.dbt-core
- python312Packages.dbt-core.dist
- python312Packages.dbt-postgres
- python312Packages.dbt-postgres.dist
- python312Packages.dbt-redshift
- python312Packages.dbt-redshift.dist
- python312Packages.dbt-snowflake
- python312Packages.dbt-snowflake.dist
- python313Packages.dbt-adapters
- python313Packages.dbt-adapters.dist
- python313Packages.dbt-bigquery
- python313Packages.dbt-bigquery.dist
- python313Packages.dbt-common
- python313Packages.dbt-common.dist
- python313Packages.dbt-postgres
- python313Packages.dbt-postgres.dist
- python313Packages.dbt-redshift
- python313Packages.dbt-redshift.dist
- python313Packages.dbt-snowflake
- python313Packages.dbt-snowflake.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.dbt-bigquery
- python312Packages.dbt-bigquery.dist
- python313Packages.dbt-bigquery
- python313Packages.dbt-bigquery.dist

  :white_check_mark: 24 packages built:

- dbt (python313Packages.dbt-core)
- dbt.dist (python313Packages.dbt-core.dist)
- python312Packages.dbt-adapters
- python312Packages.dbt-adapters.dist
- python312Packages.dbt-common
- python312Packages.dbt-common.dist
- python312Packages.dbt-core
- python312Packages.dbt-core.dist
- python312Packages.dbt-postgres
- python312Packages.dbt-postgres.dist
- python312Packages.dbt-redshift
- python312Packages.dbt-redshift.dist
- python312Packages.dbt-snowflake
- python312Packages.dbt-snowflake.dist
- python313Packages.dbt-adapters
- python313Packages.dbt-adapters.dist
- python313Packages.dbt-common
- python313Packages.dbt-common.dist
- python313Packages.dbt-postgres
- python313Packages.dbt-postgres.dist
- python313Packages.dbt-redshift
- python313Packages.dbt-redshift.dist
- python313Packages.dbt-snowflake
- python313Packages.dbt-snowflake.dist

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.dbt-bigquery
- python312Packages.dbt-bigquery.dist
- python313Packages.dbt-bigquery
- python313Packages.dbt-bigquery.dist

  :white_check_mark: 24 packages built:

- dbt (python313Packages.dbt-core)
- dbt.dist (python313Packages.dbt-core.dist)
- python312Packages.dbt-adapters
- python312Packages.dbt-adapters.dist
- python312Packages.dbt-common
- python312Packages.dbt-common.dist
- python312Packages.dbt-core
- python312Packages.dbt-core.dist
- python312Packages.dbt-postgres
- python312Packages.dbt-postgres.dist
- python312Packages.dbt-redshift
- python312Packages.dbt-redshift.dist
- python312Packages.dbt-snowflake
- python312Packages.dbt-snowflake.dist
- python313Packages.dbt-adapters
- python313Packages.dbt-adapters.dist
- python313Packages.dbt-common
- python313Packages.dbt-common.dist
- python313Packages.dbt-postgres
- python313Packages.dbt-postgres.dist
- python313Packages.dbt-redshift
- python313Packages.dbt-redshift.dist
- python313Packages.dbt-snowflake
- python313Packages.dbt-snowflake.dist
