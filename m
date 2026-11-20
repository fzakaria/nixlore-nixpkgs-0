From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] benchexec: 3.35 -> 3.36
Date: Fri, 20 Nov 2026 21:17:36 +0000
Message-ID: <590159.c7050844871@nixpkgs.nixlore.dev>
In-Reply-To: <590159@nixpkgs.nixlore.dev>
References: <590159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590159#issuecomment-7050844871
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590159`
Commit: [`ca52ff4a3b580515f4581ec5471d58dbe2d575a8`](https://github.com/NixOS/nixpkgs/commit/ca52ff4a3b580515f4581ec5471d58dbe2d575a8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ca52ff4a3b580515f4581ec5471d58dbe2d575a8..pull/590159/head))
Merge: [`e2bce24e970efb6d0f711112c3650d2273cd30a5`](https://github.com/NixOS/nixpkgs/commit/e2bce24e970efb6d0f711112c3650d2273cd30a5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44818735120/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/24z5c2xj6hzv4rpdxx945bkx8b3yazy9-benchexec-3.36 \
  /nix/store/ra9c2xc5zp94jwdnz0k59xi22n9iqf98-benchexec-3.36-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/srd979c7rizcpmgzdk3frg184k57smyb-benchexec-3.36-dist \
  /nix/store/dmg190ps8h9jfw7a0rgpic16ij1w943l-benchexec-3.36
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- benchexec

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- benchexec
