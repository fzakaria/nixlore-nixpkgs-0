From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maltego: 4.11.1 -> 4.14.0
Date: Sat, 31 Oct 2026 12:31:27 +0000
Message-ID: <493862.c6543390457@nixpkgs.nixlore.dev>
In-Reply-To: <493862@nixpkgs.nixlore.dev>
References: <493862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493862#issuecomment-6543390457
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 493862`
Commit: [`15941b32996facd8d05f8c77b18db3ef9dc763e1`](https://github.com/NixOS/nixpkgs/commit/15941b32996facd8d05f8c77b18db3ef9dc763e1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/15941b32996facd8d05f8c77b18db3ef9dc763e1..pull/493862/head))
Merge: [`4f9fc747eb1132e2c11de0601d437a2bcb8de468`](https://github.com/NixOS/nixpkgs/commit/4f9fc747eb1132e2c11de0601d437a2bcb8de468)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41200494805/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rk28l9yfdpj8r759m8s7jpsf555qw2w0-maltego-4.14.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/67h5vmx9ddxczxnd17533nzybnybxfgp-maltego-4.14.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2qg62cw2r2g7qfl1y7xw4l07d5c78fjh-maltego-4.14.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- maltego

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- maltego

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- maltego
