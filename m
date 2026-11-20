From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kuttl: 0.28.0 -> 0.29.0
Date: Fri, 20 Nov 2026 22:48:42 +0000
Message-ID: <590453.c7052508156@nixpkgs.nixlore.dev>
In-Reply-To: <590453@nixpkgs.nixlore.dev>
References: <590453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590453#issuecomment-7052508156
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590453`
Commit: [`3354b7561f2d57592bce76c195c1b8296d47cb73`](https://github.com/NixOS/nixpkgs/commit/3354b7561f2d57592bce76c195c1b8296d47cb73) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3354b7561f2d57592bce76c195c1b8296d47cb73..pull/590453/head))
Merge: [`695228c9e1d118f4011d63f8c945dafc648cd452`](https://github.com/NixOS/nixpkgs/commit/695228c9e1d118f4011d63f8c945dafc648cd452)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44830398921/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1x17cmi3dcy6c9mpwnz221v0674g0qms-kuttl-0.29.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/apafr0wlldw4xch2why732nq34y9dwda-kuttl-0.29.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l4pp50nzrkacklz0fsmi4wzsn1ybvnjf-kuttl-0.29.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kuttl

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kuttl

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kuttl
