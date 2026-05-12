From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: 148.0.7778.96 -> 148.0.7778.167
Date: Tue, 12 May 2026 21:26:34 +0000
Message-ID: <519546.c4434978443@nixpkgs.nixlore.dev>
In-Reply-To: <519546@nixpkgs.nixlore.dev>
References: <519546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519546#issuecomment-4434978443
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519546`
Commit: [`260a16f4e61f654cbb7a12ffa770cdf41b2326d4`](https://github.com/NixOS/nixpkgs/commit/260a16f4e61f654cbb7a12ffa770cdf41b2326d4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/260a16f4e61f654cbb7a12ffa770cdf41b2326d4..pull/519546/head))
Merge: [`5b759781b77e7ab31a28436a87739f325663b687`](https://github.com/NixOS/nixpkgs/commit/5b759781b77e7ab31a28436a87739f325663b687)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/25762818238

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-519546-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/0bz580h42w24zlv3cwd0aipqlq5b7h9c-google-chrome-148.0.7778.167 \
  /nix/store/brv6h5p85q30zhk1i927aymd0knmdzf0-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519546-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bfjkh2193k4vzm4qklrlnv4k73dmfxnw-google-chrome-148.0.7778.168 \
  /nix/store/lngcajsvg214pyw7d0i2l2wfg0aisd5n-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-519546-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/jdpgqpmq2qqbknb3j05yh0lqi45dncfs-google-chrome-148.0.7778.168 \
  /nix/store/72x5h3sd8a3c1s6p2cf9qd8n9q128yjk-netflix-via-google-chrome
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- google-chrome
- netflix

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
