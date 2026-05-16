From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] untangle: init at 0.2.0
Date: Sat, 16 May 2026 11:07:39 +0000
Message-ID: <490973.c4466660579@nixpkgs.nixlore.dev>
In-Reply-To: <490973@nixpkgs.nixlore.dev>
References: <490973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490973#issuecomment-4466660579
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 490973`
Commit: [`7c76da9fbde485c684f3d8718e275b5642d7f6ca`](https://github.com/NixOS/nixpkgs/commit/7c76da9fbde485c684f3d8718e275b5642d7f6ca) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7c76da9fbde485c684f3d8718e275b5642d7f6ca..pull/490973/head))
Merge: [`64e52d2cff0bee0897735b59d906489f57e2a306`](https://github.com/NixOS/nixpkgs/commit/64e52d2cff0bee0897735b59d906489f57e2a306)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/25960129296

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-490973-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/xxa2qhsr274268mzkd0b479p3f1v8qzn-untangle-0.2.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-490973-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/3y6hx4d541w3x00d69xnbbsqk33xszmy-untangle-0.2.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-490973-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/8ii03jmax96g5nxbdpmk8sxpfywa42dq-untangle-0.2.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-490973-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/0krdz44ar17rhln51vci5akxrk9rkxmm-untangle-0.2.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- untangle

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- untangle

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- untangle

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- untangle
