From: "tbutter" <tbutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] knockpy: 7.0.2 -> 9.0.0
Date: Sat, 02 May 2026 06:19:17 +0000
Message-ID: <515757.c4363141856@nixpkgs.nixlore.dev>
In-Reply-To: <515757@nixpkgs.nixlore.dev>
References: <515757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515757#issuecomment-4363141856
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 515757`
Commit: [`8bd884f8d8c09fe32482481706490a0a6bcd85fa`](https://github.com/NixOS/nixpkgs/commit/8bd884f8d8c09fe32482481706490a0a6bcd85fa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8bd884f8d8c09fe32482481706490a0a6bcd85fa..pull/515757/head))
Merge: [`f3a90b2ae5366d789d5f25aeb6760851017df772`](https://github.com/NixOS/nixpkgs/commit/f3a90b2ae5366d789d5f25aeb6760851017df772)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25245572259

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515757-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/316zaaf1hslfa2sq38iryjrynmvp00wg-knockpy-9.0.0 \
  /nix/store/9hf8q3px009hpr4jxhh8j55l0a9j8n0i-knockpy-9.0.0-dist
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-515757-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/g5qd14v9q5h2f056hyyi88p9kyk2c1m6-knockpy-9.0.0 \
  /nix/store/7f55rgrvp1nhywjpmqxpg2phlm70m9xh-knockpy-9.0.0-dist
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-515757-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/fa3834449c9m7n4cqvmh39mp1azadd7m-knockpy-9.0.0 \
  /nix/store/g91fj0cslszxw3b1m5cccla5n2i70ra1-knockpy-9.0.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-515757-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/gwlh1lxv12w9pk3nyar3b3c3p4w8cfym-knockpy-9.0.0 \
  /nix/store/vqqg1lg7gjgn49wg3nm4j0l5nki93qxs-knockpy-9.0.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- knockpy
- knockpy.dist

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- knockpy
- knockpy.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- knockpy
- knockpy.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- knockpy
- knockpy.dist
