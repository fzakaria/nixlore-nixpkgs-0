From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-25.11] hyperfine: Add `versionCheckHook`
Date: Mon, 22 Dec 2025 03:24:37 +0000
Message-ID: <473148.c3680243314@nixpkgs.nixlore.dev>
In-Reply-To: <473148@nixpkgs.nixlore.dev>
References: <473148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473148#issuecomment-3680243314
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 473148`
Commit: [`be4969b4749346c5f88da68c3527bc79fe5bf757`](https://github.com/NixOS/nixpkgs/commit/be4969b4749346c5f88da68c3527bc79fe5bf757) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/be4969b4749346c5f88da68c3527bc79fe5bf757..pull/473148/head))
Merge: [`ed49e1eeef96f612509e2f7130614a777ab3a06a`](https://github.com/NixOS/nixpkgs/commit/ed49e1eeef96f612509e2f7130614a777ab3a06a)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20420585117

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473148-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/x9d5d0alym2p1fwc8wjikckfaq7w142s-hyperfine-1.20.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-473148-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/hlinwvaslzfmhwm1xc46jzj3iwiyqj98-hyperfine-1.20.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473148-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/1nz2l791pjkn7sw4nhbjz9ygg8gn6zd4-hyperfine-1.20.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-473148-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/51q2dkvmlalgg95q43s17f5ay31ph6kj-hyperfine-1.20.0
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
