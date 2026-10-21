From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpg_query: 18.0.0 -> 18.1.0
Date: Wed, 21 Oct 2026 16:51:21 +0000
Message-ID: <568825.c6321530783@nixpkgs.nixlore.dev>
In-Reply-To: <568825@nixpkgs.nixlore.dev>
References: <568825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568825#issuecomment-6321530783
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568825`
Commit: [`ddde30f4f2e82f43eee4884483009ed2f68ba84e`](https://github.com/NixOS/nixpkgs/commit/ddde30f4f2e82f43eee4884483009ed2f68ba84e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ddde30f4f2e82f43eee4884483009ed2f68ba84e..pull/568825/head))
Merge: [`6e23fed1d7d49ebd753ed4cd27a5a7651a71be76`](https://github.com/NixOS/nixpkgs/commit/6e23fed1d7d49ebd753ed4cd27a5a7651a71be76)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39636739847/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cdm0lv69vxk73470921w0ri3knylfpqk-squawk-2.67.0 \
  /nix/store/drlpjb3fb77rc6pigr1ddqw17xv0rkrl-libpg_query-18.1.0 \
  /nix/store/2lg2y3jc79gb1pmxzyxsccjplrxnm56x-pgroll-0.16.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s4zaqh529rln1c77fa0zyjadcgf0xkbf-squawk-2.67.0 \
  /nix/store/shw0b0hvhkwsbxahxskq91n48cp2h5i0-libpg_query-18.1.0 \
  /nix/store/yham0557bi3fnz3isj85bb13jjkzfq6c-pgroll-0.16.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hlddf44zdvzs96hvydq5v7p04sgfwkpv-pgroll-0.16.3 \
  /nix/store/sqvxc9ha46cyia52wm0mg24ps7y9iijy-libpg_query-18.1.0 \
  /nix/store/gwsb8zm3a8n4nip3whkhd9cg0zgbz7wy-squawk-2.67.0
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libpg_query
- squawk
- pgroll

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libpg_query
- pgroll
- squawk

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- libpg_query
- pgroll
- squawk
