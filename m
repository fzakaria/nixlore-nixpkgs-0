From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goaway: 0.63.7 -> 0.63.15
Date: Wed, 06 May 2026 19:57:43 +0000
Message-ID: <517420.c4391590712@nixpkgs.nixlore.dev>
In-Reply-To: <517420@nixpkgs.nixlore.dev>
References: <517420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517420#issuecomment-4391590712
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517420`
Commit: [`e59d4a1f1af3c2a5a018ad2f11a0fac3b11a729c`](https://github.com/NixOS/nixpkgs/commit/e59d4a1f1af3c2a5a018ad2f11a0fac3b11a729c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e59d4a1f1af3c2a5a018ad2f11a0fac3b11a729c..pull/517420/head))
Merge: [`e44a2e5854a9ded8b9c27074723f481267a18e96`](https://github.com/NixOS/nixpkgs/commit/e44a2e5854a9ded8b9c27074723f481267a18e96)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25457156028

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517420-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/h5q6cyx2h0c9vm59j41crq1prmy6h68a-goaway-0.63.15
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517420-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/yggpf2h9m4ws5dj221imlz24wkg94zcm-goaway-0.63.15
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517420-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/843ghphp8qn5cnc21q6j2rsxzpamr1c4-goaway-0.63.15
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517420-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/50i55cp9nbpmbw1c39gq6qb6511ja439-goaway-0.63.15
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- goaway

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- goaway

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- goaway

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- goaway
