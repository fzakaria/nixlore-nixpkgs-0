From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] updatecli: 0.122.1 -> 0.123.0
Date: Sun, 25 Oct 2026 09:32:29 +0000
Message-ID: <578144.c6395988429@nixpkgs.nixlore.dev>
In-Reply-To: <578144@nixpkgs.nixlore.dev>
References: <578144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578144#issuecomment-6395988429
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578144`
Commit: [`19d1fd4e2071e839399e19029e69f343468bc9f8`](https://github.com/NixOS/nixpkgs/commit/19d1fd4e2071e839399e19029e69f343468bc9f8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/19d1fd4e2071e839399e19029e69f343468bc9f8..pull/578144/head))
Merge: [`d950ab6d8a2c11cd848a441f420d08dfb30940b9`](https://github.com/NixOS/nixpkgs/commit/d950ab6d8a2c11cd848a441f420d08dfb30940b9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40179657173/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2y35lziv3bcss9iynx2ddxm6r8djmqxg-updatecli-0.123.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jr8f7jnqb0w9758v4zsx07dchr0nmk3x-updatecli-0.123.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g7n5s9sz7m8m90v2jm2sqcxv0dja72qh-updatecli-0.123.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- updatecli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- updatecli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- updatecli
