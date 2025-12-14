From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] w3m: inline patch due to errors fetching from AUR
Date: Sun, 14 Dec 2025 17:41:28 +0000
Message-ID: <470697.c3651743951@nixpkgs.nixlore.dev>
In-Reply-To: <470697@nixpkgs.nixlore.dev>
References: <470697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470697#issuecomment-3651743951
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#470697](https://github.com/NixOS/nixpkgs/pull/470697)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 470697  -p w3m --checkout commit`
Commit: [`38b7d078e6c742994d1d67fa1ff772140cf4b612`](https://github.com/NixOS/nixpkgs/commit/38b7d078e6c742994d1d67fa1ff772140cf4b612) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/38b7d078e6c742994d1d67fa1ff772140cf4b612..pull/470697/head))
Merge: [`485fd0a42ad1f55fde558b42998e8f886571a882`](https://github.com/NixOS/nixpkgs/commit/485fd0a42ad1f55fde558b42998e8f886571a882)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/20210990667

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470697-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/5sacgs6f5rqyh1j394kmyhakawbf2m73-w3m-0.5.5
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-470697-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/31icy1kqnmfrixcf5mf9riq7x9g3qjwj-w3m-0.5.5
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470697-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/ybrccd6w4cxdwrikwcxnxpvz0iabggp0-w3m-0.5.5
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-470697-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/3ir8lpp7d0im337a6i62s2lnb14z4anr-w3m-0.5.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- w3m

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- w3m

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- w3m

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- w3m
