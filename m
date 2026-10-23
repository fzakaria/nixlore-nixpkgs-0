From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] surelog: 1.86 -> 1.87
Date: Fri, 23 Oct 2026 02:24:50 +0000
Message-ID: <559390.c6355888018@nixpkgs.nixlore.dev>
In-Reply-To: <559390@nixpkgs.nixlore.dev>
References: <559390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559390#issuecomment-6355888018
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 559390`
Commit: [`398c8d2df85ea0eac37cd8fac71482329bfb4f18`](https://github.com/NixOS/nixpkgs/commit/398c8d2df85ea0eac37cd8fac71482329bfb4f18) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/398c8d2df85ea0eac37cd8fac71482329bfb4f18..pull/559390/head))
Merge: [`0091372a5ad6d62fe88b716eec974efa7bda3723`](https://github.com/NixOS/nixpkgs/commit/0091372a5ad6d62fe88b716eec974efa7bda3723)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39888585921/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3ip8p7y3zqh23y93964jkarf8gpgbqqs-surelog-1.87
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xl1010vhl76m5z6v3h9qyvqp6vaq15lq-surelog-1.87
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hmx4cvn9h450hqz4d9wn0nrbbpdklr63-surelog-1.87
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- surelog

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- surelog

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- surelog
