From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] copacetic: 0.14.1 -> 0.14.2
Date: Mon, 13 Jul 2026 11:44:20 +0000
Message-ID: <541389.c4957576986@nixpkgs.nixlore.dev>
In-Reply-To: <541389@nixpkgs.nixlore.dev>
References: <541389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541389#issuecomment-4957576986
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`71d8654`](https://github.com/Defelo/nixpkgs-review-gha/commit/71d865464aa149e8ac87cc23305ece0506089a89))

Command: `nixpkgs-review pr 541389`
Commit: [`9c796c685f620eadfdca2a51fd5584a9c82da1fe`](https://github.com/NixOS/nixpkgs/commit/9c796c685f620eadfdca2a51fd5584a9c82da1fe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9c796c685f620eadfdca2a51fd5584a9c82da1fe..pull/541389/head))
Merge: [`0410ab4381e86fa801f21e98445b997eaf7096e7`](https://github.com/NixOS/nixpkgs/commit/0410ab4381e86fa801f21e98445b997eaf7096e7)

Triggered by @tbutter (1336537)
Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/29246942182/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/50gir0nivzdjzdqwagid9h5m60mx9b45-copacetic-0.14.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/i4xci7qzs7zvfp7igfm82iji1s0k1xqm-copacetic-0.14.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/94v741y7nbsy25qkyxgqm5cf2qlc32ch-copacetic-0.14.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- copacetic

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- copacetic

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 1 package built:

- copacetic
