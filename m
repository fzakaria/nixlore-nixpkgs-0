From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] basalt: 0.13.0 -> 0.14.0
Date: Thu, 26 Nov 2026 02:01:39 +0000
Message-ID: <593219.c7180385434@nixpkgs.nixlore.dev>
In-Reply-To: <593219@nixpkgs.nixlore.dev>
References: <593219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593219#issuecomment-7180385434
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593219`
Commit: [`f6dd990f656a3f2e798ec2ef6903141216fd2354`](https://github.com/NixOS/nixpkgs/commit/f6dd990f656a3f2e798ec2ef6903141216fd2354) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f6dd990f656a3f2e798ec2ef6903141216fd2354..pull/593219/head))
Merge: [`05e3a93768eeceb86e6d920681f2d2ef838db5db`](https://github.com/NixOS/nixpkgs/commit/05e3a93768eeceb86e6d920681f2d2ef838db5db)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45738431203/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/awzkrg3rc7b235qlvwwpqpzahavlw73p-basalt-0.14.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zv867881nlg8a1rkyafkshwz6zq20iyq-basalt-0.14.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- basalt

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- basalt

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- basalt
