From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rsl-rl-lib: 5.5.1 -> 5.5.2
Date: Tue, 03 Nov 2026 10:25:36 +0000
Message-ID: <581259.c6601118877@nixpkgs.nixlore.dev>
In-Reply-To: <581259@nixpkgs.nixlore.dev>
References: <581259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581259#issuecomment-6601118877
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581259`
Commit: [`f0eaefc39263b6fd87b27c4c6962564f5918793c`](https://github.com/NixOS/nixpkgs/commit/f0eaefc39263b6fd87b27c4c6962564f5918793c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f0eaefc39263b6fd87b27c4c6962564f5918793c..pull/581259/head))
Merge: [`8b84a0a215d9d71410e30c2b133a0dc84ce780ae`](https://github.com/NixOS/nixpkgs/commit/8b84a0a215d9d71410e30c2b133a0dc84ce780ae)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41617745959/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/scjnji7ay0yaz451i9015vphpqaaywhg-python3.13-rsl-rl-lib-5.5.2-dist \
  /nix/store/8yxy4jklmqnx3ysq6bqrq3qy1pyzl6l8-python3.14-rsl-rl-lib-5.5.2-dist \
  /nix/store/7g5s6whw99j1kcwcqhsj679n1b1rwlmg-python3.13-rsl-rl-lib-5.5.2 \
  /nix/store/dilns6kdvy45333fmrv3ljrbi5yfg4q4-python3.14-rsl-rl-lib-5.5.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zgvfblj5531vms69a2p1gi8pxx6k5a4r-python3.13-rsl-rl-lib-5.5.2-dist \
  /nix/store/n5x7y9833g3hs57iz1f1n0qqlzp248k8-python3.13-rsl-rl-lib-5.5.2 \
  /nix/store/4lszykzfkypzrwysi9agql19f8fw9vph-python3.14-rsl-rl-lib-5.5.2-dist \
  /nix/store/s3h1y4lfsx89ass6adrl6gsklsfd4gpr-python3.14-rsl-rl-lib-5.5.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0dr2kzks2288zzfc9ii9bp0yhv2wax5h-python3.14-rsl-rl-lib-5.5.2-dist \
  /nix/store/fmzkds7hmr4d59bxjgx4lb124xh4hdh4-python3.14-rsl-rl-lib-5.5.2 \
  /nix/store/1469q3j6kg43a2zlrfv46lpgzp3yi4aa-python3.13-rsl-rl-lib-5.5.2 \
  /nix/store/ik51w56hl9bqzn0qr5zdi4q4jg4alqbf-python3.13-rsl-rl-lib-5.5.2-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python314Packages.rsl-rl-lib
- python313Packages.rsl-rl-lib

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.rsl-rl-lib
- python314Packages.rsl-rl-lib

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.rsl-rl-lib
- python314Packages.rsl-rl-lib
