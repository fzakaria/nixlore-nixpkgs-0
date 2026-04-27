From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildpack: 0.37.0 -> 0.40.3
Date: Mon, 27 Apr 2026 06:04:56 +0000
Message-ID: <513875.c4324531679@nixpkgs.nixlore.dev>
In-Reply-To: <513875@nixpkgs.nixlore.dev>
References: <513875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513875#issuecomment-4324531679
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 513875`
Commit: [`2d7e4a0780af03f9c5398168856e4f2114574f14`](https://github.com/NixOS/nixpkgs/commit/2d7e4a0780af03f9c5398168856e4f2114574f14) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2d7e4a0780af03f9c5398168856e4f2114574f14..pull/513875/head))
Merge: [`dfb2224df5806e6187a6bb6af4978c1e103fa096`](https://github.com/NixOS/nixpkgs/commit/dfb2224df5806e6187a6bb6af4978c1e103fa096)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/24978974114

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513875-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/44rfv7abpfsscw5s3c0f190rrpbixnh7-pack-0.40.3
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-513875-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/mflw4klwa67xacw9s4n084b72sbp5r2j-pack-0.40.3
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513875-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/yrksk28f93jzqxlqdy73l3zcw3hldzxh-pack-0.40.3
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-513875-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/26vm230axbkys70y43rnqfbs652ibkdf-pack-0.40.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- buildpack

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- buildpack

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- buildpack

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- buildpack
