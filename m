From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: 0.53.1 -> 0.54.2
Date: Mon, 16 Feb 2026 19:59:43 +0000
Message-ID: <491128.c3910317061@nixpkgs.nixlore.dev>
In-Reply-To: <491128@nixpkgs.nixlore.dev>
References: <491128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491128#issuecomment-3910317061
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 491128`
Commit: [`b1c6e6fc28f081a3132e34e64a992294af96033c`](https://github.com/NixOS/nixpkgs/commit/b1c6e6fc28f081a3132e34e64a992294af96033c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b1c6e6fc28f081a3132e34e64a992294af96033c..pull/491128/head))
Merge: [`69cdd69c7f1f1673571934e1ab6d66b88b0043a8`](https://github.com/NixOS/nixpkgs/commit/69cdd69c7f1f1673571934e1ab6d66b88b0043a8)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/22075705054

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
  /nix/store/r3wznj9c5v6zfpbhh0c043d7grq5wygj-anytype-0.54.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-491128-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/6paa7sjd8pr5q2xbn2gzcng4dia54n3f-anytype-0.54.0 \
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
