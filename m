From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cursor-cli: 0-unstable-2026-10-01 -> 0-unstable-2026-11-05
Date: Fri, 30 Oct 2026 15:53:06 +0000
Message-ID: <574219.c6527074686@nixpkgs.nixlore.dev>
In-Reply-To: <574219@nixpkgs.nixlore.dev>
References: <574219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574219#issuecomment-6527074686
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 574219`
Commit: [`1b8b5f015d3da23af0a77e8a87452efdbeb07b88`](https://github.com/NixOS/nixpkgs/commit/1b8b5f015d3da23af0a77e8a87452efdbeb07b88) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1b8b5f015d3da23af0a77e8a87452efdbeb07b88..pull/574219/head))
Merge: [`fee5e180b42171bd01e60de002118e156c21b482`](https://github.com/NixOS/nixpkgs/commit/fee5e180b42171bd01e60de002118e156c21b482)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41083609394/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kfg76w2pjycbm991ix3jxg3zsfinc3ka-cursor-cli-0-unstable-2026-10-22
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wfgs6ccdpdmkyprl782sl2vpj4hb5n6y-cursor-cli-0-unstable-2026-10-22
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l82b7khxdwqljaxmlb1ksy36lfx26ij1-cursor-cli-0-unstable-2026-10-22
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- cursor-cli

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- cursor-cli

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- cursor-cli
