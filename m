From: "MoraxycBot" <MoraxycBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pi-coding-agent: 1.7.0 -> 1.8.0
Date: Fri, 04 Dec 2026 00:35:46 +0000
Message-ID: <597277.c7396956456@nixpkgs.nixlore.dev>
In-Reply-To: <597277@nixpkgs.nixlore.dev>
References: <597277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597277#issuecomment-7396956456
X-GitHub-Login: MoraxycBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 597277`
Commit: [`47d62ef70063001fe312c67a2c001a7e4ba7ab2f`](https://github.com/NixOS/nixpkgs/commit/47d62ef70063001fe312c67a2c001a7e4ba7ab2f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/47d62ef70063001fe312c67a2c001a7e4ba7ab2f..pull/597277/head))
Merge: [`161dffeeaae9396883f0255a1a942746daea41f5`](https://github.com/NixOS/nixpkgs/commit/161dffeeaae9396883f0255a1a942746daea41f5)

Logs: https://github.com/Moraxyc/nixpkgs-review-gha/actions/runs/47236064149/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/wzmf1wxknnjdpcdfrhj7xa2syg7iirr5-pi-coding-agent-1.8.0 \
  /nix/store/szc7qx5z0rckq1dsmyd7n7j1fdw2khd3-pi-acp-0.0.35
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/qyms0dkki14cvmjpa3wzmmnwgfqj4a6h-pi-acp-0.0.35 \
  /nix/store/4skh4cgjaw02cawl72iqmhrja4qjqlcd-pi-coding-agent-1.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://nix-cache.qaq.li/moraxyc' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    moraxyc:fLUN1qkE59zF7jNqc2paA06LcxLzcoBMyGfWLOKU2NY=
  ' \
  /nix/store/yrnblrdlls3wk0rrbwi48l0yrpyhchp2-pi-coding-agent-1.8.0 \
  /nix/store/p0bj14sgwqj61c4wfdw3c1p8sv47a2ds-pi-acp-0.0.35
```
---
### `x86_64-linux`
:white_check_mark: 2 packages built:

- pi-coding-agent
- pi-acp

---
### `aarch64-linux`
:white_check_mark: 2 packages built:

- pi-coding-agent
- pi-acp

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 2 packages built:

- pi-acp
- pi-coding-agent
