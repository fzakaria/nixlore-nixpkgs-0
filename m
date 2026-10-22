From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] equicord: 2026-09-03 -> 2026-11-21
Date: Thu, 22 Oct 2026 17:50:28 +0000
Message-ID: <563161.c6347444527@nixpkgs.nixlore.dev>
In-Reply-To: <563161@nixpkgs.nixlore.dev>
References: <563161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563161#issuecomment-6347444527
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 563161`
Commit: [`6266fa172d3cb6ff6d4ae56280b803ba147d602f`](https://github.com/NixOS/nixpkgs/commit/6266fa172d3cb6ff6d4ae56280b803ba147d602f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6266fa172d3cb6ff6d4ae56280b803ba147d602f..pull/563161/head))
Merge: [`1e8555d7eb372e69cdb5622b76b928ecc0d4f14d`](https://github.com/NixOS/nixpkgs/commit/1e8555d7eb372e69cdb5622b76b928ecc0d4f14d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39824661543/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9fkm9bq79x8325dm8125yn3r1v3dq61g-equicord-2026-10-08
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2isbihwj6z2xry73zsrjk2sdd8xhkaq2-equicord-2026-10-08
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4rfw6ap5l870ma6wr7y9zl4vwjsw12bj-equicord-2026-10-08
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- equicord

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- equicord

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- equicord
