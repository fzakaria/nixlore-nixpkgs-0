From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb_118: 11.8.8 -> 11.8.9
Date: Tue, 03 Nov 2026 08:15:50 +0000
Message-ID: <581903.c6598697681@nixpkgs.nixlore.dev>
In-Reply-To: <581903@nixpkgs.nixlore.dev>
References: <581903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581903#issuecomment-6598697681
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581903`
Commit: [`ab3815c469abc732351766113bd6736e558edc82`](https://github.com/NixOS/nixpkgs/commit/ab3815c469abc732351766113bd6736e558edc82) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ab3815c469abc732351766113bd6736e558edc82..pull/581903/head))
Merge: [`882f021e6b72bc2f0e1198c088d6ecdf782f9175`](https://github.com/NixOS/nixpkgs/commit/882f021e6b72bc2f0e1198c088d6ecdf782f9175)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41595476399/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9jrq4jpk4jgfi9a8n3z3h8z04q3a5hpx-mariadb-server-11.8.9-man \
  /nix/store/zzcdqjssyh8mq8ra4r7lrkbfsg2qfv7z-mariadb-server-11.8.9
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/31nhvm5llchzfw31m4da0ivr0k765m0i-mariadb-server-11.8.9-man \
  /nix/store/ya091dn5c0lgzmblimksdgz462xaf29f-mariadb-server-11.8.9
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vgydn80jyjws6m1rw29p2x3gcvr2apl1-mariadb-server-11.8.9-man \
  /nix/store/g2b4q7mbzklazhj6wqvpnasw1xvf0raw-mariadb-server-11.8.9
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- mariadb_118

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- mariadb_118

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- mariadb_118
