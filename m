From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] composer-require-checker: 4.24.0 -> 4.25.0
Date: Mon, 30 Nov 2026 11:43:58 +0000
Message-ID: <595517.c7277443647@nixpkgs.nixlore.dev>
In-Reply-To: <595517@nixpkgs.nixlore.dev>
References: <595517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595517#issuecomment-7277443647
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595517`
Commit: [`49a91aaabfe0919c964ac85ac91648c29de4d728`](https://github.com/NixOS/nixpkgs/commit/49a91aaabfe0919c964ac85ac91648c29de4d728) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/49a91aaabfe0919c964ac85ac91648c29de4d728..pull/595517/head))
Merge: [`a9637381c8994ca09135a63dffb7a919669e86e1`](https://github.com/NixOS/nixpkgs/commit/a9637381c8994ca09135a63dffb7a919669e86e1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46411208146/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4j4wkzprf5gcd81ib6gf4y81k8d0wcd5-composer-require-checker-4.25.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/pzkls24hc4vfndn4j90s1vmkkf7xgpf4-composer-require-checker-4.25.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r6wwxr7n90vbw0wxcr6bfc1yqrvrz5yw-composer-require-checker-4.25.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- composer-require-checker

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- composer-require-checker

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- composer-require-checker
