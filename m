From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: 0.57.0 -> 0.57.3
Date: Sat, 03 Oct 2026 14:09:45 +0000
Message-ID: <569826.c5969951989@nixpkgs.nixlore.dev>
In-Reply-To: <569826@nixpkgs.nixlore.dev>
References: <569826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569826#issuecomment-5969951989
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a0a3a8d`](https://github.com/Defelo/nixpkgs-review-gha/commit/a0a3a8d4d39bb1d3194f269c61a9b7e3ef2e8bb9))

Command: `nixpkgs-review pr 569826`
Commit: [`881fe4c504656592b4515dfd9640f0fa4a7d56c0`](https://github.com/NixOS/nixpkgs/commit/881fe4c504656592b4515dfd9640f0fa4a7d56c0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/881fe4c504656592b4515dfd9640f0fa4a7d56c0..pull/569826/head))
Merge: [`4f3befb2befded094b7cfa42b9a94f19b1c91104`](https://github.com/NixOS/nixpkgs/commit/4f3befb2befded094b7cfa42b9a94f19b1c91104)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/37127982598/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/gyadqhs2573h9ak78gl5pccq842ncjdl-anytype-heart-0.51.4 \
  /nix/store/fvkzrn4rij62r17dchhyarx8dl1m92b3-anytype-0.57.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/mah3194dnb7n2h13g259jp4576q1qc9q-anytype-heart-0.51.4 \
  /nix/store/1h2f5q3smmnhmkh8jnq1dlabl86w819r-anytype-0.57.3
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- anytype-heart
- anytype

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- anytype-heart
- anytype

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
