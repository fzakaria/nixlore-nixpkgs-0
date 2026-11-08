From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oyui: fix build
Date: Sun, 08 Nov 2026 08:23:09 +0000
Message-ID: <584856.c6719223341@nixpkgs.nixlore.dev>
In-Reply-To: <584856@nixpkgs.nixlore.dev>
References: <584856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584856#issuecomment-6719223341
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`710407f`](https://github.com/Defelo/nixpkgs-review-gha/commit/710407fbaaed51d3233a28a8358434bad7e60d43))

Command: `nixpkgs-review pr 584856`
Commit: [`a68d70959d1e47a92466aee4b29846e0340ef19d`](https://github.com/NixOS/nixpkgs/commit/a68d70959d1e47a92466aee4b29846e0340ef19d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a68d70959d1e47a92466aee4b29846e0340ef19d..pull/584856/head))
Merge: [`753e1da86cf0989ff3dfccf06adcc4d5a8f5c58b`](https://github.com/NixOS/nixpkgs/commit/753e1da86cf0989ff3dfccf06adcc4d5a8f5c58b)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/42461721744/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/4ispxm725s5nkx526wdxqfrv9x863kzc-oyui-0.2.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/dkfl7g95q0dg41dqxfx0n0cnj6zdl2bb-oyui-0.2.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/h3c4ixfblpkfk1cky02d3ja3rvdwg5gc-oyui-0.2.1
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- oyui

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- oyui

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- oyui
