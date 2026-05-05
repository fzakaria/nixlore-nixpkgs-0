From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 147.0.7727.137 -> 148.0.7778.96
Date: Tue, 05 May 2026 21:33:42 +0000
Message-ID: <517027.c4383303582@nixpkgs.nixlore.dev>
In-Reply-To: <517027@nixpkgs.nixlore.dev>
References: <517027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517027#issuecomment-4383303582
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517027`
Commit: [`be42065f72a071bb0567df1c48203f73fff83160`](https://github.com/NixOS/nixpkgs/commit/be42065f72a071bb0567df1c48203f73fff83160) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/be42065f72a071bb0567df1c48203f73fff83160..pull/517027/head))
Merge: [`91eb71c81dad1a5a773a5a0db6fb1d93d0090382`](https://github.com/NixOS/nixpkgs/commit/91eb71c81dad1a5a773a5a0db6fb1d93d0090382)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25403238597

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517027-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7k4hv0brbxly7gwc9m8d8h8lfk1h4d4r-google-chrome-148.0.7778.96 \
  /nix/store/49r5hpv0wgn6dfwfyzvc8hrw22dvjnvj-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517027-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hwhf90nbqmp6c6dhyy2q37zh3mkm2l6h-google-chrome-148.0.7778.97 \
  /nix/store/gv9rijd0rby47zixipkfwa4c4bplb3pa-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517027-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/w17x18bzm855b1w1w3gchwjskd30bx60-google-chrome-148.0.7778.97 \
  /nix/store/chrir2wkpl6m930ihal4dl078h0xz48k-netflix-via-google-chrome
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- google-chrome
- netflix
