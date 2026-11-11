From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webstorm: 2026.2.4 -> 2026.3
Date: Wed, 11 Nov 2026 12:28:41 +0000
Message-ID: <585977.c6795820010@nixpkgs.nixlore.dev>
In-Reply-To: <585977@nixpkgs.nixlore.dev>
References: <585977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585977#issuecomment-6795820010
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 585977`
Commit: [`a178725bb013ad52baeb7fbbfc029853e59dd968`](https://github.com/NixOS/nixpkgs/commit/a178725bb013ad52baeb7fbbfc029853e59dd968) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a178725bb013ad52baeb7fbbfc029853e59dd968..pull/585977/head))
Merge: [`54f7c1abcc8f71f631922d15810821e6dbb2920d`](https://github.com/NixOS/nixpkgs/commit/54f7c1abcc8f71f631922d15810821e6dbb2920d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43019670547/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/z1mp53jxbascqkyxch8vxb11cyqrrvi4-webstorm-2026.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qjr4kwbh1zps86qg39mrqib25wxq8m6w-webstorm-2026.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/52cjnghbb68c98pyrlvlbw9482xxw4qn-webstorm-2026.3
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- webstorm

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- webstorm

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- webstorm
