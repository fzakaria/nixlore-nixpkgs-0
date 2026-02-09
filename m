From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] irrd: 4.5.0b2 -> 4.5.0
Date: Mon, 09 Feb 2026 00:20:28 +0000
Message-ID: <488417.c3868655785@nixpkgs.nixlore.dev>
In-Reply-To: <488417@nixpkgs.nixlore.dev>
References: <488417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488417#issuecomment-3868655785
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488417`
Commit: [`da00d9fd55fda1d222ff174db2ef26908c6d6afe`](https://github.com/NixOS/nixpkgs/commit/da00d9fd55fda1d222ff174db2ef26908c6d6afe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/da00d9fd55fda1d222ff174db2ef26908c6d6afe..pull/488417/head))
Merge: [`dad5d9ba0c505841b644ff5347483c7735e6b2e4`](https://github.com/NixOS/nixpkgs/commit/dad5d9ba0c505841b644ff5347483c7735e6b2e4)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21808054161

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-488417-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bzplm4fm2ksbj584mz8a30csydxp1z5a-python3.13-irrd-4.5.0 \
  /nix/store/spirxl8ab0cazxly49bka04zh22g5z6b-python3.13-irrd-4.5.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-488417-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/91pf1msjprkxd8giqqg6hjhawlcz2xi2-python3.13-irrd-4.5.0 \
  /nix/store/g00ba21k2wbzxgj5zxdwvwwclxp9sl2k-python3.13-irrd-4.5.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- irrd
- irrd.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- irrd
- irrd.dist

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
