From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qman: init at 1.5.1
Date: Sun, 17 Aug 2025 10:20:08 +0000
Message-ID: <434438.c3194289389@nixpkgs.nixlore.dev>
In-Reply-To: <434438@nixpkgs.nixlore.dev>
References: <434438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434438#issuecomment-3194289389
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 434438`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17019797429

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434438-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/f6dhfpzq9ymdf89j8jj0gmrxdsiv0c4b-qman-1.5.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-434438-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8xckyzhxmc6hk6bilk3gg33ld3zmihi3-qman-1.5.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434438-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/x729m7f99yvlfby2y33zdjj0nk6dysmy-qman-1.5.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-434438-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kkzz1nxdi8wpicwdgcmp0q46slnpz7pm-qman-1.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- qman

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- qman

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- qman

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- qman
