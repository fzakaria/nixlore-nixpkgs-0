From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.11] sing-box: 1.14.4 -> 1.14.5
Date: Sat, 28 Nov 2026 15:20:15 +0000
Message-ID: <594466.c7241388679@nixpkgs.nixlore.dev>
In-Reply-To: <594466@nixpkgs.nixlore.dev>
References: <594466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594466#issuecomment-7241388679
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 594466`
Commit: [`82190cd45e41c25a9ee263ba35b0d0acb6aa0b53`](https://github.com/NixOS/nixpkgs/commit/82190cd45e41c25a9ee263ba35b0d0acb6aa0b53) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/82190cd45e41c25a9ee263ba35b0d0acb6aa0b53..pull/594466/head))
Merge: [`6eae915bd8ce50b8660fd35532c24bc3b249492d`](https://github.com/NixOS/nixpkgs/commit/6eae915bd8ce50b8660fd35532c24bc3b249492d)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/46154740015/attempts/1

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
  /nix/store/7hif83kqcl47802mkbkhzzz16ws07jv6-sing-box-1.14.5
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/ja1xkx27v96swjlyxmh173b2v5j215jb-sing-box-1.14.5 \
  /nix/store/7w4m2znpv2694daws593kih05a4v2api-cronet-go-154.0.8037.49-2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/96n2jidyq52vmh0f8c6397x62vq5si6i-cronet-go-154.0.8037.49-2 \
  /nix/store/6gxkzsj9blpxxszy5f939ylcxirjlwzx-sing-box-1.14.5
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
:white_check_mark: 2 packages built:

- cronet-go
- sing-box
