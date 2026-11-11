From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] please-cli: 0.4.4 -> 0.5.0
Date: Wed, 11 Nov 2026 11:54:04 +0000
Message-ID: <586135.c6795100154@nixpkgs.nixlore.dev>
In-Reply-To: <586135@nixpkgs.nixlore.dev>
References: <586135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586135#issuecomment-6795100154
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586135`
Commit: [`9260a0e72c685ae6b00e6b966d6c8efdf38ba1eb`](https://github.com/NixOS/nixpkgs/commit/9260a0e72c685ae6b00e6b966d6c8efdf38ba1eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9260a0e72c685ae6b00e6b966d6c8efdf38ba1eb..pull/586135/head))
Merge: [`4f9e92d4a8b5755aedfa2feac294fd43cb0105e6`](https://github.com/NixOS/nixpkgs/commit/4f9e92d4a8b5755aedfa2feac294fd43cb0105e6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43015118113/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/v9pgsl8p05rbyc1w3zbkkfsa55fsg6md-please-cli-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pbblnw3xcvb973g7z5h0ji1jbicw8c40-please-cli-0.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hml9by4z09q8aahf5419z0vdrrz9z8j1-please-cli-0.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- please-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- please-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- please-cli
