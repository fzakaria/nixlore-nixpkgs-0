From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] dim: 0-unstable-2023-12-29 -> 0-unstable-2025-09-21
Date: Tue, 16 Dec 2025 00:15:44 +0000
Message-ID: <470851.c3658130422@nixpkgs.nixlore.dev>
In-Reply-To: <470851@nixpkgs.nixlore.dev>
References: <470851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470851#issuecomment-3658130422
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 470851`
Commit: [`98751ff52d15a8b1420fbf6c1407a0cd759ddb17`](https://github.com/NixOS/nixpkgs/commit/98751ff52d15a8b1420fbf6c1407a0cd759ddb17) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/98751ff52d15a8b1420fbf6c1407a0cd759ddb17..pull/470851/head))
Merge: [`8dba0f5692cb6820f896df5ad61ce2ba94531d9f`](https://github.com/NixOS/nixpkgs/commit/8dba0f5692cb6820f896df5ad61ce2ba94531d9f)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20251514307

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470851-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/n3nivbhr9cibw338rmbf46hngaqdza4y-dim-0-unstable-2025-09-21
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470851-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/m5qf1a8ciyg4znqx3mzx736czdf8wnwm-dim-0-unstable-2025-09-21
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470851-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/b04g6a3jnhwjxlivma09kbfbaixm0xqf-dim-0-unstable-2025-09-21
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470851-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/811nc24b2wc8d288018lw7gg96y6bk6v-dim-0-unstable-2025-09-21
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dim

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dim

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dim

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dim
