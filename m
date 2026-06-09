From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] anytype-cli: 0.3.3 -> 0.3.5
Date: Tue, 09 Jun 2026 23:15:32 +0000
Message-ID: <530113.c4664949876@nixpkgs.nixlore.dev>
In-Reply-To: <530113@nixpkgs.nixlore.dev>
References: <530113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530113#issuecomment-4664949876
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`04076f7`](https://github.com/Defelo/nixpkgs-review-gha/commit/04076f7df04b66831d730e9cb4f24e1664b6cb76))

Command: `nixpkgs-review pr 530113`
Commit: [`80c985d31dc24809746dd5859fe3cbb444308528`](https://github.com/NixOS/nixpkgs/commit/80c985d31dc24809746dd5859fe3cbb444308528) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/80c985d31dc24809746dd5859fe3cbb444308528..pull/530113/head))
Merge: [`e5795a4788b0e60fa2f62de30a0265042a387e06`](https://github.com/NixOS/nixpkgs/commit/e5795a4788b0e60fa2f62de30a0265042a387e06)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/27241242541

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/dj6j60gqf45vmiya0pyhlk3vis5nb0nk-anytype-cli-0.3.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/1yw2bm4dx6jlysl5krrpkhhjcv5f1bwq-anytype-cli-0.3.5
```
- `x86_64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/8lvww54s7qgg4c0fb3mf78c0vxpvni01-anytype-cli-0.3.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/1fmv9ca4ji1gw9893zfixz4ngsamx3jr-anytype-cli-0.3.5
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- anytype-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- anytype-cli

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- anytype-cli

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- anytype-cli
