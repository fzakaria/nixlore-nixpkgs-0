From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmap: 0.3.3 -> 0.4.0
Date: Sat, 25 Jul 2026 16:16:49 +0000
Message-ID: <545657.c5079222067@nixpkgs.nixlore.dev>
In-Reply-To: <545657@nixpkgs.nixlore.dev>
References: <545657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545657#issuecomment-5079222067
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`def992f`](https://github.com/Defelo/nixpkgs-review-gha/commit/def992fc38d6c7fc93598c8af7c0ab519b547460))

Command: `nixpkgs-review pr 545657`
Commit: [`bd4ae61091e4c9b9f64284ea41d9868e15f82082`](https://github.com/NixOS/nixpkgs/commit/bd4ae61091e4c9b9f64284ea41d9868e15f82082) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bd4ae61091e4c9b9f64284ea41d9868e15f82082..pull/545657/head))
Merge: [`54c17b12bc62c196f0589ff08416e339fe69d922`](https://github.com/NixOS/nixpkgs/commit/54c17b12bc62c196f0589ff08416e339fe69d922)

Triggered by @tbutter (1336537)
Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/30164969136/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/21m6vm5jfz3ps6zdnr8fv2xdphpf936s-gmap-0.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/0h1jaxfmiq5mmk1l7apxf01lm5vxgb3m-gmap-0.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/dmpg33bmky7g2syvvda531dpgxacjz3y-gmap-0.4.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- gmap

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- gmap

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- gmap
