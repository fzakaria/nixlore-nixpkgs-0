From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] backblaze-b2: 4.4.2 -> 4.5.1
Date: Fri, 20 Feb 2026 13:26:12 +0000
Message-ID: <491580.c3934581679@nixpkgs.nixlore.dev>
In-Reply-To: <491580@nixpkgs.nixlore.dev>
References: <491580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491580#issuecomment-3934581679
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 491580`
Commit: [`462fde49961574ca4d4eb49d050d52d67e3268fb`](https://github.com/NixOS/nixpkgs/commit/462fde49961574ca4d4eb49d050d52d67e3268fb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/462fde49961574ca4d4eb49d050d52d67e3268fb..pull/491580/head))
Merge: [`986022b7564a24b7115ec09b4a6f658e6ed8b3bc`](https://github.com/NixOS/nixpkgs/commit/986022b7564a24b7115ec09b4a6f658e6ed8b3bc)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/22225711023

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-491580-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/x0fdlcry9ls7q9bq9if65gbpj0jh2699-backblaze-b2-4.5.1 \
  /nix/store/hqw045zk7fiiwzjgkhi89z2bb5bl0pgj-backblaze-b2-4.5.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-491580-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/y6yf4kdrs0wh13vg3a6zqcsxvqxza8qb-backblaze-b2-4.5.1 \
  /nix/store/cildlri4nf7vfzhc202s2y0gsmjfcznh-backblaze-b2-4.5.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-491580-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/y54319lz35cb7cph4c1g624fz7rvvqb2-backblaze-b2-4.5.1 \
  /nix/store/6r726mgifrmpkcw4qs8c7amy9p66sqa1-backblaze-b2-4.5.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-491580-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5vy8n206kr2q06xl2la0n8fpwry4kzf7-backblaze-b2-4.5.1 \
  /nix/store/0q3a468rd9hqhw4k7i9f4zqawy1iclgf-backblaze-b2-4.5.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- backblaze-b2
- backblaze-b2.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- backblaze-b2
- backblaze-b2.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- backblaze-b2
- backblaze-b2.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- backblaze-b2
- backblaze-b2.dist
