From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treemd: 0.9.1 -> 0.10.0
Date: Thu, 29 Oct 2026 23:11:34 +0000
Message-ID: <580146.c6510694457@nixpkgs.nixlore.dev>
In-Reply-To: <580146@nixpkgs.nixlore.dev>
References: <580146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580146#issuecomment-6510694457
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 580146`
Commit: [`b8849358589dc85e91ec62d7f23ea0677573e0c3`](https://github.com/NixOS/nixpkgs/commit/b8849358589dc85e91ec62d7f23ea0677573e0c3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b8849358589dc85e91ec62d7f23ea0677573e0c3..pull/580146/head))
Merge: [`db1609dc2ec335155d87186e7dd10a220cdbb882`](https://github.com/NixOS/nixpkgs/commit/db1609dc2ec335155d87186e7dd10a220cdbb882)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40969626272/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/k73f3jsgk8kh2bfm5rf7341is07dy4br-treemd-0.10.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/rgif8k2cjpgrr8l1sxil61ryrv7gi70h-treemd-0.10.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p30lzc89ms0kg0i7cw64cyiik0sw1hla-treemd-0.10.0
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- treemd

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- treemd

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- treemd
