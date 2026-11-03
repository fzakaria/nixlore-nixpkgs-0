From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go2tv-lite: 2.8.0 -> 2.9.0
Date: Tue, 03 Nov 2026 07:20:04 +0000
Message-ID: <563410.c6597806369@nixpkgs.nixlore.dev>
In-Reply-To: <563410@nixpkgs.nixlore.dev>
References: <563410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563410#issuecomment-6597806369
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 563410`
Commit: [`78e2c70c800e44c84badf26a87d78b220d6f21cd`](https://github.com/NixOS/nixpkgs/commit/78e2c70c800e44c84badf26a87d78b220d6f21cd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/78e2c70c800e44c84badf26a87d78b220d6f21cd..pull/563410/head))
Merge: [`39165de910ef0bfa0831f5949f429c8d5bfc231d`](https://github.com/NixOS/nixpkgs/commit/39165de910ef0bfa0831f5949f429c8d5bfc231d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41594859549/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rvkgag4bpbjcm0w2li18zqgmlz6i6p9h-go2tv-2.8.0 \
  /nix/store/jgd8b5xvjqnn5rq14lccnsw4lc32vbxg-go2tv-lite-2.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i99008imi7l202spv9lvk9gwpgf6vk2n-go2tv-lite-2.8.0 \
  /nix/store/4swx0w3p1cl6ci380rwpfksx10wag5yf-go2tv-2.8.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- go2tv-lite
- go2tv

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- go2tv
- go2tv-lite
