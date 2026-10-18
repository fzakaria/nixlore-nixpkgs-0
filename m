From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype-cli: 0.4.0 -> 0.5.0
Date: Sun, 18 Oct 2026 23:12:54 +0000
Message-ID: <575774.c6256360324@nixpkgs.nixlore.dev>
In-Reply-To: <575774@nixpkgs.nixlore.dev>
References: <575774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575774#issuecomment-6256360324
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`44e9141`](https://github.com/Defelo/nixpkgs-review-gha/commit/44e9141401fc5b2a28c73f9478bc574f96e4efc8))

Command: `nixpkgs-review pr 575774`
Commit: [`c2e70f31341053bfea063f5cb9c7447d71c05272`](https://github.com/NixOS/nixpkgs/commit/c2e70f31341053bfea063f5cb9c7447d71c05272) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c2e70f31341053bfea063f5cb9c7447d71c05272..pull/575774/head))
Merge: [`664f95231bc1afd4934f77fca0ddaec809ae2db7`](https://github.com/NixOS/nixpkgs/commit/664f95231bc1afd4934f77fca0ddaec809ae2db7)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/39174734346/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/r24z366gciqhq10ml2c0z3j4xy62s4h5-anytype-cli-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/b1ibzg0i9xxrm7xcc95y97ngc1if579m-anytype-cli-0.5.0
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
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- anytype-cli
