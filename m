From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dtop: 0.9.4 -> 0.10.4
Date: Sun, 25 Oct 2026 00:46:47 +0000
Message-ID: <576530.c6391581344@nixpkgs.nixlore.dev>
In-Reply-To: <576530@nixpkgs.nixlore.dev>
References: <576530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576530#issuecomment-6391581344
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576530`
Commit: [`5b1a9f626ad9145f7dcea7848560b93e5fdfbb0a`](https://github.com/NixOS/nixpkgs/commit/5b1a9f626ad9145f7dcea7848560b93e5fdfbb0a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5b1a9f626ad9145f7dcea7848560b93e5fdfbb0a..pull/576530/head))
Merge: [`082f8b61c8e7ca396043fc28b4dc95efeada9623`](https://github.com/NixOS/nixpkgs/commit/082f8b61c8e7ca396043fc28b4dc95efeada9623)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40147212799/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ccppaifpb2kwc8fl9lnz2wf0qga3z8x9-dtop-0.10.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f5fl78s9cxmrv4bc0dzp3fxmrxbfz0ya-dtop-0.10.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mnldx8nlyf0w5yldj09rlzxhww9w8qav-dtop-0.10.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- dtop

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- dtop

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- dtop
