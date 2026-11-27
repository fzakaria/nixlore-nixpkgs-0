From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sing-box: 1.14.4 -> 1.14.5
Date: Fri, 27 Nov 2026 21:06:17 +0000
Message-ID: <594074.c7228136947@nixpkgs.nixlore.dev>
In-Reply-To: <594074@nixpkgs.nixlore.dev>
References: <594074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594074#issuecomment-7228136947
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 594074`
Commit: [`0a13b402720b3698dab0ab803c7096312cbbce94`](https://github.com/NixOS/nixpkgs/commit/0a13b402720b3698dab0ab803c7096312cbbce94) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0a13b402720b3698dab0ab803c7096312cbbce94..pull/594074/head))
Merge: [`362d0839b43ee727048c5b8755a7e575da474ffc`](https://github.com/NixOS/nixpkgs/commit/362d0839b43ee727048c5b8755a7e575da474ffc)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/46061807330/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/div2hxjw6xp4m8bp2dsadabg5m5brwdk-cronet-go-154.0.8037.49-2 \
  /nix/store/sz5a8cgzc7k2hqqswx9k560yinz0qv1l-sing-box-1.14.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/1ggnwsdrylz3q8g7s3axfyspj8nwp903-sing-box-1.14.5 \
  /nix/store/7w4m2znpv2694daws593kih05a4v2api-cronet-go-154.0.8037.49-2
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- cronet-go
- sing-box

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- cronet-go
- sing-box

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 2 packages failed to build:

- cronet-go
- sing-box
