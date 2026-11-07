From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] koboldcpp: 1.119 -> 1.124.2
Date: Sat, 07 Nov 2026 07:00:05 +0000
Message-ID: <584273.c6703659164@nixpkgs.nixlore.dev>
In-Reply-To: <584273@nixpkgs.nixlore.dev>
References: <584273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584273#issuecomment-6703659164
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584273`
Commit: [`8c0da522186188886339738808086276a002413f`](https://github.com/NixOS/nixpkgs/commit/8c0da522186188886339738808086276a002413f) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8c0da522186188886339738808086276a002413f..pull/584273/head))
Merge: [`61234df149b3ffcfa5aaf88860a9bc0091c19969`](https://github.com/NixOS/nixpkgs/commit/61234df149b3ffcfa5aaf88860a9bc0091c19969)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42348598483/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fa58crzzxagcf6f9plyn7lmyl4zbi92x-koboldcpp-1.124.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rrqpbxia8j5syrh6mag2gfz4vbn5nhkw-koboldcpp-1.124.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- koboldcpp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- koboldcpp

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- koboldcpp
