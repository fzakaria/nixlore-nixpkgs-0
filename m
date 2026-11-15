From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] honeymarker: 0.2.12 -> 0.2.13
Date: Sun, 15 Nov 2026 00:22:10 +0000
Message-ID: <588023.c6886518969@nixpkgs.nixlore.dev>
In-Reply-To: <588023@nixpkgs.nixlore.dev>
References: <588023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588023#issuecomment-6886518969
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588023`
Commit: [`8f1a2cffbbeb5f85b58be683e1b9ba73f700539a`](https://github.com/NixOS/nixpkgs/commit/8f1a2cffbbeb5f85b58be683e1b9ba73f700539a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8f1a2cffbbeb5f85b58be683e1b9ba73f700539a..pull/588023/head))
Merge: [`57f05f3228d022d8e00335e1db933dd248b539fc`](https://github.com/NixOS/nixpkgs/commit/57f05f3228d022d8e00335e1db933dd248b539fc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43656652651/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lz95v8n0wica42hn91k281w6f51vfgmr-honeymarker-0.2.13
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2qj2iibfps0ckys5n2g68h4gggl5gvv0-honeymarker-0.2.13
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hh71g8xqygql3s5x7rcssv14sg5m09h6-honeymarker-0.2.13
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- honeymarker

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- honeymarker

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- honeymarker
