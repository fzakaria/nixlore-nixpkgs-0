From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confy: 0.8.1 -> 0.9.0
Date: Sun, 18 Jan 2026 20:23:11 +0000
Message-ID: <466993.c3765707903@nixpkgs.nixlore.dev>
In-Reply-To: <466993@nixpkgs.nixlore.dev>
References: <466993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466993#issuecomment-3765707903
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466993`
Commit: [`852a135c37b50f93700acef9a59e4e0adfd72d03`](https://github.com/NixOS/nixpkgs/commit/852a135c37b50f93700acef9a59e4e0adfd72d03) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/852a135c37b50f93700acef9a59e4e0adfd72d03..pull/466993/head))
Merge: [`001498bb266c2cb7eed3372ffa63d05008a782a5`](https://github.com/NixOS/nixpkgs/commit/001498bb266c2cb7eed3372ffa63d05008a782a5)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/21117581813

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466993-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/lk6cisnsi7c4r0012y7sx4qbzxmjl2ls-confy-0.9.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466993-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/bvpgdni5559d22kd50mpjlk58hn6a2lk-confy-0.9.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466993-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/a1zqbxqjnxpbmawk58yw2zx28hgqk0yv-confy-0.9.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-466993-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/slq54s86k78vvc84hz0z2h37r20fn73m-confy-0.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- confy

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- confy

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- confy

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- confy
