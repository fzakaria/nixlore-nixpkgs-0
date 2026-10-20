From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubectl-gadget: 0.56.2 -> 0.57.0
Date: Tue, 20 Oct 2026 04:17:29 +0000
Message-ID: <574958.c6283264183@nixpkgs.nixlore.dev>
In-Reply-To: <574958@nixpkgs.nixlore.dev>
References: <574958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574958#issuecomment-6283264183
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 574958`
Commit: [`759b0226abda17c155caa2bf1f79b791c04e20f9`](https://github.com/NixOS/nixpkgs/commit/759b0226abda17c155caa2bf1f79b791c04e20f9) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/759b0226abda17c155caa2bf1f79b791c04e20f9..pull/574958/head))
Merge: [`46a9eb3d6317f49f6a12d533139c1860acaaf8e1`](https://github.com/NixOS/nixpkgs/commit/46a9eb3d6317f49f6a12d533139c1860acaaf8e1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39366620887/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i01afljfcjva0rb2mn1lb5kwz8am4fl9-kubectl-gadget-0.57.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sc6x33w9sz22lsdn74pcmhkz5wmxxdr5-kubectl-gadget-0.57.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cmsv237sniq79812xgn99rl0hakca0xg-kubectl-gadget-0.57.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- kubectl-gadget

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- kubectl-gadget

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- kubectl-gadget
