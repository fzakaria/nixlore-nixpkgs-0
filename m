From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stax: 0.102.2 -> 0.118.0
Date: Fri, 30 Oct 2026 21:08:05 +0000
Message-ID: <552571.c6533489178@nixpkgs.nixlore.dev>
In-Reply-To: <552571@nixpkgs.nixlore.dev>
References: <552571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552571#issuecomment-6533489178
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 552571`
Commit: [`8e6f595d30daeeb77b50279e3b5ae79182ab4684`](https://github.com/NixOS/nixpkgs/commit/8e6f595d30daeeb77b50279e3b5ae79182ab4684) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8e6f595d30daeeb77b50279e3b5ae79182ab4684..pull/552571/head))
Merge: [`d2fd3bc13419af127a4988828cdf71144ad3de96`](https://github.com/NixOS/nixpkgs/commit/d2fd3bc13419af127a4988828cdf71144ad3de96)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41126845188/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bfbglnh2kkcm85yima87zvshzx7h33zi-stax-0.118.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/h49c78rwzjv61j5sbsf3xgcfj2y7dk7m-stax-0.118.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sjzkxljgk4djc787qyyv19i9rg30kpxd-stax-0.118.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- stax

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- stax

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- stax
