From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gotosocial: 0.22.2 -> 0.22.3
Date: Tue, 03 Nov 2026 08:30:17 +0000
Message-ID: <581803.c6598946487@nixpkgs.nixlore.dev>
In-Reply-To: <581803@nixpkgs.nixlore.dev>
References: <581803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581803#issuecomment-6598946487
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581803`
Commit: [`106c96592617c45f8657c439c896be179d2b5159`](https://github.com/NixOS/nixpkgs/commit/106c96592617c45f8657c439c896be179d2b5159) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/106c96592617c45f8657c439c896be179d2b5159..pull/581803/head))
Merge: [`688add6f83d45489cfb39a58a18be78963339ac6`](https://github.com/NixOS/nixpkgs/commit/688add6f83d45489cfb39a58a18be78963339ac6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41600296532/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sb4wg3x04ql3czr1jqnfdab1f479ga38-gotosocial-0.22.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q5fy3bp6vd33qkchaykhq823v99vyvgf-gotosocial-0.22.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i7l9cq38n7p74d1v4g44fif2xw6pvks8-gotosocial-0.22.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gotosocial

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gotosocial

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gotosocial
