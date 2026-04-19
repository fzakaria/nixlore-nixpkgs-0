From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] megacmd: 1.7.0 -> 2.5.2
Date: Sun, 19 Apr 2026 20:47:20 +0000
Message-ID: <503260.c4276785413@nixpkgs.nixlore.dev>
In-Reply-To: <503260@nixpkgs.nixlore.dev>
References: <503260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503260#issuecomment-4276785413
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 503260`
Commit: [`b9350f8db83c57b7000a0fc9e7b25d65fc018afc`](https://github.com/NixOS/nixpkgs/commit/b9350f8db83c57b7000a0fc9e7b25d65fc018afc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b9350f8db83c57b7000a0fc9e7b25d65fc018afc..pull/503260/head))
Merge: [`76814e532b626f8ee5dc25156208063a778baeaa`](https://github.com/NixOS/nixpkgs/commit/76814e532b626f8ee5dc25156208063a778baeaa)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/24638542464

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503260-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4ns4zhwj295v60610i25rlz3wrgl0h43-megacmd-2.5.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-503260-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/v5y10356p0712czfc8c9hxr70jm1jcf2-megacmd-2.5.2
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503260-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/idm00swly4sc6h6dsfpwpaa6idi084cj-megacmd-2.5.2
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-503260-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/px7j49g2461bwsas8j8js0fxh6sdg3y7-megacmd-2.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- megacmd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- megacmd

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- megacmd

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- megacmd
