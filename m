From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minetest-mapserver: 4.10.0 -> 4.15.0
Date: Fri, 30 Oct 2026 10:22:45 +0000
Message-ID: <579440.c6520413279@nixpkgs.nixlore.dev>
In-Reply-To: <579440@nixpkgs.nixlore.dev>
References: <579440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579440#issuecomment-6520413279
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579440`
Commit: [`15147f5f2923303880fe4501fc009ae785c79c91`](https://github.com/NixOS/nixpkgs/commit/15147f5f2923303880fe4501fc009ae785c79c91) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/15147f5f2923303880fe4501fc009ae785c79c91..pull/579440/head))
Merge: [`0f3e729d6e4e397eceadfcb14254a31efb44ad7d`](https://github.com/NixOS/nixpkgs/commit/0f3e729d6e4e397eceadfcb14254a31efb44ad7d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41039046680/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/b5nx57h1yp0zm4rc0x71wfb95pdzpzm8-minetest-mapserver-4.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rk9s2v0kr5xas1c105b6vffl47lbg58y-minetest-mapserver-4.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- minetest-mapserver

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- minetest-mapserver

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- minetest-mapserver
