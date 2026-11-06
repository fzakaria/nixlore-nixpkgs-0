From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trilium-desktop: 0.106.0 -> 0.106.1
Date: Fri, 06 Nov 2026 03:11:54 +0000
Message-ID: <583098.c6675836775@nixpkgs.nixlore.dev>
In-Reply-To: <583098@nixpkgs.nixlore.dev>
References: <583098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583098#issuecomment-6675836775
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 583098`
Commit: [`f6c0824d47942c9860d2e4c7053fdcbca5b82239`](https://github.com/NixOS/nixpkgs/commit/f6c0824d47942c9860d2e4c7053fdcbca5b82239) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f6c0824d47942c9860d2e4c7053fdcbca5b82239..pull/583098/head))
Merge: [`21d21109b07e4a04b148a1a1892d34bbabf619e9`](https://github.com/NixOS/nixpkgs/commit/21d21109b07e4a04b148a1a1892d34bbabf619e9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42154631453/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i22a9xbhkh8g5n5qhflc08dfk93x5yb5-trilium-server-0.106.1 \
  /nix/store/cdx04li3h0n10cj4gb69la63wrrrhn3f-trilium-desktop-0.106.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s51shvfy0ciazv0xyqws81g79nqvd49y-trilium-desktop-0.106.1 \
  /nix/store/ki9dsryk040hk8ksy808w6za0ppl7kfn-trilium-server-0.106.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p3j6v3zjwmqcbsrzjr3m71f5abnakrk8-trilium-desktop-0.106.1
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- trilium-server
- trilium-desktop

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- trilium-server
- trilium-desktop

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- trilium-desktop
