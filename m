From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] helm-schema: init at 2.3.0
Date: Sun, 17 Aug 2025 02:09:39 +0000
Message-ID: <433199.c3194051485@nixpkgs.nixlore.dev>
In-Reply-To: <433199@nixpkgs.nixlore.dev>
References: <433199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433199#issuecomment-3194051485
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 433199`

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/17015220181

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433199-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v3pyybz7qy863hfqakvmcvlkfmv1zzfz-helm-schema-2.2.1
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-433199-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/92zybx5sgbyyzxis068d1p4hhf9qk2d9-helm-schema-2.2.1
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-433199-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zrs53fqvmh39n6cm63sjwhwfx0wfcz2i-helm-schema-2.2.1
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-433199-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p9kzpch9pr584gly8wsb565b8cjmqhrz-helm-schema-2.2.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kubernetes-helmPlugins.helm-schema

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kubernetes-helmPlugins.helm-schema

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kubernetes-helmPlugins.helm-schema

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kubernetes-helmPlugins.helm-schema
