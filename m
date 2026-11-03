From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcli: 2.13.0 -> 2.14.0
Date: Tue, 03 Nov 2026 08:16:43 +0000
Message-ID: <581812.c6598712723@nixpkgs.nixlore.dev>
In-Reply-To: <581812@nixpkgs.nixlore.dev>
References: <581812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581812#issuecomment-6598712723
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581812`
Commit: [`dc3f14c30754c5cabf120d9d46cee6207803e15c`](https://github.com/NixOS/nixpkgs/commit/dc3f14c30754c5cabf120d9d46cee6207803e15c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc3f14c30754c5cabf120d9d46cee6207803e15c..pull/581812/head))
Merge: [`212e44ee9b1ae4951d28be511f4b6a8f6b369e61`](https://github.com/NixOS/nixpkgs/commit/212e44ee9b1ae4951d28be511f4b6a8f6b369e61)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41599723395/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8py0kdqi36apsl5s7p7hyz2c3cjp0p9g-gcli-2.14.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/3sh1aq7a0v4ynslz2a3rp2gdss526z47-gcli-2.14.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/8jp06ljk2j08i5439axrak4cq83sz1i9-gcli-2.14.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- gcli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- gcli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- gcli
