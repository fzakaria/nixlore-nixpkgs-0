From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ledger-web: regenerate lockfile, use ruby_3_4
Date: Sun, 30 Nov 2025 22:52:52 +0000
Message-ID: <466681.c3593738424@nixpkgs.nixlore.dev>
In-Reply-To: <466681@nixpkgs.nixlore.dev>
References: <466681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466681#issuecomment-3593738424
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466681`
Commit: [`3799496588cc3c6dd6e10b7193cd0190a2b94101`](https://github.com/NixOS/nixpkgs/commit/3799496588cc3c6dd6e10b7193cd0190a2b94101) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3799496588cc3c6dd6e10b7193cd0190a2b94101..pull/466681/head))
Merge: [`5227906519139a382ae7d78de72fc118862d416d`](https://github.com/NixOS/nixpkgs/commit/5227906519139a382ae7d78de72fc118862d416d)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/19806007617

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466681-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/4afidrgx0my4nb3636acw7gfyl2f17a5-ledger_web-1.5.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-466681-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://mdaniels5757-nix.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  mdaniels5757-nix.cachix.org-1:iT2D2XMbTS301DFoC8sTOSP86fXMPiGrvPnrEsQN5uo=
  ' \
  /nix/store/pj5llgl1l9z2bji4rf9ypl1hs1z7aivc-ledger_web-1.5.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ledger-web

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ledger-web

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
