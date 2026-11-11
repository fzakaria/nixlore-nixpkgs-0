From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] proton-cli: 3.4.0 -> 5.4.0
Date: Wed, 11 Nov 2026 14:08:47 +0000
Message-ID: <584712.c6798033320@nixpkgs.nixlore.dev>
In-Reply-To: <584712@nixpkgs.nixlore.dev>
References: <584712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584712#issuecomment-6798033320
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 584712`
Commit: [`8abb978cd5f11744993c3bd775d8e4e60f550a01`](https://github.com/NixOS/nixpkgs/commit/8abb978cd5f11744993c3bd775d8e4e60f550a01) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8abb978cd5f11744993c3bd775d8e4e60f550a01..pull/584712/head))
Merge: [`c72465456d59bbefc1cbf458ddffd8c1d5071df9`](https://github.com/NixOS/nixpkgs/commit/c72465456d59bbefc1cbf458ddffd8c1d5071df9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43034728875/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1rdsqqh95ah6161rxgc3m4jsvswhyc7w-proton-cli-5.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aa7hbrzfjz0qbbbn95lyl3ny8rm9g4a8-proton-cli-5.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qhwyyvzqlqmiyh0vk8k9vv474pll2g8f-proton-cli-5.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- proton-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- proton-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- proton-cli
