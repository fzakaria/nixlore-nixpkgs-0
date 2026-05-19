From: "tbutterbot" <tbutterbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stackblur-go: 1.1.0 -> 1.1.1
Date: Tue, 19 May 2026 06:31:17 +0000
Message-ID: <521828.c4485023310@nixpkgs.nixlore.dev>
In-Reply-To: <521828@nixpkgs.nixlore.dev>
References: <521828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521828#issuecomment-4485023310
X-GitHub-Login: tbutterbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521828`
Commit: [`2bafcb52ef44f7005763effd20cb7d250ae5edfb`](https://github.com/NixOS/nixpkgs/commit/2bafcb52ef44f7005763effd20cb7d250ae5edfb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2bafcb52ef44f7005763effd20cb7d250ae5edfb..pull/521828/head))
Merge: [`e11fde30f13e62e7474b37da8ab28bdbb0f36d57`](https://github.com/NixOS/nixpkgs/commit/e11fde30f13e62e7474b37da8ab28bdbb0f36d57)

Logs: https://github.com/tbutter/nixpkgs-review-gha/actions/runs/26080204741

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521828-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/q6m0ypv5cm4x8s5va4ysyv0vmw3174bc-stackblur-go-1.1.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-521828-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/v67nfnnxrlhdfq09mfxp0ni8qfjl2j0c-stackblur-go-1.1.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521828-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/p8pp1saflfhyd05a4bpd8w5ck8vq0kl2-stackblur-go-1.1.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-521828-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://tbutter-nix-review.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  tbutter-nix-review.cachix.org-1:JZj2eTT/1uyi2tcy0QiggOSmRMLb2e0ZyYQjcw09ZwI=
  ' \
  /nix/store/5gr2vpir4gz39f6mhh3ck36xx9ws6vzy-stackblur-go-1.1.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stackblur-go

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- stackblur-go

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- stackblur-go

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- stackblur-go
