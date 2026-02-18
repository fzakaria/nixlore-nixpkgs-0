From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ablog: 0.11.12 -> 0.11.13
Date: Wed, 18 Feb 2026 02:06:18 +0000
Message-ID: <491574.c3918085746@nixpkgs.nixlore.dev>
In-Reply-To: <491574@nixpkgs.nixlore.dev>
References: <491574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491574#issuecomment-3918085746
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 491574`
Commit: [`8e1e958a9b9ea7646c2ff54797087ca1ed98cdb6`](https://github.com/NixOS/nixpkgs/commit/8e1e958a9b9ea7646c2ff54797087ca1ed98cdb6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8e1e958a9b9ea7646c2ff54797087ca1ed98cdb6..pull/491574/head))
Merge: [`adb80eb9ceb9c852bc20ff38fab2ce4d15baa7b9`](https://github.com/NixOS/nixpkgs/commit/adb80eb9ceb9c852bc20ff38fab2ce4d15baa7b9)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22123458811

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-491574-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/wjqbmxzg5b97qw9wl0h0s13zf9jd7fw3-ablog-0.11.13 \
  /nix/store/m7hm3a6mycjskiv97br3jl8lk6pgrn1y-ablog-0.11.13-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-491574-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1czg99zfj1z9gksis1pgn09fr8zghfng-ablog-0.11.13 \
  /nix/store/p4c6gajivyvb7wy50hqzvsk35df6qg5c-ablog-0.11.13-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-491574-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/vngd1kdv7pszq3a92g2vhk39mmxzv5cr-ablog-0.11.13 \
  /nix/store/bp2fjn81ipxv8r0sw8z8xjjcahxrcwdm-ablog-0.11.13-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-491574-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/6kf48xriqrvb4ragwrbllhpy75rlgqzn-ablog-0.11.13 \
  /nix/store/jdgswaxqi0ihb9wv5yrrq8s6rhxx7vwb-ablog-0.11.13-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ablog
- ablog.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ablog
- ablog.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- ablog
- ablog.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- ablog
- ablog.dist
