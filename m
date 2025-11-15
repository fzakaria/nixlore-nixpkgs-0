From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dbt-common: 1.28.0-unstable-2025-08-14 -> 1.36.0-unstable-2025-11-10; add updateScript
Date: Sat, 15 Nov 2025 23:39:33 +0000
Message-ID: <444827.c3537093309@nixpkgs.nixlore.dev>
In-Reply-To: <444827@nixpkgs.nixlore.dev>
References: <444827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444827#issuecomment-3537093309
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444827`
Commit: [`ff3771d09cadc399d9af2c727be56c66145c3fb6`](https://github.com/NixOS/nixpkgs/commit/ff3771d09cadc399d9af2c727be56c66145c3fb6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ff3771d09cadc399d9af2c727be56c66145c3fb6..pull/444827/head))
Merge: [`707ca208ffe06995f1a2962e51c6c51f0e8f5df9`](https://github.com/NixOS/nixpkgs/commit/707ca208ffe06995f1a2962e51c6c51f0e8f5df9)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19396939387

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444827-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/w2qs2v6bx6klwj17jdqix7ckv8c205sx-python3.13-dbt-core-1.10.13 \
  /nix/store/8iwqkya7882b54icavz8vdb7w83gspjj-python3.13-dbt-core-1.10.13-dist \
  /nix/store/3bzdaw7n8hmg24b4rw1rks79y8j7v6jd-python3.12-dbt-adapters-1.16.7 \
  /nix/store/1808mqs6s2ji6vxqn72vfm5k5xfrpf46-python3.12-dbt-adapters-1.16.7-dist \
  /nix/store/sbi3h604h2yr7xgsbh6vmd7fy3k6z5vp-python3.12-dbt-bigquery-1.9.1 \
  /nix/store/z4pnia5p7agwz1p4xwrfp5pcf4mgrzm0-python3.12-dbt-bigquery-1.9.1-dist \
  /nix/store/55yjac66p37h5l35wkrwh469a5dh93iq-python3.12-dbt-common-1.36.0-unstable-2025-11-10 \
  /nix/store/7x4zsrjy920fz7zq0mn1y0s9a4zlqz30-python3.12-dbt-common-1.36.0-unstable-2025-11-10-dist \
  /nix/store/vsr592fw6cd1rx165q46qy741kdb0y0d-python3.12-dbt-core-1.10.13 \
  /nix/store/k0lzssx8r1ik58xcx8zls0n8wvp0igl2-python3.12-dbt-core-1.10.13-dist \
  /nix/store/gvfwychax0lq4brr3yfhkn40wfjzfmaz-python3.12-dbt-postgres-1.9.0 \
  /nix/store/xx84yx0b64jj9spnx6id3xrmfcnw7fc0-python3.12-dbt-postgres-1.9.0-dist \
  /nix/store/l6wp5abz9c00kvz6qmg7y4qhkv5zjb51-python3.12-dbt-redshift-1.9.0 \
  /nix/store/mmq0af4vr2z202qi8x5vhv81zqr9v0ws-python3.12-dbt-redshift-1.9.0-dist \
  /nix/store/bjksc3a5z0n6rzfc6bx6s8dplisdmv77-python3.12-dbt-snowflake-1.10.2 \
  /nix/store/lignw3c53dmb3rpr5wx81b943w2cw3k3-python3.12-dbt-snowflake-1.10.2-dist \
  /nix/store/jbbnhwy6m60m9gfhmgxcimlp9wmklkpf-python3.13-dbt-adapters-1.16.7 \
  /nix/store/k2agrv9khz4p3lfv64cq4i2jhjmbv6ps-python3.13-dbt-adapters-1.16.7-dist \
  /nix/store/lz99n4crnaj1h2z6wbvvdq1p526pmfky-python3.13-dbt-bigquery-1.9.1 \
  /nix/store/ak1r5vr2q8s01r72n4h5rpfzzj2sdp27-python3.13-dbt-bigquery-1.9.1-dist \
  /nix/store/byq02kgh4gyy59fc9rlbs8w7x693gh6x-python3.13-dbt-common-1.36.0-unstable-2025-11-10 \
  /nix/store/w5nffgds63x58c3g3mxak1cqn13gaqjq-python3.13-dbt-common-1.36.0-unstable-2025-11-10-dist \
  /nix/store/z2fb9rayf7fwjnqjsl44pdrgp3qkz9iy-python3.13-dbt-postgres-1.9.0 \
  /nix/store/caf3mfcwmcfhpgwvf10kzxxmcbah20qr-python3.13-dbt-postgres-1.9.0-dist \
  /nix/store/iyvdmz1d2r7n0bmviwbf0f4r2xk0iq3x-python3.13-dbt-redshift-1.9.0 \
  /nix/store/3lylvdj1vmykylg8p20ji8zrygvyi8dd-python3.13-dbt-redshift-1.9.0-dist \
  /nix/store/sa5mww5g8cp2hw9gpvapyhvzysmizx47-python3.13-dbt-snowflake-1.10.2 \
  /nix/store/69rqwnr2i2k5jk2ba8lwnw3nlrpkby72-python3.13-dbt-snowflake-1.10.2-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444827-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4cwyhrkz6x5mjm8x6gapcxv9y76aym5y-python3.13-dbt-core-1.10.13 \
  /nix/store/l0mzpc91jkxmimw40ay488z7kw4dq0fm-python3.13-dbt-core-1.10.13-dist \
  /nix/store/fvzxk6ffgd5m6pdn64iz457ij7wwcm7y-python3.12-dbt-adapters-1.16.7 \
  /nix/store/yzpywyys416dcycdhair09h199h5884z-python3.12-dbt-adapters-1.16.7-dist \
  /nix/store/5nxprwarmvzfc1nvy17zfq1hkpz46qb0-python3.12-dbt-bigquery-1.9.1 \
  /nix/store/mshlnhxvrjwmv6lag8qn21cvchcwq1a1-python3.12-dbt-bigquery-1.9.1-dist \
  /nix/store/lghlcmhi28vy69w48naz94n6igz3310b-python3.12-dbt-common-1.36.0-unstable-2025-11-10 \
  /nix/store/8ixla8p775aiz0n9n2ccwanc7x6c0gpj-python3.12-dbt-common-1.36.0-unstable-2025-11-10-dist \
  /nix/store/08q032rlz069qjkg0d1ma2zyjcracv3r-python3.12-dbt-core-1.10.13 \
  /nix/store/kw89h8z4cabbjmwx6ray4xr70hq0c7cg-python3.12-dbt-core-1.10.13-dist \
  /nix/store/vfry6yy172gb9061z7k24wj03mqpzkb0-python3.12-dbt-postgres-1.9.0 \
  /nix/store/49mxagspzh6hayfqb3i1iwnnsz5c2hn5-python3.12-dbt-postgres-1.9.0-dist \
  /nix/store/6w3x0nncgcnh3gr9xdq0nkd454swyjrw-python3.12-dbt-redshift-1.9.0 \
  /nix/store/mbi142zb0mzc30xvhm2srcqi22lm49xa-python3.12-dbt-redshift-1.9.0-dist \
  /nix/store/17bry42yhjc9168qb8q95z5y9n97af9j-python3.12-dbt-snowflake-1.10.2 \
  /nix/store/gndpca5mzhfr4px111dm080wz40km56f-python3.12-dbt-snowflake-1.10.2-dist \
  /nix/store/mjsgda10q8685jhq9d9sbxllmi0n9g6i-python3.13-dbt-adapters-1.16.7 \
  /nix/store/g0pl7j38da69znlifpmwivxsfqwwdy5x-python3.13-dbt-adapters-1.16.7-dist \
  /nix/store/530b8yn8mb36gq0z0d420p7hsprn3dxn-python3.13-dbt-bigquery-1.9.1 \
  /nix/store/xm80sbhjjwvmwyif3pr6xawzgv2nginz-python3.13-dbt-bigquery-1.9.1-dist \
  /nix/store/sihl8f8nc5glw5miwvbsy169idz973mm-python3.13-dbt-common-1.36.0-unstable-2025-11-10 \
  /nix/store/cf4mji7ijl3scdfd8yg5gy1qjb5iszbm-python3.13-dbt-common-1.36.0-unstable-2025-11-10-dist \
  /nix/store/jdx25pvv5ryx2kkxk7ah49sxc7rkqv3a-python3.13-dbt-postgres-1.9.0 \
  /nix/store/l8zm7ph1ypn53xqpr0bnlljb4wwx1gbq-python3.13-dbt-postgres-1.9.0-dist \
  /nix/store/dmmcmc392vg6qh5x6ni7dl83kzsnlnqb-python3.13-dbt-redshift-1.9.0 \
  /nix/store/2jyj1ahfikm1mk3x3bm571kdmdhbljag-python3.13-dbt-redshift-1.9.0-dist \
  /nix/store/56qqad0y7gwljh84qys9w5xpwar1qbyl-python3.13-dbt-snowflake-1.10.2 \
  /nix/store/l8zw1i3al956ivi77gcdch816s2v6wmp-python3.13-dbt-snowflake-1.10.2-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-444827-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/w5qqpnhk4cf31cw034a3ib44v9kcsaxp-python3.13-dbt-core-1.10.13 \
  /nix/store/l8wx0w0vdfv4d3yclac1pdshg9vyl9w9-python3.13-dbt-core-1.10.13-dist \
  /nix/store/6c5w2mvi1njlk401qrff00vni265az9c-python3.12-dbt-adapters-1.16.7 \
  /nix/store/k4443v90920ik1rl4qkrq3bpxv75phnv-python3.12-dbt-adapters-1.16.7-dist \
  /nix/store/g36lvy63z249vwvm4y6kb6dc458yv5f4-python3.12-dbt-common-1.36.0-unstable-2025-11-10 \
  /nix/store/7r9k16a7qpa6hxg08nhlzfzz3dfq1rph-python3.12-dbt-common-1.36.0-unstable-2025-11-10-dist \
  /nix/store/n0wml1kj4ap3qby15783g4k369w4vb8v-python3.12-dbt-core-1.10.13 \
  /nix/store/6n8pqla3c9xx03zy5qdn19vv2asa24w5-python3.12-dbt-core-1.10.13-dist \
  /nix/store/yarxnin2z7yv6z0hfag9dpvbjg8llmyv-python3.12-dbt-postgres-1.9.0 \
  /nix/store/9gmw0frsw225z45svccbrk9f8gzdj9wc-python3.12-dbt-postgres-1.9.0-dist \
  /nix/store/2mkf1i8m0z6p41hip8a9jkx60s62kx6v-python3.12-dbt-redshift-1.9.0 \
  /nix/store/n6m9mq7q8whwfz5qihgici07vb877kp8-python3.12-dbt-redshift-1.9.0-dist \
  /nix/store/98a6vx9l12ishh4vpwrnrg15bs69v0v0-python3.12-dbt-snowflake-1.10.2 \
  /nix/store/ygwf9gkf9cblpqgplxxh1vkcvh7x2qgj-python3.12-dbt-snowflake-1.10.2-dist \
  /nix/store/jmxxchqyaanwf06vi902fdr39mxwsm95-python3.13-dbt-adapters-1.16.7 \
  /nix/store/5z3icsx9ybj89f1b9zmv1aq70sh02hgc-python3.13-dbt-adapters-1.16.7-dist \
  /nix/store/wfyv7bz0b289bnbslvq097gahjd4xif3-python3.13-dbt-common-1.36.0-unstable-2025-11-10 \
  /nix/store/1xfqahggir0nzm4wsg5jmad3mnz7a00k-python3.13-dbt-common-1.36.0-unstable-2025-11-10-dist \
  /nix/store/7042z1pn5cac2xvpbrz14ab0c553cm46-python3.13-dbt-postgres-1.9.0 \
  /nix/store/4cjzd2icpdkpjfj4chn6fkiimvkq3p4z-python3.13-dbt-postgres-1.9.0-dist \
  /nix/store/b7vxjjwjc1vfsnm180dsnyb29568xjap-python3.13-dbt-redshift-1.9.0 \
  /nix/store/g6n5jx761yfjk7vpqjkpby2l6xf2saqp-python3.13-dbt-redshift-1.9.0-dist \
  /nix/store/28pyk8bs1wd0jla1a1q3wa2qvkszapf8-python3.13-dbt-snowflake-1.10.2 \
  /nix/store/hj4m9n9n99hz4as0g48lsmdv0m5173xs-python3.13-dbt-snowflake-1.10.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-444827-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/8j908l9fviwmzjiwppnlnspfk87isywq-python3.13-dbt-core-1.10.13 \
  /nix/store/1jrmwhshbbqm0v02hb54y21rp19p80wh-python3.13-dbt-core-1.10.13-dist \
  /nix/store/39h3549acza3s7da4klvrbvmwjayi5q5-python3.12-dbt-adapters-1.16.7 \
  /nix/store/005m87flb5pi6x8km3z5033db0k6q5sp-python3.12-dbt-adapters-1.16.7-dist \
  /nix/store/an2mav0qwbsywq9kbp2mi1gn24j7mhn9-python3.12-dbt-common-1.36.0-unstable-2025-11-10 \
  /nix/store/mdclzd2z5fp9c09ak3l6vngjaa5cwjj8-python3.12-dbt-common-1.36.0-unstable-2025-11-10-dist \
  /nix/store/wd8hc6gi79fdi5x8ryya4aq88hknmhps-python3.12-dbt-core-1.10.13 \
  /nix/store/fn9zddnkk1w1inv7p147k2vm8akq7dxk-python3.12-dbt-core-1.10.13-dist \
  /nix/store/ds54zck7a8xzx0glyjlzm8d7jym2s4rc-python3.12-dbt-postgres-1.9.0 \
  /nix/store/7xqh14x5q9i58aqkhv67vwpwjfj3m34s-python3.12-dbt-postgres-1.9.0-dist \
  /nix/store/ifi0iw157c8b3c6qp1wg396wdlbxm1m2-python3.12-dbt-redshift-1.9.0 \
  /nix/store/y7ba4lrcbs75b3lqibii8d0gj6c85ny6-python3.12-dbt-redshift-1.9.0-dist \
  /nix/store/nzkpp316vdjm24p99s8nm7qqb8rjh02w-python3.12-dbt-snowflake-1.10.2 \
  /nix/store/zf3lchhnz4ngw0hq9ablkia4kvimplwi-python3.12-dbt-snowflake-1.10.2-dist \
  /nix/store/r8l0fkas39pmbyrxg256412fs1r7yjwa-python3.13-dbt-adapters-1.16.7 \
  /nix/store/25hg1hn3b4x3wir8bqjzapgwqlxv143q-python3.13-dbt-adapters-1.16.7-dist \
  /nix/store/1vaywfkn0qwxwjslar9jxf57i2200xk9-python3.13-dbt-common-1.36.0-unstable-2025-11-10 \
  /nix/store/nb1z5l8yp2rpl4hjj02zc79b85vhim5z-python3.13-dbt-common-1.36.0-unstable-2025-11-10-dist \
  /nix/store/b63qmqvrni8k3h1s9ygizpsc5kl6d386-python3.13-dbt-postgres-1.9.0 \
  /nix/store/60mixvckc3qkfzfv6jw480vkncyi1hnb-python3.13-dbt-postgres-1.9.0-dist \
  /nix/store/c8mm84c3xh3drfl4gi9xk0vbcj277adk-python3.13-dbt-redshift-1.9.0 \
  /nix/store/n6jzqb5pr9ray8y33fps54kkmg90imxb-python3.13-dbt-redshift-1.9.0-dist \
  /nix/store/dkw733drfrjqqc9knj0vmlpisbmahhx6-python3.13-dbt-snowflake-1.10.2 \
  /nix/store/pz89z53mxp8lm6fb8sqmbzibgkvnkwlp-python3.13-dbt-snowflake-1.10.2-dist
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
