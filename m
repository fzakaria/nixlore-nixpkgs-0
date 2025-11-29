From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zeekscript: set updateScript to use VERSION file, 1.3.2-unstable-2025-11-10 -> 1.3.2-61
Date: Sat, 29 Nov 2025 16:21:54 +0000
Message-ID: <466301.c3591783721@nixpkgs.nixlore.dev>
In-Reply-To: <466301@nixpkgs.nixlore.dev>
References: <466301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466301#issuecomment-3591783721
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466301`
Commit: [`ee3193c009e8fca78b7f5c6762bfd6004d50ae5c`](https://github.com/NixOS/nixpkgs/commit/ee3193c009e8fca78b7f5c6762bfd6004d50ae5c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ee3193c009e8fca78b7f5c6762bfd6004d50ae5c..pull/466301/head))
Merge: [`3dd0727e584334265d90d193a2c773fbf03bc87a`](https://github.com/NixOS/nixpkgs/commit/3dd0727e584334265d90d193a2c773fbf03bc87a)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19786281119

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466301-x86_64-linux \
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
nix-store -r --add-root nixpkgs-pr-466301-aarch64-linux \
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
nix-store -r --add-root nixpkgs-pr-466301-x86_64-darwin \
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
nix-store -r --add-root nixpkgs-pr-466301-aarch64-darwin \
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
