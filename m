From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firm: init at 0.5.0
Date: Tue, 21 Oct 2025 04:36:45 +0000
Message-ID: <454086.c3424638458@nixpkgs.nixlore.dev>
In-Reply-To: <454086@nixpkgs.nixlore.dev>
References: <454086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454086#issuecomment-3424638458
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454086`
Commit: [`e9a960a5d67cc498b52cffe838548d9490431ec1`](https://github.com/NixOS/nixpkgs/commit/e9a960a5d67cc498b52cffe838548d9490431ec1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e9a960a5d67cc498b52cffe838548d9490431ec1..pull/454086/head))
Merge: [`5616207c9c5fef19f3a928f837a6d99b6c3e8826`](https://github.com/NixOS/nixpkgs/commit/5616207c9c5fef19f3a928f837a6d99b6c3e8826)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/18672848771

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-454086-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bvxbdv8wvnyfwsdizapdk8qhayinjx14-firm-0.3.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-454086-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wdxk2fxmpfkvdv3gkjlx8w2kg6p3vj6s-firm-0.3.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-454086-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sbpvp3q2svgj2dqklnfysf5s160bd104-firm-0.3.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-454086-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/57m76ksxpxc9b0hy88h568zg7gqxr2a7-firm-0.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- firm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- firm

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- firm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- firm
