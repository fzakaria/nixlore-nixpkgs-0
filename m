From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] easytier: make easytier-web optional and default withQuic to true
Date: Sun, 29 Nov 2026 14:28:00 +0000
Message-ID: <595038.c7257324571@nixpkgs.nixlore.dev>
In-Reply-To: <595038@nixpkgs.nixlore.dev>
References: <595038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595038#issuecomment-7257324571
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 595038`
Commit: [`f7360c2ff988aa4424fba4454af0129ee354b640`](https://github.com/NixOS/nixpkgs/commit/f7360c2ff988aa4424fba4454af0129ee354b640) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f7360c2ff988aa4424fba4454af0129ee354b640..pull/595038/head))
Merge: [`522133e742e3ced4f0f9c80d266d2b17fceed4f4`](https://github.com/NixOS/nixpkgs/commit/522133e742e3ced4f0f9c80d266d2b17fceed4f4)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/46268748477/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/0sf75ch6p5njd3mypaa3a221sgis8acm-terracotta-0.4.2 \
  /nix/store/0bmwz9lxb0jy2yrwfk6nx4ls8q07gs0y-nixpkgs-manual-27.05 \
  /nix/store/7kxgzdg9pz2n8fgm0f84h3p30xqdshdl-easytier-2.7.1 \
  /nix/store/hz53m5jk1qlb0db2savnbi5hm0jiflfl-hmcl-3.17.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/mnamn531cmxl6rvnhq1hfhz4s2friwx2-terracotta-0.4.2 \
  /nix/store/44a8rlddn67v8ynxwabnp49p9dkc4rh7-easytier-2.7.1 \
  /nix/store/9yi1g589hvflkr4r35wa1cj4bmk665wk-nixpkgs-manual-27.05 \
  /nix/store/m0m7mhg1w3rlgfnsf0gljg1f1gk22whd-hmcl-3.17.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/07lmhbz0msgbjxjb2wgwwhmqsc7rzqq7-easytier-2.7.1 \
  /nix/store/s2z9zshybvqc06bg51fpd3jdhypgxn77-nixpkgs-manual-27.05 \
  /nix/store/bwjkqd36fmc92iw89ibjfh6fdlx53ym3-hmcl-3.17.2 \
  /nix/store/4jfyr5rxk370qzm1ki1xsv9lnjcn715m-terracotta-0.4.2
```
---
### `x86_64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 4 packages built:

- easytier
- terracotta
- nixpkgs-manual
- hmcl

---
### `aarch64-linux`
:fast_forward: 1 package blacklisted:

- tests.nixos-functions.nixos-test
:white_check_mark: 4 packages built:

- easytier
- terracotta
- nixpkgs-manual
- hmcl

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 4 packages built:

- easytier
- hmcl
- nixpkgs-manual
- terracotta
