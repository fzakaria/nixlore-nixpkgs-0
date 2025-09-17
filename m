From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotip: init at 0.5.0
Date: Wed, 17 Sep 2025 22:11:16 +0000
Message-ID: <443880.c3304707470@nixpkgs.nixlore.dev>
In-Reply-To: <443880@nixpkgs.nixlore.dev>
References: <443880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443880#issuecomment-3304707470
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 443880`
Commit: [`d16c3d4739f5fabb17e5896056cdc0ea8e22f344`](https://github.com/NixOS/nixpkgs/commit/d16c3d4739f5fabb17e5896056cdc0ea8e22f344) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d16c3d4739f5fabb17e5896056cdc0ea8e22f344..pull/443880/head))
Merge: [`66cc8551bb947095698c3062d42b5b3229969272`](https://github.com/NixOS/nixpkgs/commit/66cc8551bb947095698c3062d42b5b3229969272)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17811732488

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-443880-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k70xaika8hpmvjm2is1mbr8zs94mb1zg-gotip-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-443880-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/63m22axjd1d12rjbrwab3xmq469z7yz1-gotip-0.5.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-443880-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/add5cwjcbz385hzzvhgg5wwarlixrw9n-gotip-0.5.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-443880-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xw7qy9k0zmn95p8w5ilzs5nmlp7cxdrl-gotip-0.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gotip

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gotip

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gotip

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gotip
