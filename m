From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pvsneslib: fix build
Date: Tue, 24 Mar 2026 00:55:39 +0000
Message-ID: <502877.c4114679208@nixpkgs.nixlore.dev>
In-Reply-To: <502877@nixpkgs.nixlore.dev>
References: <502877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502877#issuecomment-4114679208
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502877`
Commit: [`81d08b43d36e0abb6f46f62837a344800c6384c6`](https://github.com/NixOS/nixpkgs/commit/81d08b43d36e0abb6f46f62837a344800c6384c6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/81d08b43d36e0abb6f46f62837a344800c6384c6..pull/502877/head))
Merge: [`23238634011dc43174fff3eea8dbc4cc21a09ffe`](https://github.com/NixOS/nixpkgs/commit/23238634011dc43174fff3eea8dbc4cc21a09ffe)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/23467550510

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502877-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/06yg2ghgwjg0as1nqx4bg8c3m9rsqgrr-pvsneslib-4.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-502877-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rqj7w59rrymwchwr74jffva1azpw5nwb-pvsneslib-4.2.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-502877-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/m3zhv926pgz9f52mif4cnm9q48xr5gxx-pvsneslib-4.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- pvsneslib

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- pvsneslib

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- pvsneslib

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- pvsneslib

---

Error logs: `aarch64-darwin`

pvsneslib
<pre>Binary  directory   /usr/local/bin
TinyCC directory    /usr/local/lib/tcc
Library directory   /usr/local/lib
Include directory   /usr/local/include
Manual directory    /usr/local/man
Doc directory       /usr/local/share/doc/tcc
Target root prefix
Source path      /nix/build/nix-42471-1850277103/source/compiler/tcc
C compiler       gcc
CPU              arm64
Big Endian       no
gprof enabled    no
cross compilers  no
use libgcc       no
Creating config.mak and config.h
config.mak:2: *** missing separator.  Stop.
make[2]: Leaving directory &#x27;/nix/build/nix-42471-1850277103/source/compiler/tcc&#x27;
make[1]: *** [Makefile:50: tcc-clean] Error 2
make[1]: Leaving directory &#x27;/nix/build/nix-42471-1850277103/source/compiler&#x27;
make: *** [Makefile:51: clean] Error 2</pre>
