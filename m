From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ttl: 0.26.0 -> 0.27.2
Date: Fri, 11 Dec 2026 01:44:59 +0000
Message-ID: <600485.c7606845207@nixpkgs.nixlore.dev>
In-Reply-To: <600485@nixpkgs.nixlore.dev>
References: <600485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600485#issuecomment-7606845207
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 600485`
Commit: [`85ef2a36d6b1207a77713c8637cc56dfa372bed3`](https://github.com/NixOS/nixpkgs/commit/85ef2a36d6b1207a77713c8637cc56dfa372bed3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/85ef2a36d6b1207a77713c8637cc56dfa372bed3..pull/600485/head))
Merge: [`d0ea6810586df85b1b8563090aafb393ddb26c9a`](https://github.com/NixOS/nixpkgs/commit/d0ea6810586df85b1b8563090aafb393ddb26c9a)

Triggered by @herbetom (15121114)
Logs: https://github.com/herbetom/nixpkgs-review-gha/actions/runs/48690458174/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/dfm12ysf8zq4z318m5yjh63hch8s13rj-ttl-0.27.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/df4r66k19vb99fcd37g7wfi6vjp4716w-ttl-0.27.2
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.tomhe.de/tom-public' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    tom-public:Jbm18H3SRoO3Ymq+zQCcKDvPGT5UtL2VBEGKMyJq1xQ=
  ' \
  /nix/store/1b0svl09q53vv4xlgzx5q7gy40880qdk-ttl-0.27.2
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- ttl

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- ttl

---
### `aarch64-darwin` (sandbox = false)
:white_check_mark: 1 package built:

- ttl
