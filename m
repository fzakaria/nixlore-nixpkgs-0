From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitea-mcp-server: 1.8.0 -> 1.9.0
Date: Mon, 19 Oct 2026 23:46:29 +0000
Message-ID: <575333.c6279856722@nixpkgs.nixlore.dev>
In-Reply-To: <575333@nixpkgs.nixlore.dev>
References: <575333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575333#issuecomment-6279856722
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575333`
Commit: [`a490067d03e50a10306a7f1d7232c9ce8ceb5903`](https://github.com/NixOS/nixpkgs/commit/a490067d03e50a10306a7f1d7232c9ce8ceb5903) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a490067d03e50a10306a7f1d7232c9ce8ceb5903..pull/575333/head))
Merge: [`79a7596bb1fc807a7c941e0224cc9c554a5c833b`](https://github.com/NixOS/nixpkgs/commit/79a7596bb1fc807a7c941e0224cc9c554a5c833b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39342489404/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kh9b2c2vrbi548z18fhaxy25qzdp3cs5-gitea-mcp-server-1.9.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fa7qlb7rnmpvj1rkiz2s3szif5p3r8lj-gitea-mcp-server-1.9.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nbmgsl1hw57gk7kki7c41bg3z7s3x1gk-gitea-mcp-server-1.9.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gitea-mcp-server

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gitea-mcp-server

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gitea-mcp-server
