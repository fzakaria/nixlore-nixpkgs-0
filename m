From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: Raise memory limit for Node.js build
Date: Wed, 17 Jun 2026 06:07:39 +0000
Message-ID: <532541.c4726588743@nixpkgs.nixlore.dev>
In-Reply-To: <532541@nixpkgs.nixlore.dev>
References: <532541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532541#issuecomment-4726588743
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`844ab1c`](https://github.com/Defelo/nixpkgs-review-gha/commit/844ab1c54c7b3c8d96fcf2c4c82185e2f2634d98))

Command: `nixpkgs-review pr 532541`
Commit: [`0fcb265f914f557ee8cf08a5d6b069cd5e84b9cd`](https://github.com/NixOS/nixpkgs/commit/0fcb265f914f557ee8cf08a5d6b069cd5e84b9cd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0fcb265f914f557ee8cf08a5d6b069cd5e84b9cd..pull/532541/head))
Merge: [`98a5070f35e069a1cb72a7b4dfa98824679ce74b`](https://github.com/NixOS/nixpkgs/commit/98a5070f35e069a1cb72a7b4dfa98824679ce74b)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/27669008870/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/nwbhlvkr0g5xkxg0a4rjjq1awn9pmij9-anytype-0.55.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/sgnvw3m3gr9r660395i2v5a95mpsba56-anytype-0.55.5
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- anytype

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- anytype

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
