From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.stella: 0-unstable-2026-11-16 -> 0-unstable-2026-11-27
Date: Sun, 29 Nov 2026 06:16:10 +0000
Message-ID: <594890.c7251751375@nixpkgs.nixlore.dev>
In-Reply-To: <594890@nixpkgs.nixlore.dev>
References: <594890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594890#issuecomment-7251751375
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594890`
Commit: [`f793a2d9c29abb8b3300bccd1ee50dda04d2f567`](https://github.com/NixOS/nixpkgs/commit/f793a2d9c29abb8b3300bccd1ee50dda04d2f567) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f793a2d9c29abb8b3300bccd1ee50dda04d2f567..pull/594890/head))
Merge: [`c0a9e2c5d466adf1c9c14e348c49c152391b9329`](https://github.com/NixOS/nixpkgs/commit/c0a9e2c5d466adf1c9c14e348c49c152391b9329)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46229723971/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kmppm2xdnzjpvsla11qp6fqjbxs7g7cp-retroarch-with-cores-1.22.2 \
  /nix/store/l635v9vdhalfx1hlwvp5y4ys0bara5bk-libretro-stella-0-unstable-2026-11-27 \
  /nix/store/5spd1k7vrppn0m04nhj6n56s1w6jd3la-retroarch-with-cores-1.22.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lwpcsyffqpqdds1nsbd0rky12niknv1h-retroarch-with-cores-1.22.2 \
  /nix/store/p1l7c4fr7kqjfzc4zgymsvg36dw335bm-retroarch-with-cores-1.22.2 \
  /nix/store/b2bb2kj94dna831imns3m14f2qydyjdg-libretro-stella-0-unstable-2026-11-27
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libretro.stella
- retroarch-free
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libretro.stella
- retroarch-free
- retroarch-full
