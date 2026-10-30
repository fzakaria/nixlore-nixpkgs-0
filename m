From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtpass: 1.8.3 -> 1.8.4
Date: Fri, 30 Oct 2026 10:28:21 +0000
Message-ID: <579363.c6520509942@nixpkgs.nixlore.dev>
In-Reply-To: <579363@nixpkgs.nixlore.dev>
References: <579363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579363#issuecomment-6520509942
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 579363`
Commit: [`f745da10fc58519a9d7f162e1c11dd5d34475346`](https://github.com/NixOS/nixpkgs/commit/f745da10fc58519a9d7f162e1c11dd5d34475346) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f745da10fc58519a9d7f162e1c11dd5d34475346..pull/579363/head))
Merge: [`0fc56677c6734ec1e241c913710d83a238e6975a`](https://github.com/NixOS/nixpkgs/commit/0fc56677c6734ec1e241c913710d83a238e6975a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41039523866/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2xvf8lxwzn862756wz2wcgf2wyhwldvr-qtpass-1.8.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gvdpb4bry0n0yqkbls802i0x9whl29y4-qtpass-1.8.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/liz1cpj4s6q97f5jhcn19pcqf4658zwz-qtpass-1.8.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- qtpass

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- qtpass

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- qtpass
