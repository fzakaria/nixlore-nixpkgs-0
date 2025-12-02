From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] hyperfine: 1.19.0 -> 1.20.0
Date: Tue, 02 Dec 2025 01:09:17 +0000
Message-ID: <466998.c3599660251@nixpkgs.nixlore.dev>
In-Reply-To: <466998@nixpkgs.nixlore.dev>
References: <466998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466998#issuecomment-3599660251
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466998`
Commit: [`0de91936947f6a7e3c546abfe2ed8915045d71ec`](https://github.com/NixOS/nixpkgs/commit/0de91936947f6a7e3c546abfe2ed8915045d71ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0de91936947f6a7e3c546abfe2ed8915045d71ec..pull/466998/head))
Merge: [`eb471d958a21bfa2bb1f4ce8ea471cd95529dcac`](https://github.com/NixOS/nixpkgs/commit/eb471d958a21bfa2bb1f4ce8ea471cd95529dcac)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19843006524

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466998-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/rga5hqya62xp334aihk4mwjqmqyz6r5z-hyperfine-1.20.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466998-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/297pyv1q28rx96ywy1vk6g2a4375mb4n-hyperfine-1.20.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466998-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/s0mr54r433i52jzc7bnpv7dldqdia2h1-hyperfine-1.20.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466998-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/7m367cq9gyxkak29m9vfwj8zk06w45jl-hyperfine-1.20.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- hyperfine

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- hyperfine

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hyperfine

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- hyperfine
