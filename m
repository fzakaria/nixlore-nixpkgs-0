From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srgn: 0.14.3 -> 0.14.4
Date: Sat, 21 Nov 2026 06:41:47 +0000
Message-ID: <591076.c7058771492@nixpkgs.nixlore.dev>
In-Reply-To: <591076@nixpkgs.nixlore.dev>
References: <591076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591076#issuecomment-7058771492
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 591076`
Commit: [`f7d92f3fcc88459c822622bc76b6057cf66278c7`](https://github.com/NixOS/nixpkgs/commit/f7d92f3fcc88459c822622bc76b6057cf66278c7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f7d92f3fcc88459c822622bc76b6057cf66278c7..pull/591076/head))
Merge: [`24f24c8fad01894e22aa647215695ed68b6e8ee4`](https://github.com/NixOS/nixpkgs/commit/24f24c8fad01894e22aa647215695ed68b6e8ee4)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/44876237980/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/d97w256hcl5l5gpr8w1r6x3rahbci5s6-srgn-0.14.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/j9grfia87i920vwfz03pazz9si3mc2g5-srgn-0.14.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/62rkzcpnv4pma9crch3mpmmhsgrpwmfb-srgn-0.14.4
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
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- srgn
