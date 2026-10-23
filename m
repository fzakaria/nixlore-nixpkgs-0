From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghui: 0.4.6 -> 0.9.1
Date: Fri, 23 Oct 2026 08:33:55 +0000
Message-ID: <554635.c6360880257@nixpkgs.nixlore.dev>
In-Reply-To: <554635@nixpkgs.nixlore.dev>
References: <554635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554635#issuecomment-6360880257
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 554635`
Commit: [`4bc02ae133d6293bfca5b78c69e95b4e3c68d2de`](https://github.com/NixOS/nixpkgs/commit/4bc02ae133d6293bfca5b78c69e95b4e3c68d2de) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4bc02ae133d6293bfca5b78c69e95b4e3c68d2de..pull/554635/head))
Merge: [`964ba1cb55781280520c0199950b6bcdff6718ee`](https://github.com/NixOS/nixpkgs/commit/964ba1cb55781280520c0199950b6bcdff6718ee)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39923908409/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/hs26h483cm691gcn8f8gnz3zq7gigy9x-ghui-0.9.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/mzlcbkcxpghap9nif2hzx38yn8x3mppa-ghui-0.9.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/df4s3cm66qa8wwxp1vn6bml01pcc226h-ghui-0.9.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ghui

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ghui

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ghui
