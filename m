From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sxcs: 1.1.0 -> 1.2.1
Date: Thu, 14 May 2026 19:26:22 +0000
Message-ID: <520176.c4454038122@nixpkgs.nixlore.dev>
In-Reply-To: <520176@nixpkgs.nixlore.dev>
References: <520176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520176#issuecomment-4454038122
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520176`
Commit: [`2b7e2603ad4a26fa9bd86974ddd1a1ea2b32811e`](https://github.com/NixOS/nixpkgs/commit/2b7e2603ad4a26fa9bd86974ddd1a1ea2b32811e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2b7e2603ad4a26fa9bd86974ddd1a1ea2b32811e..pull/520176/head))
Merge: [`afd650a38c602e79d0d84af58932c3581935fb01`](https://github.com/NixOS/nixpkgs/commit/afd650a38c602e79d0d84af58932c3581935fb01)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25880525716

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520176-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/jq8m0f7npp8714cjdkzk4xnr96rwf25v-sxcs-1.2.1 \
  /nix/store/47q98g00sz7rj6a7223kgf8h55yvjfx9-sxcs-1.2.1-man
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520176-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/vswqxjiyw4917g8la13401nm0jfs63ak-sxcs-1.2.1 \
  /nix/store/y0ch1d4bnr6spr309dh7xfn8f5lxdf85-sxcs-1.2.1-man
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- sxcs
- sxcs.man

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- sxcs
- sxcs.man

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
