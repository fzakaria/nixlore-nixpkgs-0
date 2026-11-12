From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] render-cli: 2.24.0 -> 2.38.0
Date: Thu, 12 Nov 2026 16:04:18 +0000
Message-ID: <587046.c6828791100@nixpkgs.nixlore.dev>
In-Reply-To: <587046@nixpkgs.nixlore.dev>
References: <587046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587046#issuecomment-6828791100
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587046`
Commit: [`ca571dbe79cedfcf88f6eeff3ce1ff1a17e7cad6`](https://github.com/NixOS/nixpkgs/commit/ca571dbe79cedfcf88f6eeff3ce1ff1a17e7cad6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ca571dbe79cedfcf88f6eeff3ce1ff1a17e7cad6..pull/587046/head))
Merge: [`4c6ddf9cc875663df918a9fd8cc0ca423b492560`](https://github.com/NixOS/nixpkgs/commit/4c6ddf9cc875663df918a9fd8cc0ca423b492560)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43252851481/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p7j9rxbzs6q1q3g9l8nhyjfj8ww4zgja-render-cli-2.36.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cn1q8bbv5qqdd35x2xccj4zd9482f6mi-render-cli-2.36.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wmyljrra7f5pfjmdb2lwgv6nlhymaqwz-render-cli-2.36.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- render-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- render-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- render-cli
