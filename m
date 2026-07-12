From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mermaid-cli: 11.12.0 -> 11.16.0
Date: Sun, 12 Jul 2026 20:45:21 +0000
Message-ID: <541190.c4952707240@nixpkgs.nixlore.dev>
In-Reply-To: <541190@nixpkgs.nixlore.dev>
References: <541190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541190#issuecomment-4952707240
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 541190`
Commit: [`cbbbe1d201904f91021640c105cdc6e33d37d633`](https://github.com/NixOS/nixpkgs/commit/cbbbe1d201904f91021640c105cdc6e33d37d633) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cbbbe1d201904f91021640c105cdc6e33d37d633..pull/541190/head))
Merge: [`1d1d76ef49c362b3bd458158f9faeb0a49714334`](https://github.com/NixOS/nixpkgs/commit/1d1d76ef49c362b3bd458158f9faeb0a49714334)

Triggered by @tbutter (1336537)
Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/29208082470/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/xzivbhx7vyjdddgi3i1f3b4r7bd6r7qj-mermaid-cli-11.16.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/b5q7gxishlc8dcknbfxfdcvs5yzpd0m1-mermaid-cli-11.16.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/sif6ijb9nsixgs9pf75310d8qc4g418l-mermaid-cli-11.16.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- mermaid-cli

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- mermaid-cli

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- mermaid-cli
