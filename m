From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghidra-extensions.lightkeeper: 1.4.1 -> 1.5.0
Date: Tue, 03 Nov 2026 08:30:51 +0000
Message-ID: <581785.c6598956673@nixpkgs.nixlore.dev>
In-Reply-To: <581785@nixpkgs.nixlore.dev>
References: <581785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581785#issuecomment-6598956673
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581785`
Commit: [`b858b6819d3acaabf0d9590f2a00b673753f8e0b`](https://github.com/NixOS/nixpkgs/commit/b858b6819d3acaabf0d9590f2a00b673753f8e0b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b858b6819d3acaabf0d9590f2a00b673753f8e0b..pull/581785/head))
Merge: [`8b442499f8d4149064f02e96bb23f41ef8746c8c`](https://github.com/NixOS/nixpkgs/commit/8b442499f8d4149064f02e96bb23f41ef8746c8c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41600580663/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nj56ja0fhi2rqzwv7pbryr13dl90rz8n-lightkeeper-1.5.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wh720lj14mbwikg6kgi6a5z55h1d9k6y-lightkeeper-1.5.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n2rc1hh18gxjqqp45lqv5hj8wkzsy9f1-lightkeeper-1.5.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ghidra-extensions.lightkeeper

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ghidra-extensions.lightkeeper

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ghidra-extensions.lightkeeper
