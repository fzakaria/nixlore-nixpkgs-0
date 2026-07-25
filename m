From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httrack: 3.49.7 -> 3.49.14
Date: Sat, 25 Jul 2026 09:47:22 +0000
Message-ID: <545554.c5078032385@nixpkgs.nixlore.dev>
In-Reply-To: <545554@nixpkgs.nixlore.dev>
References: <545554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545554#issuecomment-5078032385
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 545554`
Commit: [`4602bd9fdb6cac17f049add558740edac733c0bb`](https://github.com/NixOS/nixpkgs/commit/4602bd9fdb6cac17f049add558740edac733c0bb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4602bd9fdb6cac17f049add558740edac733c0bb..pull/545554/head))
Merge: [`6a7fc6e84d1266e9ddfb1acf050218510db5b5ed`](https://github.com/NixOS/nixpkgs/commit/6a7fc6e84d1266e9ddfb1acf050218510db5b5ed)

Triggered by @tbutter (1336537)
Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/30153164294/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/lisdgz3dz2ix2j1v1xyyggnandkjb592-httrack-3.49.14 \
  /nix/store/0ywidx8criyc8pv66maq7aqj2fpxdj8n-httraqt-1.4.11
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/24w7zc8alg852wsfcs1dq3agvz8lappq-httrack-3.49.14 \
  /nix/store/wrq0n1wwf6swfdbc6vvlk4j3wvjnikrx-httraqt-1.4.11
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/s6fg9rhh079ck44lw792sgrj03gnizqa-httrack-3.49.14
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- httrack
- httraqt

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- httrack
- httraqt

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- httrack
