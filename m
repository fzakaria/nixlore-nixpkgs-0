From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] layerx: 1.6.1 -> 1.6.2
Date: Thu, 22 Oct 2026 06:22:24 +0000
Message-ID: <572054.c6334236735@nixpkgs.nixlore.dev>
In-Reply-To: <572054@nixpkgs.nixlore.dev>
References: <572054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572054#issuecomment-6334236735
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 572054`
Commit: [`7642ae6b727f501f1dd79851d8ad7134382acbdd`](https://github.com/NixOS/nixpkgs/commit/7642ae6b727f501f1dd79851d8ad7134382acbdd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7642ae6b727f501f1dd79851d8ad7134382acbdd..pull/572054/head))
Merge: [`9204364b58d982c980b756fcac9c2406b471a96a`](https://github.com/NixOS/nixpkgs/commit/9204364b58d982c980b756fcac9c2406b471a96a)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39492925521/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xclya7mrh2k9zzdhm3gnrk08xw82sv7k-layerx-1.6.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g2wvcb82z6n4y41lq977ypkqlgyn60j1-layerx-1.6.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6f73l8n19prhcmjfs1dwpf9ln0zn69ws-layerx-1.6.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- layerx

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- layerx

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- layerx
