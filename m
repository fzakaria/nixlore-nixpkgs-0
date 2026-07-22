From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] anytype: fix build that may not be deterministic
Date: Wed, 22 Jul 2026 07:42:51 +0000
Message-ID: <544461.c5043218677@nixpkgs.nixlore.dev>
In-Reply-To: <544461@nixpkgs.nixlore.dev>
References: <544461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544461#issuecomment-5043218677
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 544461`
Commit: [`a7007c088a6a30a9af11440e1bde3b6838d78bd7`](https://github.com/NixOS/nixpkgs/commit/a7007c088a6a30a9af11440e1bde3b6838d78bd7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a7007c088a6a30a9af11440e1bde3b6838d78bd7..pull/544461/head))
Merge: [`aab0639252620fbebd0d237f390b33dae43accff`](https://github.com/NixOS/nixpkgs/commit/aab0639252620fbebd0d237f390b33dae43accff)

Triggered by @Adda0 (52529234)
Logs: https://github.com/Adda0/nixpkgs-review-gha/actions/runs/29900580817/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/sbzhj1rj8nshrlhhbhkk6rfk58l9bf6k-anytype-0.55.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://adda-nixpkgs-review-gha.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    adda-nixpkgs-review-gha.cachix.org-1:Su6AY0Jzes6OsLLrBT/YWh+5fCCn4rfpaUrACh+e9AE=
  ' \
  /nix/store/syy9k5l9zqjddk2acw898gll0a3b7g9a-anytype-0.55.5
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- anytype

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- anytype

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
