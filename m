From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] avfs: 1.2.0 -> 1.3.0
Date: Thu, 16 Apr 2026 19:25:10 +0000
Message-ID: <510688.c4262819454@nixpkgs.nixlore.dev>
In-Reply-To: <510688@nixpkgs.nixlore.dev>
References: <510688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510688#issuecomment-4262819454
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 510688`
Commit: [`b37c629e35a7db874d12778e4b367d179dd5b689`](https://github.com/NixOS/nixpkgs/commit/b37c629e35a7db874d12778e4b367d179dd5b689) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b37c629e35a7db874d12778e4b367d179dd5b689..pull/510688/head))
Merge: [`f19db983d1f1e637028ddf7c536cc3b3af0558f3`](https://github.com/NixOS/nixpkgs/commit/f19db983d1f1e637028ddf7c536cc3b3af0558f3)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/24529191682

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-510688-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/vp1660i5jsw48yn1605ar4dpggdvvy44-avfs-1.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-510688-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/dzk9vsmzlqnv4wlzrxswri8d8i1bb1gm-avfs-1.3.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-510688-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/5l0ng38s2sp06jr7f7di06xypbrwkfml-avfs-1.3.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-510688-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/hj7i0iw9ijcaq7fvjhsmyay2cda3q5cj-avfs-1.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- avfs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- avfs

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- avfs

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- avfs
