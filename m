From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] immudb: 1.11.2 -> 1.12.1
Date: Fri, 27 Nov 2026 22:35:42 +0000
Message-ID: <594299.c7229458722@nixpkgs.nixlore.dev>
In-Reply-To: <594299@nixpkgs.nixlore.dev>
References: <594299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594299#issuecomment-7229458722
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594299`
Commit: [`26809ffafca09c43f3e4331fb48108047aaa6eef`](https://github.com/NixOS/nixpkgs/commit/26809ffafca09c43f3e4331fb48108047aaa6eef) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/26809ffafca09c43f3e4331fb48108047aaa6eef..pull/594299/head))
Merge: [`f2b76cf585b9b5304dd2172ae98b2effb3a1ebd3`](https://github.com/NixOS/nixpkgs/commit/f2b76cf585b9b5304dd2172ae98b2effb3a1ebd3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46076683418/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n21i215673gyfzs9wqh6q6m7d81bjgai-immudb-1.12.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y4q8wd2zr632h2a3gdrd4g8k0nqbn7an-immudb-1.12.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nngivgs9crrw9pnjbj9wkywbkfwf3zp6-immudb-1.12.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- immudb

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- immudb

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- immudb
