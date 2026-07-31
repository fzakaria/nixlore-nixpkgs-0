From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rimsort: 1.0.76 -> 1.14.1, remove weirdrock from maintainers
Date: Fri, 31 Jul 2026 08:24:11 +0000
Message-ID: <528328.c5140872721@nixpkgs.nixlore.dev>
In-Reply-To: <528328@nixpkgs.nixlore.dev>
References: <528328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528328#issuecomment-5140872721
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d38b08f`](https://github.com/Defelo/nixpkgs-review-gha/commit/d38b08f110875ab5d71a2c3f9f316e7c28d16c40))

Command: `nixpkgs-review pr 528328`
Commit: [`067f2d5a1099e06f9afb944e96e32724d3c5452b`](https://github.com/NixOS/nixpkgs/commit/067f2d5a1099e06f9afb944e96e32724d3c5452b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/067f2d5a1099e06f9afb944e96e32724d3c5452b..pull/528328/head))
Merge: [`fb29962966f3a21bd86c78ff5d498fd4e5e7bdc3`](https://github.com/NixOS/nixpkgs/commit/fb29962966f3a21bd86c78ff5d498fd4e5e7bdc3)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/30615799896/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/dx4pyp214q3pvnnyn0w7dg1hx51z2rm6-python3.14-steamworkspy-1.6.5-unstable-2026-06-18 \
  /nix/store/1jy6qngi7d7676nbyx5qga5vx5a1zhkl-python3.13-steamworkspy-1.6.5-unstable-2026-06-18 \
  /nix/store/addh9ms5k7smi1achs8kbyx63ghscxjx-python3.13-steamworkspy-1.6.5-unstable-2026-06-18-dist \
  /nix/store/1pd0z75dhv4ci8q1dnh5kv4cphqsbiqn-rimsort-1.10.2 \
  /nix/store/zb8s3hj83i1ln3sy8vbs9q6jaksknxhi-python3.14-steamworkspy-1.6.5-unstable-2026-06-18-dist
```
---
### `x86_64-linux`
:white_check_mark: 3 packages built:

- python313Packages.steamworkspy
- python314Packages.steamworkspy
- rimsort

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*
