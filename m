From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dummyhttp: 1.1.2 -> 1.1.3
Date: Sat, 11 Jul 2026 15:25:06 +0000
Message-ID: <513622.c4947103001@nixpkgs.nixlore.dev>
In-Reply-To: <513622@nixpkgs.nixlore.dev>
References: <513622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513622#issuecomment-4947103001
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 513622`
Commit: [`2d93d0ee055e2a820d357188937e483a29902db2`](https://github.com/NixOS/nixpkgs/commit/2d93d0ee055e2a820d357188937e483a29902db2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d93d0ee055e2a820d357188937e483a29902db2..pull/513622/head))
Merge: [`f83f32357f6cb58303b09168405dbe41dfbeb252`](https://github.com/NixOS/nixpkgs/commit/f83f32357f6cb58303b09168405dbe41dfbeb252)

Triggered by @tbutter (1336537)
Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/29157576810/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/lpsh5lr63dh79rdzh2mx6gw5ma1azqfd-dummyhttp-1.1.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/dbdpq7d9qqlgkjavjhlamagiix92fjvh-dummyhttp-1.1.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/r34ymhkdmvhr4sjdgbgcm8wb5vj9byk8-dummyhttp-1.1.3
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- dummyhttp

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- dummyhttp

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- dummyhttp
