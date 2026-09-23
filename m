From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anytype: 0.56.5 -> 0.57.0
Date: Wed, 23 Sep 2026 07:49:54 +0000
Message-ID: <566051.c5791112713@nixpkgs.nixlore.dev>
In-Reply-To: <566051@nixpkgs.nixlore.dev>
References: <566051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566051#issuecomment-5791112713
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`05be241`](https://github.com/Defelo/nixpkgs-review-gha/commit/05be2410ba6775b612fe733127703ec71b3b3425))

Command: `nixpkgs-review pr 566051`
Commit: [`38c4acf6f19bbdf3820f48e8018e3f89f44cdb58`](https://github.com/NixOS/nixpkgs/commit/38c4acf6f19bbdf3820f48e8018e3f89f44cdb58) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/38c4acf6f19bbdf3820f48e8018e3f89f44cdb58..pull/566051/head))
Merge: [`aeb4bb3f5ba29801edb09fac966e1f64050a07c9`](https://github.com/NixOS/nixpkgs/commit/aeb4bb3f5ba29801edb09fac966e1f64050a07c9)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/35832860499/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/f9n461jm6pzyjp14z8k5nh3y92glcwvz-anytype-heart-0.51.3 \
  /nix/store/cqzdh8srxwlffd6p5aqy8wn629g63h5i-anytype-0.57.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/p57gmmclz0z5mqx8b6dm7448zq54j6gs-anytype-heart-0.51.3 \
  /nix/store/ff2cgnds3pla04brdsc3qflw7y7lkzvl-anytype-0.57.0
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
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
