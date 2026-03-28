From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rrootage: fix for GCC 15
Date: Sat, 28 Mar 2026 02:55:15 +0000
Message-ID: <503446.c4146460584@nixpkgs.nixlore.dev>
In-Reply-To: <503446@nixpkgs.nixlore.dev>
References: <503446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503446#issuecomment-4146460584
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503446`
Commit: [`6914adb9e877e446f42ac65b5586311d1e0da77b`](https://github.com/NixOS/nixpkgs/commit/6914adb9e877e446f42ac65b5586311d1e0da77b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6914adb9e877e446f42ac65b5586311d1e0da77b..pull/503446/head))
Merge: [`1ba82503fd11aa1bca21aafdea8c59402b72f423`](https://github.com/NixOS/nixpkgs/commit/1ba82503fd11aa1bca21aafdea8c59402b72f423)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23675857741

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503446-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/si98jcm8rg4pk5k89hc5yzc1w6x31hvf-rrootage-0.23a
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503446-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/52pvwa2khis6543ag02qs5rhb5gcz4ai-rrootage-0.23a
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- rrootage

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- rrootage

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
