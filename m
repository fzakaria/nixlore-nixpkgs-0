From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shopify-cli: 4.8.3 -> 5.0.1
Date: Wed, 04 Nov 2026 20:39:16 +0000
Message-ID: <572908.c6641548906@nixpkgs.nixlore.dev>
In-Reply-To: <572908@nixpkgs.nixlore.dev>
References: <572908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572908#issuecomment-6641548906
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`132f9ab`](https://github.com/Defelo/nixpkgs-review-gha/commit/132f9aba1c0dc4c94e1156cac124340e47bcbb86))

Command: `nixpkgs-review pr 572908`
Commit: [`6c7b684a56aaca4c713b3bac204809c6587f73ec`](https://github.com/NixOS/nixpkgs/commit/6c7b684a56aaca4c713b3bac204809c6587f73ec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6c7b684a56aaca4c713b3bac204809c6587f73ec..pull/572908/head))
Merge: [`84e8ff7afb1496805232b13aca832756f452599e`](https://github.com/NixOS/nixpkgs/commit/84e8ff7afb1496805232b13aca832756f452599e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41905777746/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/df4fp01q2cw6w17nn2sq6hc0jdw73nsb-shopify-5.0.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mk2k0mv9w2xw2avqc0p591f4jf54vbs8-shopify-5.0.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ijx1s4w35j6vgy28pppf5vpk5sn7wkcr-shopify-5.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- shopify-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- shopify-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- shopify-cli
