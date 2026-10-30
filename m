From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] api-linter: 2.4.0 -> 2.4.1
Date: Fri, 30 Oct 2026 05:14:30 +0000
Message-ID: <580755.c6515551881@nixpkgs.nixlore.dev>
In-Reply-To: <580755@nixpkgs.nixlore.dev>
References: <580755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580755#issuecomment-6515551881
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580755`
Commit: [`a7b081073bee772acd65b69efbbca71df7030c7f`](https://github.com/NixOS/nixpkgs/commit/a7b081073bee772acd65b69efbbca71df7030c7f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a7b081073bee772acd65b69efbbca71df7030c7f..pull/580755/head))
Merge: [`2218b4f7038cdc8b325d202d182fa599fb8b2968`](https://github.com/NixOS/nixpkgs/commit/2218b4f7038cdc8b325d202d182fa599fb8b2968)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41006866861/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zxwd9h24km52m5q2hsmz198453lik9bg-api-linter-2.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c9ryym38mvrxdjfjlpvi8h0scix2wpmx-api-linter-2.4.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pwpxqrlj9fkcv2c9vhickl4b66m050pd-api-linter-2.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- api-linter

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- api-linter

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- api-linter
