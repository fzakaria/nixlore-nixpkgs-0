From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] treewide: move NIX_CFLAGS_LINK vars into env for structuredAttrs
Date: Wed, 25 Feb 2026 22:49:50 +0000
Message-ID: <492176.c3962603812@nixpkgs.nixlore.dev>
In-Reply-To: <492176@nixpkgs.nixlore.dev>
References: <492176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492176#issuecomment-3962603812
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds without sandboxing :)

## `nixpkgs-review` result for [#492176](https://github.com/NixOS/nixpkgs/pull/492176)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 492176`
Commit: [`87d79ab310b1f73c74c55c833a51a28461654cc5`](https://github.com/NixOS/nixpkgs/commit/87d79ab310b1f73c74c55c833a51a28461654cc5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/87d79ab310b1f73c74c55c833a51a28461654cc5..pull/492176/head))
Merge: [`d6d03211caea6760084866f8c5ef5d62da951545`](https://github.com/NixOS/nixpkgs/commit/d6d03211caea6760084866f8c5ef5d62da951545)

Logs: https://github.com/gepbird/nixpkgs-review-gha/actions/runs/22414627329

Download packages from cache:

- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-492176-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/4h1l7qmggzaic8mvm82p5q8dd4rqsn2i-onionshare-cli-2.6.3 \
  /nix/store/sjs79kmnrx6cw2pk18bhs4ncmqdyc47l-onionshare-cli-2.6.3-dist \
  /nix/store/dii3vgc7x09hd1s3db7is2384mkzbf47-tor-0.4.9.5 \
  /nix/store/6llf7gdf3cimg8mx79w921hbcv8ymsmx-tor-0.4.9.5-geoip
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-492176-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://gepbird-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  gepbird-nixpkgs-review-gha.cachix.org-1:DXx7aJqJyRfrgSacf/SSVzEaPbrH3lych7ti/zUBol4=
  ' \
  /nix/store/sdl54khyyr8xbirdaaa8zfrxjihjy05v-onionshare-cli-2.6.3 \
  /nix/store/x3zxcy3hspjc45fxaphch37pc4lwwpsm-onionshare-cli-2.6.3-dist \
  /nix/store/w7dyy6079lshnlygvirck4c46ks636d7-tor-0.4.9.5 \
  /nix/store/g0qfqxpdz05d8v5df3yyalvqf9l2z439-tor-0.4.9.5-geoip
```
---
### `x86_64-darwin` (sandbox = false)

  :white_check_mark: 4 packages built:

- onionshare
- onionshare.dist
- tor
- tor.geoip

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 4 packages built:

- onionshare
- onionshare.dist
- tor
- tor.geoip
