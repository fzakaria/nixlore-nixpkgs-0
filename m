From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwg-hello: 0.5.0 -> 0.5.1
Date: Tue, 03 Nov 2026 05:22:09 +0000
Message-ID: <581312.c6596144454@nixpkgs.nixlore.dev>
In-Reply-To: <581312@nixpkgs.nixlore.dev>
References: <581312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581312#issuecomment-6596144454
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581312`
Commit: [`199cf04a38cca630286541df092101eeb2ce146c`](https://github.com/NixOS/nixpkgs/commit/199cf04a38cca630286541df092101eeb2ce146c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/199cf04a38cca630286541df092101eeb2ce146c..pull/581312/head))
Merge: [`34e857fc753e56fa1c294a855d50911f36016a90`](https://github.com/NixOS/nixpkgs/commit/34e857fc753e56fa1c294a855d50911f36016a90)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41583294900/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6mkpmgz1ca1c8bgli30i1xp7kw0ww2si-nwg-hello-0.5.1 \
  /nix/store/r8z6pn0bqly5728ngbamlkpln6157572-nwg-hello-0.5.1-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ddv36232w9d433yggnm90q0sp2q7dxl0-nwg-hello-0.5.1-dist \
  /nix/store/n1d06gw1yldqbyhdyqp5nrpfwgvjgcp8-nwg-hello-0.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- nwg-hello

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nwg-hello
