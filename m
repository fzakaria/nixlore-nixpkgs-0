From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-cyclonedx: 0.5.9 -> 0.5.10
Date: Sat, 07 Nov 2026 07:31:20 +0000
Message-ID: <584221.c6703946080@nixpkgs.nixlore.dev>
In-Reply-To: <584221@nixpkgs.nixlore.dev>
References: <584221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584221#issuecomment-6703946080
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584221`
Commit: [`7137d3756fdee421b1dc7febb605bde38b896b71`](https://github.com/NixOS/nixpkgs/commit/7137d3756fdee421b1dc7febb605bde38b896b71) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7137d3756fdee421b1dc7febb605bde38b896b71..pull/584221/head))
Merge: [`404ae52199f442f7129d2a6d4bd7b3f7b892c50d`](https://github.com/NixOS/nixpkgs/commit/404ae52199f442f7129d2a6d4bd7b3f7b892c50d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42351101084/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lhc7f88ign474ld88wbcgv623p39p32v-cargo-cyclonedx-0.5.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/aarj7vzbba5a817vy78dwdm8z95aqz5b-cargo-cyclonedx-0.5.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/23b9zq9i7hrgd534sbp6jffnfw4kcjy0-cargo-cyclonedx-0.5.10
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cargo-cyclonedx

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cargo-cyclonedx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cargo-cyclonedx
