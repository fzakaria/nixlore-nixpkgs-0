From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] shaka-packager: 3.4.2 -> 3.7.0
Date: Sat, 21 Mar 2026 03:23:05 +0000
Message-ID: <501826.c4102023336@nixpkgs.nixlore.dev>
In-Reply-To: <501826@nixpkgs.nixlore.dev>
References: <501826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501826#issuecomment-4102023336
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501826  -a shaka-packager.passthru.tests`
Commit: [`0465b5f5396a8ed038f898a70b7b02531ca73354`](https://github.com/NixOS/nixpkgs/commit/0465b5f5396a8ed038f898a70b7b02531ca73354) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0465b5f5396a8ed038f898a70b7b02531ca73354..pull/501826/head))
Merge: [`d94895ed8d57ab9adbac9d8c52751cb156466b55`](https://github.com/NixOS/nixpkgs/commit/d94895ed8d57ab9adbac9d8c52751cb156466b55)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23370633154

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501826-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6x2zz45i5h156xnrdzibc3vic4p06scr-dash-mpd-cli-0.2.27 \
  /nix/store/4g3aq4gwgisnd03lsnn9g35swrv6y6x3-shaka-packager-3.7.0 \
  /nix/store/49vnmkzxsa1fv6dfxv4f0f8piaxply97-shaka-packager-3.7.0-test-version
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501826-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ypdjmbrb0j5vxrbxnc1h82mhl5v971vp-dash-mpd-cli-0.2.27 \
  /nix/store/sqv7xqbqplnki1ifkp81xasbwp8819zz-shaka-packager-3.7.0 \
  /nix/store/p8df7fi6j9ljf4vpigxjyszh6pj197kv-shaka-packager-3.7.0-test-version
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501826-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/szgh4bvq37rqsdmq8fccpxav0p3lqap7-dash-mpd-cli-0.2.27 \
  /nix/store/6xbyzzj1nm33x70i8xr6snkwnkmhhbbl-shaka-packager-3.7.0 \
  /nix/store/mapna9amvy3152nrvy99v8vh92kq3096-shaka-packager-3.7.0-test-version
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-501826-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jdsfp7yhxv08g22v09b9nffnlzjgykhj-dash-mpd-cli-0.2.27 \
  /nix/store/by8rz4w8f56zpigasym383ra101rqzk7-shaka-packager-3.7.0 \
  /nix/store/cfpiqsjndknwkixas17z24bk36za2zaf-shaka-packager-3.7.0-test-version
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- dash-mpd-cli
- shaka-packager
- shaka-packager.passthru.tests.version

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- dash-mpd-cli
- shaka-packager
- shaka-packager.passthru.tests.version

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- dash-mpd-cli
- shaka-packager
- shaka-packager.passthru.tests.version

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 3 packages built:

- dash-mpd-cli
- shaka-packager
- shaka-packager.passthru.tests.version
