From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycbor: 7.0 -> 7.1
Date: Sat, 24 Oct 2026 23:35:29 +0000
Message-ID: <577999.c6390942985@nixpkgs.nixlore.dev>
In-Reply-To: <577999@nixpkgs.nixlore.dev>
References: <577999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577999#issuecomment-6390942985
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577999`
Commit: [`c44cf393d2343ee0d00cede448151e7fb40fa798`](https://github.com/NixOS/nixpkgs/commit/c44cf393d2343ee0d00cede448151e7fb40fa798) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c44cf393d2343ee0d00cede448151e7fb40fa798..pull/577999/head))
Merge: [`da3fa84a062088c035a8ab84282afd8b599fa406`](https://github.com/NixOS/nixpkgs/commit/da3fa84a062088c035a8ab84282afd8b599fa406)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40142817882/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xr5w0b0q17f1wfavgszpcn2xhi1wr6rb-tinycbor-7.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yp94anhaqah8pnfy8j7hd6mvl0shngwb-tinycbor-7.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/16z1s23i0lcrzkz9a0zrwqg1yk2vqqw6-tinycbor-7.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- tinycbor

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- tinycbor

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- tinycbor
