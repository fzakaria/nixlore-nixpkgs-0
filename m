From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s9fes: 20181205 -> 20250812
Date: Fri, 30 Oct 2026 21:36:48 +0000
Message-ID: <545593.c6533974763@nixpkgs.nixlore.dev>
In-Reply-To: <545593@nixpkgs.nixlore.dev>
References: <545593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545593#issuecomment-6533974763
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 545593`
Commit: [`630eec83ce5d9853df43a19f40b5e3a89ce16a3e`](https://github.com/NixOS/nixpkgs/commit/630eec83ce5d9853df43a19f40b5e3a89ce16a3e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/630eec83ce5d9853df43a19f40b5e3a89ce16a3e..pull/545593/head))
Merge: [`700a02c62b02ab9d2ac584b94d9bd370f0d79678`](https://github.com/NixOS/nixpkgs/commit/700a02c62b02ab9d2ac584b94d9bd370f0d79678)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41131833779/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dvps1p0fb9pgqr6jrx9vjlb2z0n76cyi-s9fes-20250812
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c1mzr2kfa17rpyq3a2kndvmj6l599f22-s9fes-20250812
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/zjnarvf83493jhwwwwgx5cwaf2gbyflj-s9fes-20250812
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- s9fes

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- s9fes

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- s9fes
