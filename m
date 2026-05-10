From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgsystemservice: init at 0.3.0
Date: Sun, 10 May 2026 07:55:49 +0000
Message-ID: <518607.c4414779995@nixpkgs.nixlore.dev>
In-Reply-To: <518607@nixpkgs.nixlore.dev>
References: <518607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518607#issuecomment-4414779995
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518607`
Commit: [`284cb47b65d72e12b01954bc17ba0fdf4ecebc04`](https://github.com/NixOS/nixpkgs/commit/284cb47b65d72e12b01954bc17ba0fdf4ecebc04) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/284cb47b65d72e12b01954bc17ba0fdf4ecebc04..pull/518607/head))
Merge: [`ee92d656356e14a676202f2cea5ba11dfcb2ae23`](https://github.com/NixOS/nixpkgs/commit/ee92d656356e14a676202f2cea5ba11dfcb2ae23)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25623269830

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518607-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/0v98cxyhdgk0jklqiy34i3v6jrbkl0lb-libgsystemservice-0.3.0 \
  /nix/store/p0khqd22bj42fnd0fdb2b4vyx8l2ks65-libgsystemservice-0.3.0-dev \
  /nix/store/vhwj02skzxwcigih0liqwzs38mwi2z2b-config-nix-unit
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-518607-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/qqpgp4x4qbx8dsnrf4mxnpya5qgjaq34-libgsystemservice-0.3.0 \
  /nix/store/d3b58yxrivxhf2v4fnamdqx82b0azngv-libgsystemservice-0.3.0-dev \
  /nix/store/rk8mp54l1r5a8dqpj5r4043abzdq0b3s-config-nix-unit
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518607-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/r4bprz0b6zd288bh5shfaqbq455gnwmv-config-nix-unit
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-518607-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/lcd5gn9d024lnyd08r5h1h07m12b9b3x-config-nix-unit
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libgsystemservice
- libgsystemservice.dev
- tests.config-nix-unit

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libgsystemservice
- libgsystemservice.dev
- tests.config-nix-unit

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tests.config-nix-unit

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- tests.config-nix-unit
