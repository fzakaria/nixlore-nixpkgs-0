From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mendingwall: 0.3.9 -> 0.3.10
Date: Sun, 25 Oct 2026 00:18:50 +0000
Message-ID: <576990.c6391329522@nixpkgs.nixlore.dev>
In-Reply-To: <576990@nixpkgs.nixlore.dev>
References: <576990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576990#issuecomment-6391329522
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 576990`
Commit: [`bf14981c4d8ed2326f7861a50ab5b9d188d0aefc`](https://github.com/NixOS/nixpkgs/commit/bf14981c4d8ed2326f7861a50ab5b9d188d0aefc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bf14981c4d8ed2326f7861a50ab5b9d188d0aefc..pull/576990/head))
Merge: [`89879b3f585da773af1c52c1aa5471767a04eec9`](https://github.com/NixOS/nixpkgs/commit/89879b3f585da773af1c52c1aa5471767a04eec9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40146038827/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yk8zj36y6l58an7jbyn81961rpjq6bi4-mendingwall-0.3.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dh7lz3kvsqyna6cn2a7a48qr8br58i5i-mendingwall-0.3.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mendingwall

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mendingwall
