From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jfrog-cli: 2.124.0 -> 2.131.0
Date: Fri, 30 Oct 2026 15:36:31 +0000
Message-ID: <574832.c6526718721@nixpkgs.nixlore.dev>
In-Reply-To: <574832@nixpkgs.nixlore.dev>
References: <574832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574832#issuecomment-6526718721
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 574832`
Commit: [`60dcc524adf3e896ff6eab229cb7f9ab2b050b6a`](https://github.com/NixOS/nixpkgs/commit/60dcc524adf3e896ff6eab229cb7f9ab2b050b6a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/60dcc524adf3e896ff6eab229cb7f9ab2b050b6a..pull/574832/head))
Merge: [`f9aef8349461f925a9c5d9c11b6c1a6ad8fbfc4e`](https://github.com/NixOS/nixpkgs/commit/f9aef8349461f925a9c5d9c11b6c1a6ad8fbfc4e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41080789761/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wgy0gl8zfzvprlg9rdgxbhcsf2qg3nnf-jfrog-cli-2.128.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/laz81rwlbwikjakb8bvm4yi9kgw1h1m7-jfrog-cli-2.128.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7njcc795hpvkgysqfnaaw02dj2ywmqd4-jfrog-cli-2.128.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- jfrog-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- jfrog-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- jfrog-cli
