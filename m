From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotip: 0.10.1 -> 0.10.2
Date: Fri, 04 Sep 2026 23:23:14 +0000
Message-ID: <559695.c5547583005@nixpkgs.nixlore.dev>
In-Reply-To: <559695@nixpkgs.nixlore.dev>
References: <559695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559695#issuecomment-5547583005
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`00a1ae2`](https://github.com/Defelo/nixpkgs-review-gha/commit/00a1ae218166f61cbae1a21295bc11f602d8c7c3))

Command: `nixpkgs-review pr 559695`
Commit: [`3dbe766e87d4cc5f8abd0cfb4d818dcd5405b4ba`](https://github.com/NixOS/nixpkgs/commit/3dbe766e87d4cc5f8abd0cfb4d818dcd5405b4ba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3dbe766e87d4cc5f8abd0cfb4d818dcd5405b4ba..pull/559695/head))
Merge: [`705bf7cb1e76e0947c3a7be1dbfda6e22b396a12`](https://github.com/NixOS/nixpkgs/commit/705bf7cb1e76e0947c3a7be1dbfda6e22b396a12)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/33928828480/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/11x0ij94nqgnqgc9k1y13wibjnj0p9lw-gotip-0.10.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c95v9qzcl15cqvhvjcim55w0hp5hv0g1-gotip-0.10.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ls38a3h2mcqhahjh8x40djm7bl26qbyc-gotip-0.10.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gotip

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gotip

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gotip
