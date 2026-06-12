From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazymake: init at 0.4.1
Date: Fri, 12 Jun 2026 07:06:24 +0000
Message-ID: <520735.c4688339941@nixpkgs.nixlore.dev>
In-Reply-To: <520735@nixpkgs.nixlore.dev>
References: <520735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520735#issuecomment-4688339941
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d350d81`](https://github.com/Defelo/nixpkgs-review-gha/commit/d350d81587dfbf2c1e4fd69082d1da5df105619f))

Command: `nixpkgs-review pr 520735`
Commit: [`042e1bf0afbce176a62443e6ea2b41c4870b6ea2`](https://github.com/NixOS/nixpkgs/commit/042e1bf0afbce176a62443e6ea2b41c4870b6ea2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/042e1bf0afbce176a62443e6ea2b41c4870b6ea2..pull/520735/head))
Merge: [`7f48d8e3fb48b7de909b996a4a93b16c6a721fd8`](https://github.com/NixOS/nixpkgs/commit/7f48d8e3fb48b7de909b996a4a93b16c6a721fd8)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/27400181183/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/0h4am89r61nliggp3mwpy65pb30k6wqa-lazymake-0.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/gdg256fk0yzf7p1828cd8nvq2c0nk4ga-lazymake-0.4.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/7a69gvjglndi41yzxzdp50abg2fqynzi-lazymake-0.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lazymake

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lazymake

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- lazymake
