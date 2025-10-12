From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] duckdb: 1.3.2 -> 1.4.1; python3Packages.duckdb: 1.3.2 -> 1.4.1; python3Packages.{sqlglot,narwhals,frictionless}: fixes
Date: Sun, 12 Oct 2025 20:23:38 +0000
Message-ID: <444225.c3395321324@nixpkgs.nixlore.dev>
In-Reply-To: <444225@nixpkgs.nixlore.dev>
References: <444225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444225#issuecomment-3395321324
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444225 -p duckdb -p python312Packages.duckdb -p python313Packages.duckdb`
Commit: [`df4d8fd3c126da0794e4bda136b83674afe52ee5`](https://github.com/NixOS/nixpkgs/commit/df4d8fd3c126da0794e4bda136b83674afe52ee5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/df4d8fd3c126da0794e4bda136b83674afe52ee5..pull/444225/head))
Merge: [`ffd42e6c10dd5547ca5632ae41dafc493d358b9f`](https://github.com/NixOS/nixpkgs/commit/ffd42e6c10dd5547ca5632ae41dafc493d358b9f)

Logs: https://github.com/cameronraysmith/nixpkgs-review-gha/actions/runs/18447550021

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444225-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/p5p66ablssxzggca0f8kggclbkr9k3y9-duckdb-1.4.1 \
  /nix/store/wnrwrzzdgg0sw3q77afgsam8m0bxxj4c-duckdb-1.4.1-dev \
  /nix/store/iyc050wwsfiq4br7a9fy874lshnhs66r-duckdb-1.4.1-lib \
  /nix/store/2i48wsyklbq9g3fdva1rwyink1vwv57s-python3.12-duckdb-1.4.1 \
  /nix/store/1ikqnz66jrbck7v9xvjhjqdna34m2nlw-python3.12-duckdb-1.4.1-dist \
  /nix/store/al6x0h0k41vz0rizb9mb200vpfc5x4q0-python3.13-duckdb-1.4.1 \
  /nix/store/1sb9hb7l7gvpmnshssa7lb4k155ndzxf-python3.13-duckdb-1.4.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-444225-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/g3fabk5lrn4nkqi09psqblzgs8fz3w2q-duckdb-1.4.1 \
  /nix/store/37a0r5zqhh7aggnqp25p66h9ix4m4sbx-duckdb-1.4.1-dev \
  /nix/store/ryckay4xf5bnfnrl2c2mylnghp10n504-duckdb-1.4.1-lib \
  /nix/store/dbnqf6lapbqafad29jhjzhjj963w509w-python3.12-duckdb-1.4.1 \
  /nix/store/kg68n15jbv5zmzlxbpph5jybaac43yp2-python3.12-duckdb-1.4.1-dist \
  /nix/store/whi76hzq7kl4961g16q67xqx6ac5bfy0-python3.13-duckdb-1.4.1 \
  /nix/store/n5afa190hcrgnrxkdcjnwl2mmklpkiqf-python3.13-duckdb-1.4.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-444225-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/wifzcqy3xwvpqsgh119xhzwzpd2m7qbl-duckdb-1.4.1 \
  /nix/store/jzdvqynbi599plgby1yairvx9mpz69yc-duckdb-1.4.1-dev \
  /nix/store/7bgwbf0z8cc7gkcsrgkm38ixrp977008-duckdb-1.4.1-lib \
  /nix/store/6pljr3r6hgv1mac80vq6w330xlizyqfb-python3.12-duckdb-1.4.1 \
  /nix/store/635rw85fn0y50makj3zkv145swr8spj9-python3.12-duckdb-1.4.1-dist \
  /nix/store/hlixkzl87ddhaaisgpkzm409pl8m1hk8-python3.13-duckdb-1.4.1 \
  /nix/store/qzyc4jwvxpniy0691ddjq2vihq994q8b-python3.13-duckdb-1.4.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-444225-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/qvaaqz8mscsgarafvmac4q40s4gj1w7n-duckdb-1.4.1 \
  /nix/store/qgfffwjr8lj090xsnwn69cmcml0gb54h-duckdb-1.4.1-dev \
  /nix/store/bxv81pbc40mjnr7f9gv082xy1p5dx3xh-duckdb-1.4.1-lib \
  /nix/store/jq77a5rmq2nk0cswm34bzfcnrx5wpmsy-python3.12-duckdb-1.4.1 \
  /nix/store/pg1hp5im13z1shvjfpafd6pi878y2crq-python3.12-duckdb-1.4.1-dist \
  /nix/store/8fmc55k9km910gwzf6f6s0dswg62ndws-python3.13-duckdb-1.4.1 \
  /nix/store/dw2sbjw79zz1asr0jfkjirn2irsr8mpz-python3.13-duckdb-1.4.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 7 packages built:

- duckdb
- duckdb.dev (duckdb.dev.dev, duckdb.dev.lib)
- duckdb.lib (duckdb.lib.dev, duckdb.lib.lib)
- python312Packages.duckdb
- python312Packages.duckdb.dist (python312Packages.duckdb.dist.dist)
- python313Packages.duckdb
- python313Packages.duckdb.dist (python313Packages.duckdb.dist.dist)

---
### `aarch64-linux`

  :white_check_mark: 7 packages built:

- duckdb
- duckdb.dev (duckdb.dev.dev, duckdb.dev.lib)
- duckdb.lib (duckdb.lib.dev, duckdb.lib.lib)
- python312Packages.duckdb
- python312Packages.duckdb.dist (python312Packages.duckdb.dist.dist)
- python313Packages.duckdb
- python313Packages.duckdb.dist (python313Packages.duckdb.dist.dist)

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- duckdb
- duckdb.dev (duckdb.dev.dev, duckdb.dev.lib)
- duckdb.lib (duckdb.lib.dev, duckdb.lib.lib)
- python312Packages.duckdb
- python312Packages.duckdb.dist (python312Packages.duckdb.dist.dist)
- python313Packages.duckdb
- python313Packages.duckdb.dist (python313Packages.duckdb.dist.dist)

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- duckdb
- duckdb.dev (duckdb.dev.dev, duckdb.dev.lib)
- duckdb.lib (duckdb.lib.dev, duckdb.lib.lib)
- python312Packages.duckdb
- python312Packages.duckdb.dist (python312Packages.duckdb.dist.dist)
- python313Packages.duckdb
- python313Packages.duckdb.dist (python313Packages.duckdb.dist.dist)
