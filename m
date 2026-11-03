From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lout: 3.43.4 -> 3.43.5
Date: Tue, 03 Nov 2026 10:47:26 +0000
Message-ID: <581206.c6601623725@nixpkgs.nixlore.dev>
In-Reply-To: <581206@nixpkgs.nixlore.dev>
References: <581206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581206#issuecomment-6601623725
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581206`
Commit: [`431f373cf4bbe884d42742d7db894ae1f23fd874`](https://github.com/NixOS/nixpkgs/commit/431f373cf4bbe884d42742d7db894ae1f23fd874) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/431f373cf4bbe884d42742d7db894ae1f23fd874..pull/581206/head))
Merge: [`3708ff4e5273ee83bea0be329edb9f93e6de1e6f`](https://github.com/NixOS/nixpkgs/commit/3708ff4e5273ee83bea0be329edb9f93e6de1e6f)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41620872341/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q4vxam2r794kc1wnk743w59cji0sfn5q-lout-3.43.5 \
  /nix/store/kqcajdv66zshiqkgmbk859hvpqy4bqxn-skribilo-0.11.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/7bv0jn67si2fnmfwq2nfvz56x3shgm2m-skribilo-0.11.1 \
  /nix/store/j0hmxkhh698r5hv99kfdmysg3agfqc89-lout-3.43.5
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/dl8qrjd0prcpckqf12h1zgwavwm0jw9n-lout-3.43.5
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- lout
- skribilo

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- lout
- skribilo

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lout
