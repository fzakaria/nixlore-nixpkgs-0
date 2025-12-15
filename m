From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fira: correct references from 'bboxtype' to 'carrois'
Date: Mon, 15 Dec 2025 23:14:27 +0000
Message-ID: <470694.c3657992131@nixpkgs.nixlore.dev>
In-Reply-To: <470694@nixpkgs.nixlore.dev>
References: <470694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470694#issuecomment-3657992131
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 470694`
Commit: [`f8f771c167af22846abe817ac514337c20e3e465`](https://github.com/NixOS/nixpkgs/commit/f8f771c167af22846abe817ac514337c20e3e465) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f8f771c167af22846abe817ac514337c20e3e465..pull/470694/head))
Merge: [`d943af00ab2b62de2204893247a44ab05ece65d6`](https://github.com/NixOS/nixpkgs/commit/d943af00ab2b62de2204893247a44ab05ece65d6)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20250505635

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470694-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lazqiyayg4ws0gl8n5j4a2ci98k80yny-fira-go-1.001 \
  /nix/store/j95k1i42gxfdpyfspkipb30fjk9ky01n-fira-sans-4.301 \
  /nix/store/53fnz8ka1aclifx8669ggcwg9l79qhg6-fira-4.301
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470694-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rm8lw4nsiqijvhr796v8axxcs42sz21n-fira-4.301 \
  /nix/store/l98114fkxq54q3j25dyz62bfz16vlvn7-fira-go-1.001 \
  /nix/store/s8jbmkf69xvgc4flqnpwfqns6yg19l33-fira-sans-4.301
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470694-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/d5wmlzhym614svlry51nja6q8y5jj6xl-fira-go-1.001 \
  /nix/store/nk2nfri7g2z2asf6kfwld4mai9b2z4n8-fira-sans-4.301 \
  /nix/store/70p589y91rvq6d6lfrvfab36rqqsqx61-fira-4.301
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470694-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/chjdps1sikmjk0xcz3j6f9l8fhvhpwbl-fira-4.301 \
  /nix/store/rscr9skqvx0smf64jybmcrc3zzzvxxf1-fira-go-1.001 \
  /nix/store/l8yl93lq8a9qwh9prwd9wg0g7nd6sl3h-fira-sans-4.301
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- fira
- fira-go
- fira-sans

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- fira
- fira-go
- fira-sans

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- fira
- fira-go
- fira-sans

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- fira
- fira-go
- fira-sans
