From: "XYenon" <XYenon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yaziPlugins.{clipboard,yafg}: init
Date: Sat, 11 Apr 2026 11:18:55 +0000
Message-ID: <508938.c4229331009@nixpkgs.nixlore.dev>
In-Reply-To: <508938@nixpkgs.nixlore.dev>
References: <508938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508938#issuecomment-4229331009
X-GitHub-Login: XYenon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 508938`
Commit: [`b93ca56853e3d12727e2d6bde4b061a686c9b7a3`](https://github.com/NixOS/nixpkgs/commit/b93ca56853e3d12727e2d6bde4b061a686c9b7a3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b93ca56853e3d12727e2d6bde4b061a686c9b7a3..pull/508938/head))
Merge: [`1f58edb632bf62d1512c0e75e42d94b03b573641`](https://github.com/NixOS/nixpkgs/commit/1f58edb632bf62d1512c0e75e42d94b03b573641)

Logs: https://github.com/XYenon/nixpkgs-review-gha/actions/runs/24281251866

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-508938-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/q7q8a1z89f8hlqal06z7rj5dszwgj4c1-clipboard.yazi-0-unstable-2026-02-10 \
  /nix/store/q1bihw3p6bg0hx4vlgly9q5c5hv5r5jx-yafg.yazi-0-unstable-2026-01-10
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-508938-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/1bzyh8s4cj81vfngwh2xn7pfwy1lm71n-clipboard.yazi-0-unstable-2026-02-10 \
  /nix/store/b7wdvr562asn0ymafnkw78b8svgfh5n4-yafg.yazi-0-unstable-2026-01-10
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-508938-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/3l0mc58135wlkixp7j13i0llhipvhc4f-clipboard.yazi-0-unstable-2026-02-10 \
  /nix/store/jaji0w1spmqd77rhp7xkd2mk4mhzgqln-yafg.yazi-0-unstable-2026-01-10
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-508938-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://xyenon.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  xyenon.cachix.org-1:gH84PRzrUvoIv9Pl472D95LRzFN7E/kXoExqAm2c6Dk=
  ' \
  /nix/store/p2033n5bw79508snwnmrx5pwqfaxn9k2-clipboard.yazi-0-unstable-2026-02-10 \
  /nix/store/63qrj2kggv4xvr3743l5a7dvbfqz0hbb-yafg.yazi-0-unstable-2026-01-10
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- yaziPlugins.clipboard
- yaziPlugins.yafg

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- yaziPlugins.clipboard
- yaziPlugins.yafg

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- yaziPlugins.clipboard
- yaziPlugins.yafg

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- yaziPlugins.clipboard
- yaziPlugins.yafg
