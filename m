From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] anytype-cli: 0.3.2 -> 0.3.3
Date: Mon, 01 Jun 2026 14:12:29 +0000
Message-ID: <526727.c4593396940@nixpkgs.nixlore.dev>
In-Reply-To: <526727@nixpkgs.nixlore.dev>
References: <526727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526727#issuecomment-4593396940
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 526727`
Commit: [`9cee5dafcaf8054b70ec8231e6383ff2c7d51c96`](https://github.com/NixOS/nixpkgs/commit/9cee5dafcaf8054b70ec8231e6383ff2c7d51c96) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9cee5dafcaf8054b70ec8231e6383ff2c7d51c96..pull/526727/head))
Merge: [`7d7e900c8481fbe7da57c1837ebd94097bc4de18`](https://github.com/NixOS/nixpkgs/commit/7d7e900c8481fbe7da57c1837ebd94097bc4de18)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/26759120323

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-526727-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/jrba2g2hssf0jfkxyhi1ydj6j2bl9c3r-anytype-cli-0.3.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-526727-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/c9q25qsnbmp0vsrm4s06k7lvxr0g6h1f-anytype-cli-0.3.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-526727-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/5dzixf3y3qq50v8mjsd3iqrgsfxg0k8k-anytype-cli-0.3.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-526727-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/if6lbis1i4y7p85axxryijn5jb109mzc-anytype-cli-0.3.3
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
