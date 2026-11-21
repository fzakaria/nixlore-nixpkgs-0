From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treemd: 0.10.0 -> 0.11.0
Date: Sat, 21 Nov 2026 21:56:39 +0000
Message-ID: <591439.c7069828841@nixpkgs.nixlore.dev>
In-Reply-To: <591439@nixpkgs.nixlore.dev>
References: <591439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591439#issuecomment-7069828841
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591439`
Commit: [`6398d8b32abb265142a66989374b0caff368fdfd`](https://github.com/NixOS/nixpkgs/commit/6398d8b32abb265142a66989374b0caff368fdfd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6398d8b32abb265142a66989374b0caff368fdfd..pull/591439/head))
Merge: [`2235a5a3eaedf840e0be7d4618f7d1d15d98d2a3`](https://github.com/NixOS/nixpkgs/commit/2235a5a3eaedf840e0be7d4618f7d1d15d98d2a3)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44952851944/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6p5d5y0zkpvixvh026km45ylywgjyjs8-treemd-0.11.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2r374q8j3x423fyq18y33dn36vw77xdi-treemd-0.11.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- treemd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- treemd

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- treemd
