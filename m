From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: 0.56.0 -> 0.56.1
Date: Wed, 05 Aug 2026 10:17:15 +0000
Message-ID: <549459.c5190508581@nixpkgs.nixlore.dev>
In-Reply-To: <549459@nixpkgs.nixlore.dev>
References: <549459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549459#issuecomment-5190508581
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 549459`
Commit: [`618b5c1fc2f1f2f44f1aa57fc1cc875e61e255a6`](https://github.com/NixOS/nixpkgs/commit/618b5c1fc2f1f2f44f1aa57fc1cc875e61e255a6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/618b5c1fc2f1f2f44f1aa57fc1cc875e61e255a6..pull/549459/head))
Merge: [`641e32555d4a6e6303bd135902878fab364a2bdc`](https://github.com/NixOS/nixpkgs/commit/641e32555d4a6e6303bd135902878fab364a2bdc)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/30996150878/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/l1msdgkk1nh3yv0v1icjyrwvn2whbrqq-anytype-0.56.1 \
  /nix/store/hl2v81zx3vz2lnnydg9jzbqqcmqv3sa5-anytype-heart-0.50.18
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/3qb53nh75589xn0pqi2a012i76j1yhdg-anytype-heart-0.50.18 \
  /nix/store/c0jki5i6bshkndb4v7sh5pp8gjbiwkpq-anytype-0.56.1
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- anytype
- anytype-heart

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- anytype
- anytype-heart
