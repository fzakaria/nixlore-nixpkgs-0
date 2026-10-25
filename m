From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] warpgate: 0.29.2 -> 0.30.0
Date: Sun, 25 Oct 2026 08:39:12 +0000
Message-ID: <578373.c6395499637@nixpkgs.nixlore.dev>
In-Reply-To: <578373@nixpkgs.nixlore.dev>
References: <578373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578373#issuecomment-6395499637
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 578373`
Commit: [`bce419b489c24263b1797079eaebc361d008fdf4`](https://github.com/NixOS/nixpkgs/commit/bce419b489c24263b1797079eaebc361d008fdf4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/bce419b489c24263b1797079eaebc361d008fdf4..pull/578373/head))
Merge: [`3970b7575f2250b717fff75d5731cc9a00a57d99`](https://github.com/NixOS/nixpkgs/commit/3970b7575f2250b717fff75d5731cc9a00a57d99)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40172038487/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jxiaj6jhakrvpbhsk3nqy0n259n1n0gv-warpgate-0.30.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3k5np81apwg9alfinsvhrarddzimf1vz-warpgate-0.30.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m5wvy4qahicxv32z4fb4i6dyw473jv19-warpgate-0.30.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- warpgate

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- warpgate

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- warpgate
