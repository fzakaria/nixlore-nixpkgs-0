From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.indevolt-api: 1.2.3 -> 1.6.0
Date: Sun, 26 Apr 2026 19:57:25 +0000
Message-ID: <513744.c4322874982@nixpkgs.nixlore.dev>
In-Reply-To: <513744@nixpkgs.nixlore.dev>
References: <513744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513744#issuecomment-4322874982
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513744`
Commit: [`a41c3fc0571964b487822420ad87372bcebf2da2`](https://github.com/NixOS/nixpkgs/commit/a41c3fc0571964b487822420ad87372bcebf2da2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a41c3fc0571964b487822420ad87372bcebf2da2..pull/513744/head))
Merge: [`d8ad0ef58b6829ae58f1fca09fb034c7d36ff64b`](https://github.com/NixOS/nixpkgs/commit/d8ad0ef58b6829ae58f1fca09fb034c7d36ff64b)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24965544445

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513744-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/b7rsysn0l8xn8nx8s22n709qlpq1lc36-python3.13-indevolt-api-1.6.0 \
  /nix/store/b67hdxv9mlwa2lnxjxpl4mhsam92yshc-python3.13-indevolt-api-1.6.0-dist \
  /nix/store/9fkrpl1cxdcxy6z20d8z9smk1wy49whq-python3.14-indevolt-api-1.6.0 \
  /nix/store/lf01v0pcm29wxja5s6fg9fv7n45chnsk-python3.14-indevolt-api-1.6.0-dist \
  /nix/store/hmfbxhb70s0b4pc2n1a2wjx0l17138pp-homeassistant-test-indevolt-2026.4.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513744-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/dyqarksrijmkn4dnwwmgy293xn5w5k22-python3.13-indevolt-api-1.6.0 \
  /nix/store/5pp0jqkf382lc6wx7javpbx7vfpywr2y-python3.13-indevolt-api-1.6.0-dist \
  /nix/store/ys6xxln9vyyj815jncp00mlfr87d8bw6-python3.14-indevolt-api-1.6.0 \
  /nix/store/hh4hn2sj4qj4zl4azywan2g00gqyc9qw-python3.14-indevolt-api-1.6.0-dist \
  /nix/store/nbhmm5ccwb8p87rkk396knh904xynvmp-homeassistant-test-indevolt-2026.4.4
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513744-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rbcsxfm474ssssdjwz7xqpw704bb0vzp-python3.13-indevolt-api-1.6.0 \
  /nix/store/yhdy04r2xhcbrn6az9hhmf4anfz1k96f-python3.13-indevolt-api-1.6.0-dist \
  /nix/store/9hh3wisvqdajsnm69hzprxzk5wd3c6wb-python3.14-indevolt-api-1.6.0 \
  /nix/store/6073pfh55c4hss6kdrgkjb67mznk9h6h-python3.14-indevolt-api-1.6.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513744-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/fz6bk9sch29gd1g3d79biax4vxbxg5ci-python3.13-indevolt-api-1.6.0 \
  /nix/store/2lnaksaf7xz6kzf6kh4a66sh1an7i49k-python3.13-indevolt-api-1.6.0-dist \
  /nix/store/407w5d1b7jw1d9h2slwbzckhygfn919w-python3.14-indevolt-api-1.6.0 \
  /nix/store/q20q0wfy9jcpzpssn5ylasy4lzbiv2rb-python3.14-indevolt-api-1.6.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.indevolt-api
- python313Packages.indevolt-api.dist
- python314Packages.indevolt-api
- python314Packages.indevolt-api.dist
- tests.home-assistant-components.indevolt

---
### `aarch64-linux`

  :white_check_mark: 5 packages built:

- python313Packages.indevolt-api
- python313Packages.indevolt-api.dist
- python314Packages.indevolt-api
- python314Packages.indevolt-api.dist
- tests.home-assistant-components.indevolt

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.indevolt-api
- python313Packages.indevolt-api.dist
- python314Packages.indevolt-api
- python314Packages.indevolt-api.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.indevolt-api
- python313Packages.indevolt-api.dist
- python314Packages.indevolt-api
- python314Packages.indevolt-api.dist
