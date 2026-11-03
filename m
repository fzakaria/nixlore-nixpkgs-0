From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chroncal: 0.15.1 -> 0.17.4
Date: Tue, 03 Nov 2026 07:23:01 +0000
Message-ID: <581994.c6597853081@nixpkgs.nixlore.dev>
In-Reply-To: <581994@nixpkgs.nixlore.dev>
References: <581994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581994#issuecomment-6597853081
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581994`
Commit: [`16c7181f42ee20bc0a048ab08a3934c2734777a1`](https://github.com/NixOS/nixpkgs/commit/16c7181f42ee20bc0a048ab08a3934c2734777a1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/16c7181f42ee20bc0a048ab08a3934c2734777a1..pull/581994/head))
Merge: [`c36b1cfb860bbc6171a83b768740a66bc83cc1b9`](https://github.com/NixOS/nixpkgs/commit/c36b1cfb860bbc6171a83b768740a66bc83cc1b9)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41593250658/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/2i8wal7h6m633xwdvb5xhv3g2p1bpljx-chroncal-0.17.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c8cz5rhdjzxvpp2nm1qhlyy91m03f954-chroncal-0.17.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rxf7sya3ni7mmyf5bz7wqzqybly6vkif-chroncal-0.17.4
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- chroncal

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- chroncal

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- chroncal
