From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: 0.50.3 -> 0.50.4
Date: Tue, 07 Oct 2025 22:14:40 +0000
Message-ID: <449673.c3378894600@nixpkgs.nixlore.dev>
In-Reply-To: <449673@nixpkgs.nixlore.dev>
References: <449673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449673#issuecomment-3378894600
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449673`
Commit: [`3a3beb0a138d4db62b16ff6b5e7a0c66b3a38ea0`](https://github.com/NixOS/nixpkgs/commit/3a3beb0a138d4db62b16ff6b5e7a0c66b3a38ea0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3a3beb0a138d4db62b16ff6b5e7a0c66b3a38ea0..pull/449673/head))
Merge: [`4d53e79962c6aac0f731fe8cf37c21549203af6e`](https://github.com/NixOS/nixpkgs/commit/4d53e79962c6aac0f731fe8cf37c21549203af6e)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/18327362011

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-449673-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/cc5akf7569dw7wwcqbm7siyzaqlx7g41-anytype-heart-0.44.3 \
  /nix/store/52ds16shhnnb2j6rcp537dhpjsny40w4-anytype-0.50.4
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-449673-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/xhv027zb5nvb7xjdl24ajr8bhiycc16i-anytype-0.50.4 \
  /nix/store/dlvgcij39l6bxhfxsw6r30m96v8jh5n3-anytype-heart-0.44.3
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
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- anytype-heart

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- anytype-heart
