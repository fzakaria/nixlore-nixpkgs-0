From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hyrule: 1.0.1 -> 1.1.0
Date: Sat, 31 Oct 2026 02:09:52 +0000
Message-ID: <529414.c6537609019@nixpkgs.nixlore.dev>
In-Reply-To: <529414@nixpkgs.nixlore.dev>
References: <529414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529414#issuecomment-6537609019
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 529414 --eval local`
Commit: [`f4f3dfabfb893ae977f1d429f58cc5bf498daab7`](https://github.com/NixOS/nixpkgs/commit/f4f3dfabfb893ae977f1d429f58cc5bf498daab7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f4f3dfabfb893ae977f1d429f58cc5bf498daab7..pull/529414/head))
Merge: [`4e90604566e0563c8f9629e721f2f863a576d450`](https://github.com/NixOS/nixpkgs/commit/4e90604566e0563c8f9629e721f2f863a576d450)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41155442729/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0waix5s3g08cqsc4kymgmsggii6a6v4q-python3.14-hyrule-1.1.0-dist \
  /nix/store/vpljnbqbzxpl6fkqadlxi9kqg6nhmr2v-python3.13-hyrule-1.1.0 \
  /nix/store/72xvc7755ffqvbryp3jnhwf38d50nyql-python3.13-hyrule-1.1.0-dist \
  /nix/store/3l5bxwx1ycgl3zyr49z9iabm98jm5dkl-python3.14-hyrule-1.1.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bm3m7qkz4cb4bbkz6334pbjv139h69bv-python3.14-hyrule-1.1.0 \
  /nix/store/3qiyicn7spdlbr9lvf7iplwmsi3zrrp5-python3.13-hyrule-1.1.0 \
  /nix/store/76qdsxrpc6jypm0wmqim3d9cc3kgyq6v-python3.13-hyrule-1.1.0-dist \
  /nix/store/11fzl79r6sxm379687hilxgpy1v9zxzf-python3.14-hyrule-1.1.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m6x0xbzpi4ycim3nab7s6vxlb1pxx2aa-python3.13-hyrule-1.1.0-dist \
  /nix/store/l4890pkp457hkbjsqfmpxz0ni7xsq7c1-python3.14-hyrule-1.1.0-dist \
  /nix/store/74shbhz4ri6r4lip52649i7faiwb241i-python3.13-hyrule-1.1.0 \
  /nix/store/hyg9pwgj1zm3bgn3mi6zf80m2gdaqh8p-python3.14-hyrule-1.1.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.hyrule
- python314Packages.hyrule

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.hyrule
- python314Packages.hyrule

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- python313Packages.hyrule
- python314Packages.hyrule
