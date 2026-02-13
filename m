From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] google-chrome: 145.0.7632.67/68 -> 145.0.7632.75/76
Date: Fri, 13 Feb 2026 23:50:24 +0000
Message-ID: <490261.c3900138329@nixpkgs.nixlore.dev>
In-Reply-To: <490261@nixpkgs.nixlore.dev>
References: <490261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490261#issuecomment-3900138329
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 490261`
Commit: [`364e9f9d097932f70f9e4c670ab3dd0ec4534000`](https://github.com/NixOS/nixpkgs/commit/364e9f9d097932f70f9e4c670ab3dd0ec4534000) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/364e9f9d097932f70f9e4c670ab3dd0ec4534000..pull/490261/head))
Merge: [`b4098ee7419e04e0d1530990c9b6657d47f503a6`](https://github.com/NixOS/nixpkgs/commit/b4098ee7419e04e0d1530990c9b6657d47f503a6)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22006725342

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-490261-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/90mlnkqs2ylirq3dqjxanai4i1y1a3s0-google-chrome-145.0.7632.75 \
  /nix/store/1w9kasa1c6nndwgpi37xady4c3g24klx-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-490261-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/p9wnj02yrl3z96ilx769wkxfllma061x-google-chrome-145.0.7632.76 \
  /nix/store/vblvxmzbqp29yjasl1xp2frz898j1vvh-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-490261-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/k4z2xr9dab5nq85j6lzi8qpqjxp60iiy-google-chrome-145.0.7632.76 \
  /nix/store/3x5mhxvrp4hw5lw3c07c04asjispijyv-netflix-via-google-chrome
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
