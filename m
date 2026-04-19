From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] duckdb: 1.5.1 -> 1.5.2
Date: Sun, 19 Apr 2026 17:24:53 +0000
Message-ID: <511398.c4276428417@nixpkgs.nixlore.dev>
In-Reply-To: <511398@nixpkgs.nixlore.dev>
References: <511398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511398#issuecomment-4276428417
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 511398 -p duckdb -p python313Packages.duckdb -p python314Packages.duckdb -p python313Packages.ibis-framework -p python314Packages.ibis-framework`
Commit: [`17fa4476062f8abf712c27590679a76c24952b21`](https://github.com/NixOS/nixpkgs/commit/17fa4476062f8abf712c27590679a76c24952b21) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/17fa4476062f8abf712c27590679a76c24952b21..pull/511398/head))
Merge: [`c2920212ea0a82bc323d3aae7467272f7d6f3652`](https://github.com/NixOS/nixpkgs/commit/c2920212ea0a82bc323d3aae7467272f7d6f3652)

Logs: https://github.com/cameronraysmith/nixpkgs-review-gha/actions/runs/24633248878

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511398-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/blv29jp8aq1i726r0a7grxll4022symr-duckdb-1.5.2 \
  /nix/store/f8xbgl1zkdnlc888a5x24z2q3bzlmxri-duckdb-1.5.2-dev \
  /nix/store/dk9djfc1pbsgcr030sb8vk159c7yg8vr-duckdb-1.5.2-lib \
  /nix/store/z0d44x6yy92z9pbqp8nwqpmaisfw23z2-python3.13-duckdb-1.5.2 \
  /nix/store/7rpm1q72511gmljmz7nazpv19qxygz02-python3.13-duckdb-1.5.2-dist \
  /nix/store/y3ki1ya47vw2csnkxix76fqns7iai2l9-python3.13-ibis-framework-12.0.0 \
  /nix/store/w181njd00afvs7gd3qkp897imz0cjjnm-python3.13-ibis-framework-12.0.0-dist \
  /nix/store/wq3psaqj1s7ms0viz6pvzb59icrmmw03-python3.14-duckdb-1.5.2 \
  /nix/store/jv5rx8a7ssj6b5jfgc11v95bibh8rckv-python3.14-duckdb-1.5.2-dist \
  /nix/store/hf9b5cpb2cpzkyf09500kjzgbb1rllbc-python3.14-ibis-framework-12.0.0 \
  /nix/store/gzagazs8k6x9y49k35xj0cxlxy78xbl5-python3.14-ibis-framework-12.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-511398-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/y3xrf8m6ra5p06q4728nz0xiyc2n913c-duckdb-1.5.2 \
  /nix/store/clszjirjp6ivhfgzfxigbwfwpb2y4vf9-duckdb-1.5.2-dev \
  /nix/store/g2ir7hb1hqsnzkghav5qh47wn9n8q8ic-duckdb-1.5.2-lib \
  /nix/store/gfyxgc6sg7mik5gp0l6nym936yls899k-python3.13-duckdb-1.5.2 \
  /nix/store/5qmsi6qvgg559j9w6zhkz440q0l8d3vr-python3.13-duckdb-1.5.2-dist \
  /nix/store/m02xkddh990mih1a0n5vhhwrmzk471r9-python3.13-ibis-framework-12.0.0 \
  /nix/store/22vnrgcasv92zarziz6brsazg1ma7aqp-python3.13-ibis-framework-12.0.0-dist \
  /nix/store/y1pfwk657gm3l2jz1p6cqp2z7jpxy30r-python3.14-duckdb-1.5.2 \
  /nix/store/pmg4ifvphgm3aa89s4d5772i347imd7m-python3.14-duckdb-1.5.2-dist \
  /nix/store/yp2fgi6ys6n922m244z314cspfd9dpsn-python3.14-ibis-framework-12.0.0 \
  /nix/store/dnj7rlfc7wkkngll5kqnlply990257xi-python3.14-ibis-framework-12.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-511398-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/irq6k5rjalbk89xf8w8l7m3x8s3zmb8w-duckdb-1.5.2 \
  /nix/store/z009bbjasz5x4zipxfnq57j7v63sf210-duckdb-1.5.2-dev \
  /nix/store/aprzls3xvy6sn699pyk4hqavlj6x07lm-duckdb-1.5.2-lib \
  /nix/store/hq4jvccp55g10f4ckq5j4lxj5lcinlbn-python3.13-duckdb-1.5.2 \
  /nix/store/r4vs61nv6gfw5bv659q63mba8r2aflc9-python3.13-duckdb-1.5.2-dist \
  /nix/store/vgdl4c9rcpa3b58gfqyvvx5blfm6lxwz-python3.13-ibis-framework-12.0.0 \
  /nix/store/zp3li9jslh8567xa6sc1f43al1b9962p-python3.13-ibis-framework-12.0.0-dist \
  /nix/store/iln7wzq7d3r0zybzp9l2s3dq7xl25ia5-python3.14-duckdb-1.5.2 \
  /nix/store/ppf3m7b0a5byald753sxq41q7im4xvxa-python3.14-duckdb-1.5.2-dist \
  /nix/store/913izhv9wjqi9flxrhcmr3r24m7pybk5-python3.14-ibis-framework-12.0.0 \
  /nix/store/qjyklb2xvk9wwbmd55v9axk1sw01z7qg-python3.14-ibis-framework-12.0.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 11 packages built:

- duckdb
- duckdb.dev (duckdb.dev.dev, duckdb.dev.lib)
- duckdb.lib (duckdb.lib.dev, duckdb.lib.lib)
- python313Packages.duckdb
- python313Packages.duckdb.dist (python313Packages.duckdb.dist.dist)
- python313Packages.ibis-framework
- python313Packages.ibis-framework.dist (python313Packages.ibis-framework.dist.dist)
- python314Packages.duckdb
- python314Packages.duckdb.dist (python314Packages.duckdb.dist.dist)
- python314Packages.ibis-framework
- python314Packages.ibis-framework.dist (python314Packages.ibis-framework.dist.dist)

---
### `aarch64-linux`

  :white_check_mark: 11 packages built:

- duckdb
- duckdb.dev (duckdb.dev.dev, duckdb.dev.lib)
- duckdb.lib (duckdb.lib.dev, duckdb.lib.lib)
- python313Packages.duckdb
- python313Packages.duckdb.dist (python313Packages.duckdb.dist.dist)
- python313Packages.ibis-framework
- python313Packages.ibis-framework.dist (python313Packages.ibis-framework.dist.dist)
- python314Packages.duckdb
- python314Packages.duckdb.dist (python314Packages.duckdb.dist.dist)
- python314Packages.ibis-framework
- python314Packages.ibis-framework.dist (python314Packages.ibis-framework.dist.dist)

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 11 packages built:

- duckdb
- duckdb.dev (duckdb.dev.dev, duckdb.dev.lib)
- duckdb.lib (duckdb.lib.dev, duckdb.lib.lib)
- python313Packages.duckdb
- python313Packages.duckdb.dist (python313Packages.duckdb.dist.dist)
- python313Packages.ibis-framework
- python313Packages.ibis-framework.dist (python313Packages.ibis-framework.dist.dist)
- python314Packages.duckdb
- python314Packages.duckdb.dist (python314Packages.duckdb.dist.dist)
- python314Packages.ibis-framework
- python314Packages.ibis-framework.dist (python314Packages.ibis-framework.dist.dist)
