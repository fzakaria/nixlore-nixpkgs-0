From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] zeekscript: set updateScript to use VERSION file, 1.3.2-unstable-2025-11-10 -> 1.3.2-61
Date: Sat, 13 Dec 2025 00:10:52 +0000
Message-ID: <470282.c3648567949@nixpkgs.nixlore.dev>
In-Reply-To: <470282@nixpkgs.nixlore.dev>
References: <470282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470282#issuecomment-3648567949
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 470282`
Commit: [`ca6373a952789fb3feba0590d69ec2517bb64560`](https://github.com/NixOS/nixpkgs/commit/ca6373a952789fb3feba0590d69ec2517bb64560) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ca6373a952789fb3feba0590d69ec2517bb64560..pull/470282/head))
Merge: [`0cf7e9527181ba3b6093e75b2c2ee5ceac30ea46`](https://github.com/NixOS/nixpkgs/commit/0cf7e9527181ba3b6093e75b2c2ee5ceac30ea46)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20183377989

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470282-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/l0d4iasrngmz2vlpjra99849bqz6x0if-zeekscript-1.3.2-61 \
  /nix/store/pyrsis17x2ja4wcdy60lkq339fsr07w3-zeekscript-1.3.2-61-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470282-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/mfy7zhgpgdvh2vb6iyjvs369qmj0vpjg-zeekscript-1.3.2-61 \
  /nix/store/gz2452xlsdqwnxxnwzhz24x5jix4x2g9-zeekscript-1.3.2-61-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470282-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3m0gj3r2rj5zw3np8jzqj777x1vljwm9-zeekscript-1.3.2-61 \
  /nix/store/y5mc9blxhz6bn7kzvs43za5kb9qakw1a-zeekscript-1.3.2-61-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470282-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lljr7mnr3i3s3f820q2s2ldlr2nssa2g-zeekscript-1.3.2-61 \
  /nix/store/9kr8w9zpmbyfw7pmbxcc71xq51ivlizc-zeekscript-1.3.2-61-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- zeekscript
- zeekscript.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- zeekscript
- zeekscript.dist

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- zeekscript
- zeekscript.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- zeekscript
- zeekscript.dist
