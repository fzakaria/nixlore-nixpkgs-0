From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blockbench: 5.2.2 -> 5.2.4
Date: Sun, 29 Nov 2026 06:00:52 +0000
Message-ID: <594852.c7251593357@nixpkgs.nixlore.dev>
In-Reply-To: <594852@nixpkgs.nixlore.dev>
References: <594852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594852#issuecomment-7251593357
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594852`
Commit: [`c29dcf8d291f457bb327fb9bfa71c5c3f0e3a7fa`](https://github.com/NixOS/nixpkgs/commit/c29dcf8d291f457bb327fb9bfa71c5c3f0e3a7fa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c29dcf8d291f457bb327fb9bfa71c5c3f0e3a7fa..pull/594852/head))
Merge: [`a469ee01bf2e5dddb6d0bd2c8aebc6f11fd5ba0d`](https://github.com/NixOS/nixpkgs/commit/a469ee01bf2e5dddb6d0bd2c8aebc6f11fd5ba0d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46230910737/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7nwf6sqp8kzv4nc1p1qqy5ynlj1l13mz-blockbench-5.2.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kpj27yr5xd7cz3qpqda4hs8hkypjjabd-blockbench-5.2.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zs5f3d7cs2300cmwd6wgif57y3j65vp8-blockbench-5.2.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- blockbench

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- blockbench

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- blockbench
