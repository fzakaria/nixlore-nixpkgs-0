From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gallery-dl: 1.32.16 -> 1.32.19
Date: Tue, 03 Nov 2026 12:08:44 +0000
Message-ID: <579499.c6603396337@nixpkgs.nixlore.dev>
In-Reply-To: <579499@nixpkgs.nixlore.dev>
References: <579499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579499#issuecomment-6603396337
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579499`
Commit: [`c60203b1bd97c0a29db1bd1e9abafd17e1e16573`](https://github.com/NixOS/nixpkgs/commit/c60203b1bd97c0a29db1bd1e9abafd17e1e16573) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c60203b1bd97c0a29db1bd1e9abafd17e1e16573..pull/579499/head))
Merge: [`6e4293322f42401e0e94d579923408850ff7d68b`](https://github.com/NixOS/nixpkgs/commit/6e4293322f42401e0e94d579923408850ff7d68b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41632379204/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6y1ca3k6nvnw20gp2i1cixs8zrh3i0ik-gallery-dl-1.32.18-dist \
  /nix/store/ffpz0hyalhbxb00lfk1ydrd20nzhrxmw-gallery-dl-1.32.18
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/an91x05c6birvwfas1airwjzww641bil-gallery-dl-1.32.18-dist \
  /nix/store/vcsdxpm1hsf651rid6zp9hi630hlvsrv-gallery-dl-1.32.18
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/njj597pn96vdrzhivl5fk5g9vprk7gvq-gallery-dl-1.32.18-dist \
  /nix/store/r3509ggqi3yp9k8c6pqxmnyz466wk7in-gallery-dl-1.32.18
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gallery-dl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gallery-dl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gallery-dl
