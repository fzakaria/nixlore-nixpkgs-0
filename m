From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengrok: 1.14.17 -> 1.14.21
Date: Fri, 23 Oct 2026 00:04:10 +0000
Message-ID: <561332.c6354074149@nixpkgs.nixlore.dev>
In-Reply-To: <561332@nixpkgs.nixlore.dev>
References: <561332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561332#issuecomment-6354074149
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561332`
Commit: [`2256d111e11de406eca95fdae9b8a0f419c56054`](https://github.com/NixOS/nixpkgs/commit/2256d111e11de406eca95fdae9b8a0f419c56054) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2256d111e11de406eca95fdae9b8a0f419c56054..pull/561332/head))
Merge: [`55208ba5863bbe1c60af7267303e4ef1b2cfb3d5`](https://github.com/NixOS/nixpkgs/commit/55208ba5863bbe1c60af7267303e4ef1b2cfb3d5)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39874577225/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/afkc6rn483r23bhyh7fnwczw2wc742hy-opengrok-1.14.20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xyp44jjgk47c1k6fv1vpzjdn5cm1ybi7-opengrok-1.14.20
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/87z0ra5414kkn28bkc9igvshdamkny3d-opengrok-1.14.20
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- opengrok

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- opengrok

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- opengrok
