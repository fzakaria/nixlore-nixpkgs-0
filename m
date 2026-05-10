From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gappa: 1.6.1 -> 1.8.0
Date: Sun, 10 May 2026 19:06:08 +0000
Message-ID: <516175.c4416094090@nixpkgs.nixlore.dev>
In-Reply-To: <516175@nixpkgs.nixlore.dev>
References: <516175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516175#issuecomment-4416094090
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516175`
Commit: [`5259888e4cff6ae5cc5664dedad4fbb14deb01eb`](https://github.com/NixOS/nixpkgs/commit/5259888e4cff6ae5cc5664dedad4fbb14deb01eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5259888e4cff6ae5cc5664dedad4fbb14deb01eb..pull/516175/head))
Merge: [`f424f0f571f2a11482fbc1b46c0dc034efb17707`](https://github.com/NixOS/nixpkgs/commit/f424f0f571f2a11482fbc1b46c0dc034efb17707)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25637060101

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516175-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/ki7jyh9b38i5d5dknhhz13hqc43ifp79-gappa-1.8.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516175-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/aj8639agb66zm8010pm2afysa81jrwwk-gappa-1.8.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516175-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/a7c9xwas58gmc6wn5mxz6r6j70ywvw03-gappa-1.8.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516175-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/h2dpd7nzvr24468vahrnbpci64yacmns-gappa-1.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gappa

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gappa

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gappa

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- gappa
