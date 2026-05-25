From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bezier: unbreak on Darwin
Date: Mon, 25 May 2026 02:31:06 +0000
Message-ID: <523842.c4531070099@nixpkgs.nixlore.dev>
In-Reply-To: <523842@nixpkgs.nixlore.dev>
References: <523842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523842#issuecomment-4531070099
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523842`
Commit: [`3bb9a2d4e5a88c7ae233359e67c4b77517e1ec24`](https://github.com/NixOS/nixpkgs/commit/3bb9a2d4e5a88c7ae233359e67c4b77517e1ec24) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3bb9a2d4e5a88c7ae233359e67c4b77517e1ec24..pull/523842/head))
Merge: [`7f1d15e53c344933fb99f41f2d72cdf45c60afea`](https://github.com/NixOS/nixpkgs/commit/7f1d15e53c344933fb99f41f2d72cdf45c60afea)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/26379897882

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523842-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6x4lq4b9xblia66zbw1166d7m0dc00f8-python3.13-bezier-2024.6.20 \
  /nix/store/5sfn702n5x6ibjlm5rv7ljs8sjyi10kf-python3.13-bezier-2024.6.20-dist \
  /nix/store/aq1fm3pgb33zaaqwm33af00d9bp83gfb-python3.14-bezier-2024.6.20 \
  /nix/store/xs554lw5jq7gp6x6gnylxm16gk3ql8rj-python3.14-bezier-2024.6.20-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-523842-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ac1raq846r24a6mv1d4di20amqz66l30-python3.13-bezier-2024.6.20 \
  /nix/store/id4qrwg2nwy7iz3rjcppk5s2ykkiqh4v-python3.13-bezier-2024.6.20-dist \
  /nix/store/m4dbw8azycj3fjihsmhm58k1r3fn8qwq-python3.14-bezier-2024.6.20 \
  /nix/store/lyszgmh75f7sj4xa3ri1wdfji68nqhbh-python3.14-bezier-2024.6.20-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523842-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/xgwksxbdhxjbpg680qdm6vygy5ngsqqq-python3.13-bezier-2024.6.20 \
  /nix/store/rcd72fwg1n6svjhjmn650b5dawcyf8ir-python3.13-bezier-2024.6.20-dist \
  /nix/store/f167wkdzbn5s3c21yyflpihjygs1mc81-python3.14-bezier-2024.6.20 \
  /nix/store/7qanq27rz7yn94pswhswp4njndsnv23s-python3.14-bezier-2024.6.20-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-523842-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/gni07fcx7pmdh8vr8qa38h4hfhn85g10-python3.13-bezier-2024.6.20 \
  /nix/store/q24zh801mjlhjlljpnm56bss1g7xcziv-python3.13-bezier-2024.6.20-dist \
  /nix/store/vwfng4dq2gx635q7qp98jplyn12w1pi9-python3.14-bezier-2024.6.20 \
  /nix/store/41l8m8grc164dimj3vvydsvjaaardcza-python3.14-bezier-2024.6.20-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.bezier
- python314Packages.bezier

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.bezier
- python314Packages.bezier

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.bezier
- python314Packages.bezier

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.bezier
- python314Packages.bezier
