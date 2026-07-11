From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stax: 0.37.0 -> 0.74.0
Date: Sat, 11 Jul 2026 15:54:21 +0000
Message-ID: <540790.c4947345485@nixpkgs.nixlore.dev>
In-Reply-To: <540790@nixpkgs.nixlore.dev>
References: <540790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540790#issuecomment-4947345485
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 540790`
Commit: [`48e01d234c9ae86aa982f5655bac062581fa9f67`](https://github.com/NixOS/nixpkgs/commit/48e01d234c9ae86aa982f5655bac062581fa9f67) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/48e01d234c9ae86aa982f5655bac062581fa9f67..pull/540790/head))
Merge: [`846e01fda5ea7d3e68f07804d91580ba24af697a`](https://github.com/NixOS/nixpkgs/commit/846e01fda5ea7d3e68f07804d91580ba24af697a)

Triggered by @tbutter (1336537)
Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/29158420438/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/851jik0g4dxl4r7awjsnzs0zz5dqrwlm-stax-0.74.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/qw11phk9f8rkqckvdp03njy5rn1n2nka-stax-0.74.0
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
:x: 1 package failed to build:

- stax
