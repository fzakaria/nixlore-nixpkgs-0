From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebeat8: 8.19.24 -> 8.19.26
Date: Tue, 17 Nov 2026 06:38:47 +0000
Message-ID: <588466.c6940798225@nixpkgs.nixlore.dev>
In-Reply-To: <588466@nixpkgs.nixlore.dev>
References: <588466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588466#issuecomment-6940798225
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588466`
Commit: [`150bde5d5eaff5f2a74afcbd42485d5c11b471eb`](https://github.com/NixOS/nixpkgs/commit/150bde5d5eaff5f2a74afcbd42485d5c11b471eb) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/150bde5d5eaff5f2a74afcbd42485d5c11b471eb..pull/588466/head))
Merge: [`379949392636f92f40b20aac5cd7f7a7a4b631bd`](https://github.com/NixOS/nixpkgs/commit/379949392636f92f40b20aac5cd7f7a7a4b631bd)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44008389959/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0npxpy6x166b040z7r484pdnarh8p5j8-filebeat-8.19.25
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ygnfhcqjah6p56n6bnhjfnhx1j2xva82-filebeat-8.19.25
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2b40gw32478qzbx1shk4invb0rd72i6x-filebeat-8.19.25
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- filebeat8

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- filebeat8

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- filebeat8
