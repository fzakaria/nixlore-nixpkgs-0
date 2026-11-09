From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srgn: 0.14.2 -> 0.14.3
Date: Mon, 09 Nov 2026 06:00:16 +0000
Message-ID: <585054.c6733406600@nixpkgs.nixlore.dev>
In-Reply-To: <585054@nixpkgs.nixlore.dev>
References: <585054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585054#issuecomment-6733406600
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 585054`
Commit: [`3540a727ad05a3a7e31f14869f0c9a6b114b6027`](https://github.com/NixOS/nixpkgs/commit/3540a727ad05a3a7e31f14869f0c9a6b114b6027) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3540a727ad05a3a7e31f14869f0c9a6b114b6027..pull/585054/head))
Merge: [`f5b18ce9df949bc9a7634d2d8d0cd5ddf0b70643`](https://github.com/NixOS/nixpkgs/commit/f5b18ce9df949bc9a7634d2d8d0cd5ddf0b70643)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/42569686047/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/9adg1wakr843iqbqiky9vlfhg8pfy6am-srgn-0.14.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/z8dkb3dbpb9iw792mdqwix9gfbj4m51d-srgn-0.14.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/i4cq0kxik9q1j33qmasandqwh1w87f3i-srgn-0.14.3
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- srgn

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- srgn

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- srgn
