From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] google-chrome: 147.0.7727.55 -> 147.0.7727.101
Date: Wed, 15 Apr 2026 21:29:31 +0000
Message-ID: <510419.c4255629451@nixpkgs.nixlore.dev>
In-Reply-To: <510419@nixpkgs.nixlore.dev>
References: <510419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510419#issuecomment-4255629451
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510419`
Commit: [`7237bb2d771dde5d74f26e4d0283bb812c93359f`](https://github.com/NixOS/nixpkgs/commit/7237bb2d771dde5d74f26e4d0283bb812c93359f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7237bb2d771dde5d74f26e4d0283bb812c93359f..pull/510419/head))
Merge: [`d6769d8d0e35bca2842cc18bc93b9ca2d9bbd9db`](https://github.com/NixOS/nixpkgs/commit/d6769d8d0e35bca2842cc18bc93b9ca2d9bbd9db)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24479121135

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-510419-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/70bpavwnm3n6929sfbqfkmm82gw86xnh-google-chrome-147.0.7727.101 \
  /nix/store/xm20zf7yhpwydzn79m1wpd220q4ggrrv-netflix-via-google-chrome
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-510419-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hc9b7wvx5icbbhp3m7r36nfpa7ap464k-google-chrome-147.0.7727.102 \
  /nix/store/p025bkhmw5cj0wj11792vmxx8ag70kvf-netflix-via-google-chrome
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-510419-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/svd3h7gdri122ckzq7324sgwnibh4fyb-google-chrome-147.0.7727.102 \
  /nix/store/8msd6mbshbd3k7jsysa8fmzsa08w0n3s-netflix-via-google-chrome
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
