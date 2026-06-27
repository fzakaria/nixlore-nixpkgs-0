From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cssbeautifier: 1.15.4 -> 2.0.1
Date: Sat, 27 Jun 2026 04:15:04 +0000
Message-ID: <535895.c4815179424@nixpkgs.nixlore.dev>
In-Reply-To: <535895@nixpkgs.nixlore.dev>
References: <535895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535895#issuecomment-4815179424
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`620301f`](https://github.com/Defelo/nixpkgs-review-gha/commit/620301f0c7cab80fc75b3bd4ac8e05d5c8e1d561))

Command: `nixpkgs-review pr 535895`
Commit: [`357a443f0930174ff669723133c93a62908b2853`](https://github.com/NixOS/nixpkgs/commit/357a443f0930174ff669723133c93a62908b2853) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/357a443f0930174ff669723133c93a62908b2853..pull/535895/head))
Merge: [`751c942658aa9d674ad1b4e9fec372d57a96fa87`](https://github.com/NixOS/nixpkgs/commit/751c942658aa9d674ad1b4e9fec372d57a96fa87)

Triggered by @applePrincess (17154507)
Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/28278118062/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/lgpnmfpqbrmcppvscsgx2aqlz12ih53l-python3.13-cssbeautifier-2.0.1 \
  /nix/store/cb4yvaasw9hpwc66rpa68z3q2fq5x9s4-python3.13-cssbeautifier-2.0.1-dist \
  /nix/store/pn6ag3iy8kz2w8q6gkmlm6xv6p0kmvws-urlwatch-2.29 \
  /nix/store/629m2d1ram4adwspnhq0hraga5nbcsvj-python3.14-cssbeautifier-2.0.1 \
  /nix/store/hqs4fmp3vrwd41ydv7r24v05mlc6ywp9-djlint-1.36.4 \
  /nix/store/mrlsajnkjka3qak3rlidx0mc188pjkrs-urlwatch-2.29-dist \
  /nix/store/d6z15c0lairdz1q4pmr068rf9vpm15yv-devtoolbox-1.3.0 \
  /nix/store/srd4s6szdz7rnrf0qljyrc42gxxx7m32-style50-3.0.0 \
  /nix/store/ws2mhpchaq9yqzsdp06x4sls5x7wcz2a-djlint-1.36.4-dist \
  /nix/store/wqyczn6s9hkcdvvkqpyb4xj4126b3965-style50-3.0.0-dist \
  /nix/store/xxjjd412issnasbj1yprxbkvwanil86c-python3.14-cssbeautifier-2.0.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/804lah8hmz27w0wrg21ifq60b3f9aszn-python3.14-cssbeautifier-2.0.1-dist \
  /nix/store/f9m6v4aj7gyd4fcz3fadzyv5qxs54agj-devtoolbox-1.3.0 \
  /nix/store/j2fkn33cv1w8llihj9hqviy4810g8gvi-style50-3.0.0 \
  /nix/store/kwb209shwc5pzywks6l2d11ab51i7a9y-python3.13-cssbeautifier-2.0.1 \
  /nix/store/naphlsmjw61l161q7kdxncpxyy1mwnfl-python3.13-cssbeautifier-2.0.1-dist \
  /nix/store/hyzpsv3ivk7pz5hcrrplhrab1s8my1ca-djlint-1.36.4-dist \
  /nix/store/ph91gpfhdwh6p1r5mjm6qwc63ipg92zv-python3.14-cssbeautifier-2.0.1 \
  /nix/store/mk3n7ah2nc0dszcc9ncnblkppv1yd802-urlwatch-2.29-dist \
  /nix/store/rp1cih4z44037l6lks7rfwkrijy7bz5r-style50-3.0.0-dist \
  /nix/store/qv12qq4z1c7p838c60nkqpzddqnm4ydb-urlwatch-2.29 \
  /nix/store/zb7i4rhj3jlarh0rsr62sfid46vdqqy1-djlint-1.36.4
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/m3py7v019fqkrp1gh6r0px5xdmr451lf-python3.14-cssbeautifier-2.0.1-dist \
  /nix/store/h5q6wih1bg9h9dq2h3xvqfi28n20v85l-style50-3.0.0 \
  /nix/store/8q0pk6gyxichgxpi4yy8j0ljrzj0cyk3-python3.13-cssbeautifier-2.0.1 \
  /nix/store/xra9zxadwdl9c1xqh8cnm5nx7gd88fsz-djlint-1.36.4-dist \
  /nix/store/cl9y79csv10h04yirkmzfwcrs5ywbxmc-python3.13-cssbeautifier-2.0.1-dist \
  /nix/store/ycy4wz55rbg6zzdrnzcnr25y3k2w7a71-urlwatch-2.29-dist \
  /nix/store/jsdyvvfl34lmwijjivpy4iz9amrs7v2v-python3.14-cssbeautifier-2.0.1 \
  /nix/store/4xqpwywa4imhichz6z8kvs9av3a04sfm-urlwatch-2.29 \
  /nix/store/lrzikwfr5z5l0kljc5lp33iih0xm3837-djlint-1.36.4 \
  /nix/store/4hf2p34v789vzx44lpy56d57zpn3njxr-style50-3.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/67dqflmg3mgjnx4b8k3x73vs532v95s4-python3.13-cssbeautifier-2.0.1 \
  /nix/store/pv3xcy3c6a9adh275nha7a4b15vs8gfn-python3.14-cssbeautifier-2.0.1 \
  /nix/store/nq8fhzinh4yims01n01b79mgr4qbbqq2-djlint-1.36.4-dist \
  /nix/store/77dhjy4m7xnyl13ccja034qcgw6dycbl-style50-3.0.0 \
  /nix/store/mb5zqh0z9lycvmw3qkc7ikkzvjy3jnjg-python3.14-cssbeautifier-2.0.1-dist \
  /nix/store/ghx7g7131js9ixh7jvi58kv9njv6a2g4-style50-3.0.0-dist \
  /nix/store/2gky6ni10mc2mmw9giilwl6nxk1a5hzz-urlwatch-2.29 \
  /nix/store/jfv1c58mcn9l9jg4549yw2rk442jz44q-python3.13-cssbeautifier-2.0.1-dist \
  /nix/store/80vd3wyhq5fj7iqval0f4s6h059czb2x-urlwatch-2.29-dist \
  /nix/store/ijndwgl0417djpiym08z6q2v87k6i335-djlint-1.36.4
```
---
### `x86_64-linux`
:white_check_mark: 6 packages built:

- devtoolbox
- djlint
- python313Packages.cssbeautifier
- python314Packages.cssbeautifier
- style50
- urlwatch

---
### `aarch64-linux`
:white_check_mark: 6 packages built:

- devtoolbox
- djlint
- python313Packages.cssbeautifier
- python314Packages.cssbeautifier
- style50
- urlwatch

---
### `x86_64-darwin` (sandbox = relaxed)
:white_check_mark: 5 packages built:

- djlint
- python313Packages.cssbeautifier
- python314Packages.cssbeautifier
- style50
- urlwatch

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 5 packages built:

- djlint
- python313Packages.cssbeautifier
- python314Packages.cssbeautifier
- style50
- urlwatch
