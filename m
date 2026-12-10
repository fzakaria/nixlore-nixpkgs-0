From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bit-logo: 0.4.0 -> 0.5.0
Date: Thu, 10 Dec 2026 11:32:05 +0000
Message-ID: <600192.c7584550206@nixpkgs.nixlore.dev>
In-Reply-To: <600192@nixpkgs.nixlore.dev>
References: <600192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600192#issuecomment-7584550206
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`a61d6cb`](https://github.com/Defelo/nixpkgs-review-gha/commit/a61d6cbe01eeb54effe6af7ac3a38d3cc577d205))

Command: `nixpkgs-review pr 600192`
Commit: [`20fc9296c7108e1f45660bde9bed82d21d73286b`](https://github.com/NixOS/nixpkgs/commit/20fc9296c7108e1f45660bde9bed82d21d73286b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/20fc9296c7108e1f45660bde9bed82d21d73286b..pull/600192/head))
Merge: [`4df8f51133f94bb58a5f6af40e9169397e2db214`](https://github.com/NixOS/nixpkgs/commit/4df8f51133f94bb58a5f6af40e9169397e2db214)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/48495340030/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vlkd63ppxizizcscmpfa3lrhkfw9s3w8-bit-logo-0.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8wzk1maqpy3w0hy3x2zd61w8d4nz9151-bit-logo-0.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sv78n7x897jdcppb6j91r066b3saf6gc-bit-logo-0.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- bit-logo

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- bit-logo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- bit-logo
