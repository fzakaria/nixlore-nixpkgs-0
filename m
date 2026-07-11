From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stax: 0.37.0 -> 0.74.0
Date: Sat, 11 Jul 2026 16:54:19 +0000
Message-ID: <540790.c4947879185@nixpkgs.nixlore.dev>
In-Reply-To: <540790@nixpkgs.nixlore.dev>
References: <540790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540790#issuecomment-4947879185
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 540790`
Commit: [`9b1e8ee851d08b19452e59f3e3219c00df0c1059`](https://github.com/NixOS/nixpkgs/commit/9b1e8ee851d08b19452e59f3e3219c00df0c1059) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9b1e8ee851d08b19452e59f3e3219c00df0c1059..pull/540790/head))
Merge: [`7c0d697a15a844271abc72aca570fb2e7008f6ba`](https://github.com/NixOS/nixpkgs/commit/7c0d697a15a844271abc72aca570fb2e7008f6ba)

Triggered by @tbutter (1336537)
Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/29160379535/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/gj6d4ac40b05r4rha9aq6kv3wm4z2rqz-stax-0.74.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/v191a8h6rvkiyahmjjzmqnqmcla5x848-stax-0.74.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/c6b4cq7zdvg1hhs0ngiqcmxh574p351d-stax-0.74.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- stax

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- stax

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- stax
