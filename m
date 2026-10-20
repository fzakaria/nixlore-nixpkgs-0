From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] survex: 1.4.22 -> 1.4.24
Date: Tue, 20 Oct 2026 03:30:32 +0000
Message-ID: <575057.c6282670720@nixpkgs.nixlore.dev>
In-Reply-To: <575057@nixpkgs.nixlore.dev>
References: <575057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575057#issuecomment-6282670720
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575057`
Commit: [`7443530e447c2801bc9c9eb240a4bea93da9d1aa`](https://github.com/NixOS/nixpkgs/commit/7443530e447c2801bc9c9eb240a4bea93da9d1aa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7443530e447c2801bc9c9eb240a4bea93da9d1aa..pull/575057/head))
Merge: [`e7e3e70052be08f48df9e43958af7dc63f55f96a`](https://github.com/NixOS/nixpkgs/commit/e7e3e70052be08f48df9e43958af7dc63f55f96a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39363236964/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n8n128vjnbb7ba63j7mr52gdkwvmj53x-therion-6.4.0 \
  /nix/store/55k4xd5pdrn1km5d851hidaj37ycghz9-survex-1.4.24 \
  /nix/store/zfz5hjfgqm4b9s7jcbqnspvyqcn7cp7g-tunnelx-2023-09-29
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vzfircld7kh1llfqp74h873x43vm5d5n-survex-1.4.24 \
  /nix/store/ddi1f21qb15ph0b51583zimrcbwrfjsx-tunnelx-2023-09-29 \
  /nix/store/2n6llqbqad1d17zxhqwilng62xl9gwib-therion-6.4.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/9xwxxzisgga9wy7saaal84nxaa0z7pj3-survex-1.4.24
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- survex
- tunnelx
- therion

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- survex
- tunnelx
- therion

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- survex
