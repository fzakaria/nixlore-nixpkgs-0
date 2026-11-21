From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubevirt: 1.9.1 -> 1.10.0
Date: Sat, 21 Nov 2026 01:08:14 +0000
Message-ID: <590107.c7054826043@nixpkgs.nixlore.dev>
In-Reply-To: <590107@nixpkgs.nixlore.dev>
References: <590107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590107#issuecomment-7054826043
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590107`
Commit: [`1603b95c6fd2e93a39b3069c86a9b36b5a401f72`](https://github.com/NixOS/nixpkgs/commit/1603b95c6fd2e93a39b3069c86a9b36b5a401f72) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1603b95c6fd2e93a39b3069c86a9b36b5a401f72..pull/590107/head))
Merge: [`d1a83e8032c71b937bbfbda3aa1d8b6c13f9cf0e`](https://github.com/NixOS/nixpkgs/commit/d1a83e8032c71b937bbfbda3aa1d8b6c13f9cf0e)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44846393410/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/0d92gil7c8xqpknjvh1ch1i8kdvawm85-kubevirt-1.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/85qfzm50sijz3qcy019pz39pj5wh0r24-kubevirt-1.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vxxxcgzbfl85vnzrds602gmr0jzy5385-kubevirt-1.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kubevirt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kubevirt

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kubevirt
