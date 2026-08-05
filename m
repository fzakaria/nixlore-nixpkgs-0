From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herdr: 0.7.5 -> 0.8.0
Date: Wed, 05 Aug 2026 01:09:08 +0000
Message-ID: <549354.c5186363400@nixpkgs.nixlore.dev>
In-Reply-To: <549354@nixpkgs.nixlore.dev>
References: <549354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549354#issuecomment-5186363400
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`0d7e614`](https://github.com/Defelo/nixpkgs-review-gha/commit/0d7e614b5286627eae0066a4f4e6a4a3bd2555f3))

Command: `nixpkgs-review pr 549354`
Commit: [`0a138cd682bfdb617e570e037bbe03ff35a4c37b`](https://github.com/NixOS/nixpkgs/commit/0a138cd682bfdb617e570e037bbe03ff35a4c37b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0a138cd682bfdb617e570e037bbe03ff35a4c37b..pull/549354/head))
Merge: [`dd3fb9f3629e00d9e6a1f15d15673c59bbcd41d0`](https://github.com/NixOS/nixpkgs/commit/dd3fb9f3629e00d9e6a1f15d15673c59bbcd41d0)

Triggered by @yzhou216 (50000936)
Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/30964956728/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xwv22qcmi5q6p63p7rgrsjf01lk31d54-herdr-0.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fvry9c16xsj63qhswgz6nw7gkhh7jlii-herdr-0.8.0
```
---
### `x86_64-linux`
:white_check_mark: 1 package built:

- herdr

---
### `aarch64-linux`
:white_check_mark: 1 package built:

- herdr

---
### `aarch64-darwin` (sandbox = true)
:x: 1 package failed to build:

- herdr
