From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextinspace: 2.0.5 -> 3.0.1
Date: Thu, 07 May 2026 14:06:41 +0000
Message-ID: <517691.c4397830873@nixpkgs.nixlore.dev>
In-Reply-To: <517691@nixpkgs.nixlore.dev>
References: <517691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517691#issuecomment-4397830873
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517691`
Commit: [`945458cb9c69ef03d782aecc9c281007a7ccf6a6`](https://github.com/NixOS/nixpkgs/commit/945458cb9c69ef03d782aecc9c281007a7ccf6a6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/945458cb9c69ef03d782aecc9c281007a7ccf6a6..pull/517691/head))
Merge: [`63f3f3eb699a56e12caf51274852a904ff444ff3`](https://github.com/NixOS/nixpkgs/commit/63f3f3eb699a56e12caf51274852a904ff444ff3)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25500492029

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517691-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/l7q9hydkl99k1874ipad4vqkyn9whaip-nextinspace-3.0.1 \
  /nix/store/d1jl9zbhlbx4f5rbb3f90pkcfq29y6zq-nextinspace-3.0.1-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-517691-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/w7n52sbsc6lxb8qjpqm7f8p3sskwvg3s-nextinspace-3.0.1 \
  /nix/store/pl20s992svsx71irlm05ddbbkmi81rvl-nextinspace-3.0.1-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517691-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/qr9s043v4xp60ks3fhc3gjv04bzav9lr-nextinspace-3.0.1 \
  /nix/store/sfbj6whblzll8w6lx7nzmhg27dc4zv8b-nextinspace-3.0.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-517691-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/52vycv2vkgppfqh39yx4k115b7m6km4m-nextinspace-3.0.1 \
  /nix/store/5izj1x5i88cm6zyhd4k7pyfjmxs78sp3-nextinspace-3.0.1-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- nextinspace
- nextinspace.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- nextinspace
- nextinspace.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- nextinspace
- nextinspace.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- nextinspace
- nextinspace.dist
