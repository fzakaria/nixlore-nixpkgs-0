From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314Packages.mwdblib: 4.6.0 -> 4.7.0
Date: Wed, 11 Feb 2026 20:40:04 +0000
Message-ID: <489455.c3887061233@nixpkgs.nixlore.dev>
In-Reply-To: <489455@nixpkgs.nixlore.dev>
References: <489455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489455#issuecomment-3887061233
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 489455`
Commit: [`5ad579d210d7574c6c65c062319ddef7b5f3ca9b`](https://github.com/NixOS/nixpkgs/commit/5ad579d210d7574c6c65c062319ddef7b5f3ca9b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5ad579d210d7574c6c65c062319ddef7b5f3ca9b..pull/489455/head))
Merge: [`6c6f9709e237f918bc12fed55d63c10e6d363db1`](https://github.com/NixOS/nixpkgs/commit/6c6f9709e237f918bc12fed55d63c10e6d363db1)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21922057492

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-489455-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3ask2yq59m3grfac04srksj880d00w0y-python3.13-karton-mwdb-reporter-1.3.0 \
  /nix/store/6rlqbhq9wjf19jp970glxcbym9abkjxh-python3.13-karton-mwdb-reporter-1.3.0-dist \
  /nix/store/9ssa1fkfs2mxj093zsahjr2hsx79mjpi-python3.13-mwdblib-4.7.0 \
  /nix/store/7l1q9kgjbrqi8qy0yxhw16c9xi11iman-python3.13-mwdblib-4.7.0-dist \
  /nix/store/b7hk88czixkb6d8akxdy8mgjqmnw1i52-python3.14-mwdblib-4.7.0 \
  /nix/store/6py0npmy8fy51p234vlgyajlfya20k03-python3.14-mwdblib-4.7.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-489455-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ndhl6lswiwjwp5xnwp5vq6x28vc5b5b1-python3.13-karton-mwdb-reporter-1.3.0 \
  /nix/store/8348zmbnr6yrvcx0mvnycrvwhrsc9s9r-python3.13-karton-mwdb-reporter-1.3.0-dist \
  /nix/store/if8d4c87rs28rjksj1h5l5phc4l8ccpr-python3.13-mwdblib-4.7.0 \
  /nix/store/lsv2aqf3jxz82m9m2wj2ayzwggwkd5vm-python3.13-mwdblib-4.7.0-dist \
  /nix/store/vszg5i30jmqsg2v0ds00zv5n27xv06la-python3.14-mwdblib-4.7.0 \
  /nix/store/684ji6ydiibxipz4mzlbpk0gdkrvyx75-python3.14-mwdblib-4.7.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-489455-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/sk6njzjymd23qjhaqz6pxcr16d3mccli-python3.13-karton-mwdb-reporter-1.3.0 \
  /nix/store/56d43j1w19bmiq07cmhbiqgdxpgh3h4j-python3.13-karton-mwdb-reporter-1.3.0-dist \
  /nix/store/dr9ix19ydyy650jwpfylp1k7njs9rn76-python3.13-mwdblib-4.7.0 \
  /nix/store/v24v568plcfmn4w1my3zw158mb765fip-python3.13-mwdblib-4.7.0-dist \
  /nix/store/hjvvcyyrikgx6ph20shw7238sn946zvs-python3.14-mwdblib-4.7.0 \
  /nix/store/hip4lc1b3ls8kf2r2g7pjfaa18g3kppw-python3.14-mwdblib-4.7.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-489455-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/v9kv78x3f1f82k3yk1l0gaci6giijb37-python3.13-karton-mwdb-reporter-1.3.0 \
  /nix/store/8qkvk8arvlg0ylq56gcwh6v5f266g5f2-python3.13-karton-mwdb-reporter-1.3.0-dist \
  /nix/store/yn2xl6gawqdg5q0mjrqywlyany6857pl-python3.13-mwdblib-4.7.0 \
  /nix/store/zw67vr257ll3rlv95rnzjsx7j72kpyci-python3.13-mwdblib-4.7.0-dist \
  /nix/store/i0xayj9sdkc92kif5smzg2rx963p2xnw-python3.14-mwdblib-4.7.0 \
  /nix/store/gifhdmzxisw7sncl3p2pvg75fc68a8ms-python3.14-mwdblib-4.7.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.karton-mwdb-reporter
- python313Packages.karton-mwdb-reporter.dist
- python313Packages.mwdblib
- python313Packages.mwdblib.dist
- python314Packages.mwdblib
- python314Packages.mwdblib.dist

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- python313Packages.karton-mwdb-reporter
- python313Packages.karton-mwdb-reporter.dist
- python313Packages.mwdblib
- python313Packages.mwdblib.dist
- python314Packages.mwdblib
- python314Packages.mwdblib.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- python313Packages.karton-mwdb-reporter
- python313Packages.karton-mwdb-reporter.dist
- python313Packages.mwdblib
- python313Packages.mwdblib.dist
- python314Packages.mwdblib
- python314Packages.mwdblib.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- python313Packages.karton-mwdb-reporter
- python313Packages.karton-mwdb-reporter.dist
- python313Packages.mwdblib
- python313Packages.mwdblib.dist
- python314Packages.mwdblib
- python314Packages.mwdblib.dist
