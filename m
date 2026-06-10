From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.fireworks-ai: 0.19.20 -> 1.2.0.alpha.71
Date: Wed, 10 Jun 2026 07:05:20 +0000
Message-ID: <530131.c4667531426@nixpkgs.nixlore.dev>
In-Reply-To: <530131@nixpkgs.nixlore.dev>
References: <530131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530131#issuecomment-4667531426
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`19a7901`](https://github.com/Defelo/nixpkgs-review-gha/commit/19a79016d8320d672b290ee46185540067f241e8))

Command: `nixpkgs-review pr 530131`
Commit: [`12547c94a9b7c0b990e35d36aa7b32b80ba61f58`](https://github.com/NixOS/nixpkgs/commit/12547c94a9b7c0b990e35d36aa7b32b80ba61f58) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/12547c94a9b7c0b990e35d36aa7b32b80ba61f58..pull/530131/head))
Merge: [`ddd13be98ae5f793e687960c91fa03d802238d21`](https://github.com/NixOS/nixpkgs/commit/ddd13be98ae5f793e687960c91fa03d802238d21)

Logs: https://github.com/applePrincess/nixpkgs-review-gha/actions/runs/27258958647/attempts/1

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nixpkgs-review-gha-appleprincess.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nixpkgs-review-gha-appleprincess.cachix.org-1:Lcqj6NTTNQxhQdLKNyOfqhEzwCk+oQI2uxssvV8zPDo=
  ' \
  /nix/store/lp073mzza3yxsi1h3d3r00xfk2jj5zwl-python3.14-fireworks-ai-1.2.0-alpha.71 \
  /nix/store/d01c7fdygghqa3049n7bnlw15pcjn6bd-python3.14-fireworks-ai-1.2.0-alpha.71-dist \
  /nix/store/n3cbialcv2jk53xqm45303mhdgn1b9zh-python3.14-langchain-fireworks-1.4.2-dist \
  /nix/store/wxxz3fb8y033kfcdf1iaahilcjbadm5c-python3.14-langchain-fireworks-1.4.2
```
---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = false)

  :x: 2 packages failed to build:

- python313Packages.fireworks-ai
- python313Packages.langchain-fireworks

  :white_check_mark: 2 packages built:

- python314Packages.fireworks-ai
- python314Packages.langchain-fireworks
