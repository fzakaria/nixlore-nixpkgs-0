From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jjui: 0.10.6 -> 0.10.7
Date: Tue, 30 Jun 2026 10:24:20 +0000
Message-ID: <536897.c4842346337@nixpkgs.nixlore.dev>
In-Reply-To: <536897@nixpkgs.nixlore.dev>
References: <536897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536897#issuecomment-4842346337
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`da739d6`](https://github.com/Defelo/nixpkgs-review-gha/commit/da739d6f8aa042c58076aabe30a01639b6ded021))

Command: `nixpkgs-review pr 536897`
Commit: [`2dc1dedeffaa5656d7898e868a947681ebe909d9`](https://github.com/NixOS/nixpkgs/commit/2dc1dedeffaa5656d7898e868a947681ebe909d9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2dc1dedeffaa5656d7898e868a947681ebe909d9..pull/536897/head))
Merge: [`de53c12621b4d4e74e615a9afa70fd3dd67e6ff5`](https://github.com/NixOS/nixpkgs/commit/de53c12621b4d4e74e615a9afa70fd3dd67e6ff5)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/28437126563/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/xbji7px8r5qknik8p7sqqh66ljvcihwz-jjui-0.10.7
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/01v1skkgy7igaz1fxdj44la53ydvj070-jjui-0.10.7
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/r245vb0zr8rn95qh0bq55kj0gfldaqrf-jjui-0.10.7
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- jjui

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- jjui

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- jjui
