From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cert-x-gen: 1.8.0 -> 1.9.2
Date: Thu, 26 Nov 2026 01:44:16 +0000
Message-ID: <593316.c7180073820@nixpkgs.nixlore.dev>
In-Reply-To: <593316@nixpkgs.nixlore.dev>
References: <593316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593316#issuecomment-7180073820
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 593316`
Commit: [`62c88349baea73161ccd23919c6c0929037d4eff`](https://github.com/NixOS/nixpkgs/commit/62c88349baea73161ccd23919c6c0929037d4eff) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/62c88349baea73161ccd23919c6c0929037d4eff..pull/593316/head))
Merge: [`ada0b5e21032263e45b482d54f8d2dfe4ac9ec35`](https://github.com/NixOS/nixpkgs/commit/ada0b5e21032263e45b482d54f8d2dfe4ac9ec35)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45735558317/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j1b8sp8yhxv13gfscq1hsx4nybr3ywvf-cert-x-gen-1.9.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1jllj6hd81lhs5bp9kga7sbrj31k8m2l-cert-x-gen-1.9.2
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cert-x-gen

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cert-x-gen

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- cert-x-gen
