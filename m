From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] killport: 1.1.0 -> 2.0.0
Date: Thu, 07 May 2026 04:57:27 +0000
Message-ID: <512087.c4394258036@nixpkgs.nixlore.dev>
In-Reply-To: <512087@nixpkgs.nixlore.dev>
References: <512087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512087#issuecomment-4394258036
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512087`
Commit: [`416ec6ef8f0bfa1da0a5e73196cb4001805a5ffc`](https://github.com/NixOS/nixpkgs/commit/416ec6ef8f0bfa1da0a5e73196cb4001805a5ffc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/416ec6ef8f0bfa1da0a5e73196cb4001805a5ffc..pull/512087/head))
Merge: [`5c9fad73fd64bfbce5bd7fec2a924a784833b664`](https://github.com/NixOS/nixpkgs/commit/5c9fad73fd64bfbce5bd7fec2a924a784833b664)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25476645159

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512087-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/8w9ddzdj74x2gvmdpj969j8ircl3x003-killport-2.0.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-512087-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/j5cnl4zyn4kks5lzkng8gadljhjv2gqs-killport-2.0.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512087-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/rfas0qnljp1gv4xrgsdwfxjxbgfq7r2y-killport-2.0.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-512087-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/8p10mxrj2pgxydhyxjzfjb9w3a5m8lva-killport-2.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- killport

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- killport

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- killport

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- killport
