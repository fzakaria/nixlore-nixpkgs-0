From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] certigo: 1.18.1 -> 1.18.2
Date: Fri, 30 Oct 2026 10:12:06 +0000
Message-ID: <579473.c6520227466@nixpkgs.nixlore.dev>
In-Reply-To: <579473@nixpkgs.nixlore.dev>
References: <579473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579473#issuecomment-6520227466
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579473`
Commit: [`638f37f6dff2e3f5a84d1b3cf0bc0312f016377f`](https://github.com/NixOS/nixpkgs/commit/638f37f6dff2e3f5a84d1b3cf0bc0312f016377f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/638f37f6dff2e3f5a84d1b3cf0bc0312f016377f..pull/579473/head))
Merge: [`ef74935015ccaf632d1c69c160fd1c4608592531`](https://github.com/NixOS/nixpkgs/commit/ef74935015ccaf632d1c69c160fd1c4608592531)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41034076505/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bg0qpqbhx7qja8xnnigks0971h36iybk-certigo-1.18.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rkq19pq3hyz7b6b10izm68p2273bq50l-certigo-1.18.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- certigo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- certigo

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- certigo
