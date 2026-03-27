From: "Adda0" <Adda0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] anytype: 0.54.9 -> 0.54.11
Date: Fri, 27 Mar 2026 17:46:05 +0000
Message-ID: <504166.c4144243968@nixpkgs.nixlore.dev>
In-Reply-To: <504166@nixpkgs.nixlore.dev>
References: <504166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504166#issuecomment-4144243968
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504166`
Commit: [`c449e49fa1afab261264e813b743fd0f5f766ef5`](https://github.com/NixOS/nixpkgs/commit/c449e49fa1afab261264e813b743fd0f5f766ef5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c449e49fa1afab261264e813b743fd0f5f766ef5..pull/504166/head))
Merge: [`697dc8b0f5081682e579dd7a49cc96d3f85dbcb0`](https://github.com/NixOS/nixpkgs/commit/697dc8b0f5081682e579dd7a49cc96d3f85dbcb0)

Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/23659530164

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504166-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/438rsz8xibyqzf5rj3biajwrnj2lm7z1-anytype-heart-0.49.0-rc08 \
  /nix/store/im0ws8xsbl7qv3py3fkmzbmqc4yhgrx0-anytype-0.54.11
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-504166-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/rxpg19j3zcsdw1w9kzawrhpmf0am5qzq-anytype-0.54.11 \
  /nix/store/1r29ccz8p3rwb0s1w3d2ykkwm2fd077n-anytype-heart-0.49.0-rc08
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
