From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agru: 0.1.19 -> 0.4.0
Date: Sat, 31 Oct 2026 20:24:46 +0000
Message-ID: <557067.c6548694856@nixpkgs.nixlore.dev>
In-Reply-To: <557067@nixpkgs.nixlore.dev>
References: <557067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557067#issuecomment-6548694856
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 557067`
Commit: [`7df0d7f0ba5b6fef96135eee09f17c6dde23d25c`](https://github.com/NixOS/nixpkgs/commit/7df0d7f0ba5b6fef96135eee09f17c6dde23d25c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7df0d7f0ba5b6fef96135eee09f17c6dde23d25c..pull/557067/head))
Merge: [`1d81ec08ea45f86b16a01e3f83cf28950c390868`](https://github.com/NixOS/nixpkgs/commit/1d81ec08ea45f86b16a01e3f83cf28950c390868)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41238272689/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/jcxaj5w5d54695k6485i9wdxxz38cx4d-agru-0.4.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2znsbi5l153bmq3z79xgjy8mz4i0vqdv-agru-0.4.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- agru

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- agru

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- agru
