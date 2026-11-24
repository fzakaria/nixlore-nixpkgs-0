From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verible: fix build in darwin sandbox on Bazel 9
Date: Tue, 24 Nov 2026 17:14:27 +0000
Message-ID: <592633.c7138897226@nixpkgs.nixlore.dev>
In-Reply-To: <592633@nixpkgs.nixlore.dev>
References: <592633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592633#issuecomment-7138897226
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 592633`
Commit: [`60b69310b9c19ce856e8a36913b337d24463c36c`](https://github.com/NixOS/nixpkgs/commit/60b69310b9c19ce856e8a36913b337d24463c36c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/60b69310b9c19ce856e8a36913b337d24463c36c..pull/592633/head))
Merge: [`b5ab2ddd5465c51d5c4a7c1ce16a7ee757e9bb57`](https://github.com/NixOS/nixpkgs/commit/b5ab2ddd5465c51d5c4a7c1ce16a7ee757e9bb57)

Triggered by @matshch (2412121)
Logs: https://github.com/matshch/nixpkgs-review-gha/actions/runs/45437065328/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://matshch.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    matshch.cachix.org-1:5bIS/+S1FWKP7Sc4vX7t61w08MYwwJL4Wyw4HfRw6sU=
  ' \
  /nix/store/wlym9gd177sj63lp345mnirn3rmbf6zs-veridian-0-unstable-2025-11-30 \
  /nix/store/326s3khdgwhsca5z744nnwsdnh8xfb65-verible-0.0.4298
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://matshch.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    matshch.cachix.org-1:5bIS/+S1FWKP7Sc4vX7t61w08MYwwJL4Wyw4HfRw6sU=
  ' \
  /nix/store/4z9q5dk37yg8gv1yhlylmx1iab5lkgbf-verible-0.0.4298 \
  /nix/store/bgzyhpmizawf18v0mhwn7p9wicwv8ab0-veridian-0-unstable-2025-11-30
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://matshch.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    matshch.cachix.org-1:5bIS/+S1FWKP7Sc4vX7t61w08MYwwJL4Wyw4HfRw6sU=
  ' \
  /nix/store/4fpm2da3v74fkv70yfrwbv63yhg5r3pz-verible-0.0.4298
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- verible
- veridian

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- verible
- veridian

---
### `aarch64-darwin` (sandbox = true)
:white_check_mark: 1 package built:

- verible
