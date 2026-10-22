From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cryptoverif: 2.12 -> 2.13
Date: Thu, 22 Oct 2026 22:32:25 +0000
Message-ID: <561697.c6352760491@nixpkgs.nixlore.dev>
In-Reply-To: <561697@nixpkgs.nixlore.dev>
References: <561697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561697#issuecomment-6352760491
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 561697`
Commit: [`3ca33576a77f4ba8dc871f3a7b6d9adbeb1905bc`](https://github.com/NixOS/nixpkgs/commit/3ca33576a77f4ba8dc871f3a7b6d9adbeb1905bc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3ca33576a77f4ba8dc871f3a7b6d9adbeb1905bc..pull/561697/head))
Merge: [`8885b8bc77943f40e6427de6e33405600307f388`](https://github.com/NixOS/nixpkgs/commit/8885b8bc77943f40e6427de6e33405600307f388)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39854610705/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p1s2sdbxkp8kr23cn4p9x88aymn9zw90-cryptoverif-2.13
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jbn7cy3v6prajq0axvfab09ij5a9ca4z-cryptoverif-2.13
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/r67nhdxn3j0iy5ih4m3c2y7blhjzmqrz-cryptoverif-2.13
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cryptoverif

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cryptoverif

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cryptoverif
