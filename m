From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: 0.53.1 -> 0.54.2
Date: Wed, 18 Feb 2026 16:43:55 +0000
Message-ID: <491128.c3921894473@nixpkgs.nixlore.dev>
In-Reply-To: <491128@nixpkgs.nixlore.dev>
References: <491128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491128#issuecomment-3921894473
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 491128`
Commit: [`be9f5c9857bb7d513dba4629f62f9952f42e027e`](https://github.com/NixOS/nixpkgs/commit/be9f5c9857bb7d513dba4629f62f9952f42e027e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/be9f5c9857bb7d513dba4629f62f9952f42e027e..pull/491128/head))
Merge: [`c04f2f50ca67a152100e7fd9ac899a9c3b501631`](https://github.com/NixOS/nixpkgs/commit/c04f2f50ca67a152100e7fd9ac899a9c3b501631)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/22148437136

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-491128-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/1va6yd1hlgnmw4mw53ckza7b9mx5jada-anytype-heart-0.48.1 \
  /nix/store/9sm1vz5mpzf7avpymi3bwsnfj46b57w8-anytype-0.54.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-491128-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/4rr2mcc5av0sp3y1vr5arg74vmd4k85d-anytype-0.54.2 \
  /nix/store/rfjwkayrh99lgxcvaryczbwwjrckqvja-anytype-heart-0.48.1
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
