From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libzakalwe: 1.0.0-unstable-2024-02-26 -> 1.0.0-unstable-2026-09-20
Date: Fri, 30 Oct 2026 16:36:29 +0000
Message-ID: <571978.c6528016421@nixpkgs.nixlore.dev>
In-Reply-To: <571978@nixpkgs.nixlore.dev>
References: <571978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571978#issuecomment-6528016421
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 571978`
Commit: [`7f2d6a14caa5923feefc761bab3a465d27724157`](https://github.com/NixOS/nixpkgs/commit/7f2d6a14caa5923feefc761bab3a465d27724157) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7f2d6a14caa5923feefc761bab3a465d27724157..pull/571978/head))
Merge: [`aa55cfa03fedd352c831d34dcaf2e5ac73e52ed1`](https://github.com/NixOS/nixpkgs/commit/aa55cfa03fedd352c831d34dcaf2e5ac73e52ed1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41090011647/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/laqd1zr17y7jq2gz800lbl6k0h5r4vfm-libzakalwe-1.0.0-unstable-2026-09-20 \
  /nix/store/lccr2fgs1plahj0y60gpicv4qbqr5y9x-libzakalwe-1.0.0-unstable-2026-09-20-dev \
  /nix/store/80pciqyjsn3ajyasz3w6gp3cfilys9rf-uade-3.05
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4l2yp7hgd75w5xifqjn53ka1jv6yi8v9-uade-3.05 \
  /nix/store/bpa1175gaan5wryjd50s7r396q2gk7dx-libzakalwe-1.0.0-unstable-2026-09-20 \
  /nix/store/46r13vpci3wkay17h514sjwz7fp8gfay-libzakalwe-1.0.0-unstable-2026-09-20-dev
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/80y5iiwr0c2cqx3w0cx1w134bhk8f8hk-libzakalwe-1.0.0-unstable-2026-09-20-dev \
  /nix/store/1qx0bcb86c54gddy99nlb2gvjl0islgh-libzakalwe-1.0.0-unstable-2026-09-20 \
  /nix/store/vm60nvr1ijn3swgnnvvp3cm04n37zbl7-uade-3.05
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- libzakalwe
- uade

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- libzakalwe
- uade

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- libzakalwe
- uade
