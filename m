From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slinktool: init at 4.5.0
Date: Sun, 04 Jan 2026 10:36:34 +0000
Message-ID: <476795.c3707956744@nixpkgs.nixlore.dev>
In-Reply-To: <476795@nixpkgs.nixlore.dev>
References: <476795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476795#issuecomment-3707956744
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476795`
Commit: [`eb14730344400710731295f5ed8daa4f1b45f1e0`](https://github.com/NixOS/nixpkgs/commit/eb14730344400710731295f5ed8daa4f1b45f1e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/eb14730344400710731295f5ed8daa4f1b45f1e0..pull/476795/head))
Merge: [`f0d253ba4adc6c38c83bb856270513b68b4633e1`](https://github.com/NixOS/nixpkgs/commit/f0d253ba4adc6c38c83bb856270513b68b4633e1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/20691412001

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476795-x86_64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/waxcjgzgg6n2x75w3xi02238571g0lfn-slinktool-4.5.0
```
- `aarch64-linux`
```shell
nix-store -r --add-root nixpkgs-pr-476795-aarch64-linux \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j5sgy3lyn1jl9a2qmp32i2pv00b0ads1-slinktool-4.5.0
```
- `x86_64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476795-x86_64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wx9r5lqd29klha3ayrwcyxb66k8kh8ay-slinktool-4.5.0
```
- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-476795-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/44s73dwqy3m5d4wn0gzqwq19wg4mi56c-slinktool-4.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- slinktool

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- slinktool

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- slinktool

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- slinktool
