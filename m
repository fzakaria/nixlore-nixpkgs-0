From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] u-config: 0.33.1 -> 0.35.0
Date: Wed, 21 Oct 2026 09:22:08 +0000
Message-ID: <570136.c6312541252@nixpkgs.nixlore.dev>
In-Reply-To: <570136@nixpkgs.nixlore.dev>
References: <570136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570136#issuecomment-6312541252
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 570136`
Commit: [`8ad074aa55a66dec9a1e7ebdb81d61f5cbd37865`](https://github.com/NixOS/nixpkgs/commit/8ad074aa55a66dec9a1e7ebdb81d61f5cbd37865) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8ad074aa55a66dec9a1e7ebdb81d61f5cbd37865..pull/570136/head))
Merge: [`b13d51e797c47724f37eb1d725a5c3ed9c98815b`](https://github.com/NixOS/nixpkgs/commit/b13d51e797c47724f37eb1d725a5c3ed9c98815b)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39575885485/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/yx6brlrc4nr1svfhfnzvpd2nmv25dli6-u-config-0.34.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hlqlc912dp9rgqgbs4lvi3b7wywzfg5p-u-config-0.34.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p2sz9navs426cgvpy1yfw1c768w81zyb-u-config-0.34.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- u-config

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- u-config

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- u-config
