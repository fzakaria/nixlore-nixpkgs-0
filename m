From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] anytype: 0.50.3 -> 0.50.4
Date: Wed, 08 Oct 2025 00:17:59 +0000
Message-ID: <449725.c3379122665@nixpkgs.nixlore.dev>
In-Reply-To: <449725@nixpkgs.nixlore.dev>
References: <449725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449725#issuecomment-3379122665
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449725`
Commit: [`ba3785e8a80d1548876fd10887b7c548b6ce4769`](https://github.com/NixOS/nixpkgs/commit/ba3785e8a80d1548876fd10887b7c548b6ce4769) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ba3785e8a80d1548876fd10887b7c548b6ce4769..pull/449725/head))
Merge: [`fdf01b95c66c85b8eb600c222fef2ea3710667e2`](https://github.com/NixOS/nixpkgs/commit/fdf01b95c66c85b8eb600c222fef2ea3710667e2)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/18329576888

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-449725-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/k9l8ddhn9yxisvlrghjkkcmbx5sp30kk-anytype-heart-0.44.3 \
  /nix/store/dwpldywiw5qgjjbg8k0z703ibmyz71g8-anytype-0.50.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-449725-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/mbknvl85kv5r8qcd9f71yfhfqxwgfr3q-anytype-0.50.4 \
  /nix/store/xa322p0vqg82pwxhj2r369wkcdf8gwvj-anytype-heart-0.44.3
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

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
