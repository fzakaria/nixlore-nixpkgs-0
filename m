From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ringboard: 0.14.0-unstable-2026-01-19 -> 0.16.2
Date: Thu, 14 May 2026 20:54:28 +0000
Message-ID: <520197.c4454649467@nixpkgs.nixlore.dev>
In-Reply-To: <520197@nixpkgs.nixlore.dev>
References: <520197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520197#issuecomment-4454649467
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520197`
Commit: [`928894aa68acb52d4936181c07347ac65cf66acd`](https://github.com/NixOS/nixpkgs/commit/928894aa68acb52d4936181c07347ac65cf66acd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/928894aa68acb52d4936181c07347ac65cf66acd..pull/520197/head))
Merge: [`99e86d247bd4535598a173ffda1d784bec9dcff7`](https://github.com/NixOS/nixpkgs/commit/99e86d247bd4535598a173ffda1d784bec9dcff7)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25884068391

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520197-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/kk8shrfra90rdasv8laz2cf9ghknl53c-ringboard-wayland-0.16.2 \
  /nix/store/flmvj1sv7gi4crbywbng09ciq1k6dm5i-ringboard-0.16.2
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-520197-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/qcfdjnx5f5jr5ijd81v4hpxf0zcjjngy-ringboard-0.16.2 \
  /nix/store/j87wn5nfdjy3pkxqxs274snf5rd1aa1w-ringboard-wayland-0.16.2
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- ringboard
- ringboard-wayland

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- ringboard
- ringboard-wayland

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
