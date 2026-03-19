From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: 0.54.5 -> 0.54.9
Date: Thu, 19 Mar 2026 20:00:30 +0000
Message-ID: <501098.c4092954301@nixpkgs.nixlore.dev>
In-Reply-To: <501098@nixpkgs.nixlore.dev>
References: <501098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501098#issuecomment-4092954301
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501098`
Commit: [`13b39ec13549c11745c611a3a904ed12ffeab5e3`](https://github.com/NixOS/nixpkgs/commit/13b39ec13549c11745c611a3a904ed12ffeab5e3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/13b39ec13549c11745c611a3a904ed12ffeab5e3..pull/501098/head))
Merge: [`240125a1f620c975844398db755b29c3dccef40a`](https://github.com/NixOS/nixpkgs/commit/240125a1f620c975844398db755b29c3dccef40a)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/23314050380

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501098-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/45pvgjkv8ry30jbaawxmx0d7m7nak8c2-anytype-heart-0.48.5 \
  /nix/store/ixi0bry1sjylv4dmc9j1siaa3acmsg4g-anytype-0.54.9
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-501098-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/6pv980slzqilgly90lys97k48jz0h1hx-anytype-0.54.9 \
  /nix/store/79fvq038padmamayfhwgq5jp76ckyaw2-anytype-heart-0.48.5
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
