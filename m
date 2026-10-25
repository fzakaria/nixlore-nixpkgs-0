From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iir1: 1.10.0 -> 1.11.1
Date: Sun, 25 Oct 2026 02:53:11 +0000
Message-ID: <577159.c6392667343@nixpkgs.nixlore.dev>
In-Reply-To: <577159@nixpkgs.nixlore.dev>
References: <577159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577159#issuecomment-6392667343
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 577159`
Commit: [`8277dda6c395f7464c2c5edcb1e013953bcb41a0`](https://github.com/NixOS/nixpkgs/commit/8277dda6c395f7464c2c5edcb1e013953bcb41a0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8277dda6c395f7464c2c5edcb1e013953bcb41a0..pull/577159/head))
Merge: [`797889ac9bf6e837dc2cf9fa9d65cd151af958c0`](https://github.com/NixOS/nixpkgs/commit/797889ac9bf6e837dc2cf9fa9d65cd151af958c0)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40155519641/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/4h8jlnk38s2sqf4vvfx7819blm5ln4hv-dosbox-staging-0.82.2-man \
  /nix/store/9dq2w1ssyxq0fzzzybcskrm5jj7n2g2c-dosbox-staging-0.82.2 \
  /nix/store/shm7al3lsklx7fc6zz4igazrk0vf1s83-iir1-1.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vld1lfvhypx0n103g3ah72aj4p74sfpn-dosbox-staging-0.82.2 \
  /nix/store/ad331gyx732lz0vz2c4wv7rkh0fn3pmp-iir1-1.11.0 \
  /nix/store/6rg3swsxx29pf8y55hbww3z3gcg91smv-dosbox-staging-0.82.2-man
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rjny7r6dd4hz5cizcggxy4ric9vrjb9c-iir1-1.11.0 \
  /nix/store/v14zclf7j419plfgrm8qw71wpy7j0r0h-dosbox-staging-0.82.2 \
  /nix/store/k02f63qkbbxm41l8w5dkg39zp9lw6n7g-dosbox-staging-0.82.2-man
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- iir1
- dosbox-staging

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- iir1
- dosbox-staging

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- dosbox-staging
- iir1
