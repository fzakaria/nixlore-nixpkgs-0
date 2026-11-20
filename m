From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flake-edit: 0.4.0 -> 0.4.1
Date: Fri, 20 Nov 2026 20:40:08 +0000
Message-ID: <590943.c7050100642@nixpkgs.nixlore.dev>
In-Reply-To: <590943@nixpkgs.nixlore.dev>
References: <590943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590943#issuecomment-7050100642
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590943`
Commit: [`d21b5e7ee009d53f8ca4df7d47f244b147d2f9e0`](https://github.com/NixOS/nixpkgs/commit/d21b5e7ee009d53f8ca4df7d47f244b147d2f9e0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d21b5e7ee009d53f8ca4df7d47f244b147d2f9e0..pull/590943/head))
Merge: [`5ecb6e000c572fd932c95f13c89fbf8015a51a74`](https://github.com/NixOS/nixpkgs/commit/5ecb6e000c572fd932c95f13c89fbf8015a51a74)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44810864608/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6f1rxdbn7ac49az7mp3vdbclv62n9f4n-flake-edit-0.4.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/377x2dv2an2ajv1kdh106aibwr3nyp41-flake-edit-0.4.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- flake-edit

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- flake-edit

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- flake-edit
