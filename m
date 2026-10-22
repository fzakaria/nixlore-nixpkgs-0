From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goa: 3.30.0 -> 3.32.0
Date: Thu, 22 Oct 2026 16:08:39 +0000
Message-ID: <563927.c6345417703@nixpkgs.nixlore.dev>
In-Reply-To: <563927@nixpkgs.nixlore.dev>
References: <563927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563927#issuecomment-6345417703
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 563927`
Commit: [`3187b831c0ca7268522abe441f3ae6d8ddd7d926`](https://github.com/NixOS/nixpkgs/commit/3187b831c0ca7268522abe441f3ae6d8ddd7d926) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3187b831c0ca7268522abe441f3ae6d8ddd7d926..pull/563927/head))
Merge: [`b2a35a30380b9429454d3de02aeaa209cf02cbc7`](https://github.com/NixOS/nixpkgs/commit/b2a35a30380b9429454d3de02aeaa209cf02cbc7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39810008167/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y1y12xszvhcf0a8qj97drdli5q3j6jzw-goa-3.32.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cjb9d4j922csg2ksjm1ag0ia5jqbikhm-goa-3.32.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bivln9h1vlgy91bz08709hbba43fj6an-goa-3.32.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- goa

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- goa

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- goa
