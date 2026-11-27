From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shopify-cli: 5.0.1 -> 5.2.2
Date: Fri, 27 Nov 2026 22:35:59 +0000
Message-ID: <594329.c7229462377@nixpkgs.nixlore.dev>
In-Reply-To: <594329@nixpkgs.nixlore.dev>
References: <594329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594329#issuecomment-7229462377
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594329`
Commit: [`5197f0ab6db108b7fdf30dca00df91778725262e`](https://github.com/NixOS/nixpkgs/commit/5197f0ab6db108b7fdf30dca00df91778725262e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5197f0ab6db108b7fdf30dca00df91778725262e..pull/594329/head))
Merge: [`95be5168067d471b91e5040f4358e4926b9877c6`](https://github.com/NixOS/nixpkgs/commit/95be5168067d471b91e5040f4358e4926b9877c6)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46075592487/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p9ihn2ixprmclv5ll0nk009kla0c0q4p-shopify-5.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/islhndvr82081zwjnglcimysfrkrg7ln-shopify-5.1.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/alc9s8wrbvfls6ra8qpgcd7wpjs94wip-shopify-5.1.0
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
