From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] c0: fix compilation on Linux
Date: Tue, 02 Dec 2025 10:59:29 +0000
Message-ID: <456140.c3601443093@nixpkgs.nixlore.dev>
In-Reply-To: <456140@nixpkgs.nixlore.dev>
References: <456140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456140#issuecomment-3601443093
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456140`
Commit: [`c2b84c261f41f1c4d2167b0736221a2c3f2b0577`](https://github.com/NixOS/nixpkgs/commit/c2b84c261f41f1c4d2167b0736221a2c3f2b0577) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c2b84c261f41f1c4d2167b0736221a2c3f2b0577..pull/456140/head))
Merge: [`3f355a67c0380a0eedc7fcac0faa2f1d0d7155c0`](https://github.com/NixOS/nixpkgs/commit/3f355a67c0380a0eedc7fcac0faa2f1d0d7155c0)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/19854943662

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-456140-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/hj1dkqwihb32328xpj3663af2zifa15s-c0-0-unstable-2023-09-05
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456140-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://acidbong.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  acidbong.cachix.org-1:ycS7jRCupEvvQRTlKcB4mjtCYUSlhioNQNwmrPs3E84=
  ' \
  /nix/store/94gfly6vg0hgj9qh2wwnhf5ma4zcnhjb-c0-0-unstable-2023-09-05
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- c0

---
### `aarch64-linux`
:white_check_mark: *No rebuilds*

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- c0

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- c0
