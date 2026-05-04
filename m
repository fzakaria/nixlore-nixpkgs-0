From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earlybird: 4.0.0 -> 4.6.0
Date: Mon, 04 May 2026 08:12:14 +0000
Message-ID: <516358.c4369285428@nixpkgs.nixlore.dev>
In-Reply-To: <516358@nixpkgs.nixlore.dev>
References: <516358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516358#issuecomment-4369285428
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 516358`
Commit: [`71909374816222bc9810dfb79d58e563d2e5d38a`](https://github.com/NixOS/nixpkgs/commit/71909374816222bc9810dfb79d58e563d2e5d38a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/71909374816222bc9810dfb79d58e563d2e5d38a..pull/516358/head))
Merge: [`8a7cd24e4d84b4c0e431c1b4591138841be4e0c9`](https://github.com/NixOS/nixpkgs/commit/8a7cd24e4d84b4c0e431c1b4591138841be4e0c9)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25307873663

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516358-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/6b05n44d9kshszgw5dsqyg5za4ndvxk0-earlybird-4.6.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-516358-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/0mmlg80f9ys2fdcj4wr8np78g17yz3mc-earlybird-4.6.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516358-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/5v13fza495g3d4za1z491gny5asfyrcn-earlybird-4.6.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-516358-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/q060v8lghvqw4nfafwd86pa8n5yai1h3-earlybird-4.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- earlybird

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- earlybird

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- earlybird

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- earlybird
