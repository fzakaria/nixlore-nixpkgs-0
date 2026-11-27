From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magic-enum: 0.9.8 -> 0.10.0
Date: Fri, 27 Nov 2026 05:43:31 +0000
Message-ID: <593595.c7210889649@nixpkgs.nixlore.dev>
In-Reply-To: <593595@nixpkgs.nixlore.dev>
References: <593595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593595#issuecomment-7210889649
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593595`
Commit: [`41066b7a03e71ac0900f5fea4ce790292a17bd6e`](https://github.com/NixOS/nixpkgs/commit/41066b7a03e71ac0900f5fea4ce790292a17bd6e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/41066b7a03e71ac0900f5fea4ce790292a17bd6e..pull/593595/head))
Merge: [`90b2b76ba723c0267246ea9c89e7d1446cfc6158`](https://github.com/NixOS/nixpkgs/commit/90b2b76ba723c0267246ea9c89e7d1446cfc6158)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45944374245/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xxzng9zfdv8piqdpwc71xsid7qwv598g-magic-enum-0.10.0 \
  /nix/store/nxna1np728i41y8s0v30f5sr2ja51j4k-basalt-monado-0-unstable-2025-09-25
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y08786f178zra8ksl90vvbmrhvxya8n7-magic-enum-0.10.0 \
  /nix/store/4rwa5dy32z12znwa74pgizqgx39dsg2h-basalt-monado-0-unstable-2025-09-25
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/85pxqb6fgwyi4b8shdlkfnvdj6b2mdyg-magic-enum-0.10.0
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- kemai
- shadps4
- shadps4-qtlauncher
- bb-launcher

  :white_check_mark: 2 packages built:

- magic-enum
- basalt-monado

---
### `aarch64-linux`

  :x: 1 package failed to build:

- kemai

  :white_check_mark: 2 packages built:

- magic-enum
- basalt-monado

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- magic-enum
