From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vale: 3.25.1 -> 3.26.0
Date: Tue, 03 Nov 2026 09:43:22 +0000
Message-ID: <581508.c6600287396@nixpkgs.nixlore.dev>
In-Reply-To: <581508@nixpkgs.nixlore.dev>
References: <581508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581508#issuecomment-6600287396
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581508`
Commit: [`af84b502de90e28ebc7633206e3a89d97992756c`](https://github.com/NixOS/nixpkgs/commit/af84b502de90e28ebc7633206e3a89d97992756c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/af84b502de90e28ebc7633206e3a89d97992756c..pull/581508/head))
Merge: [`be9445c0708cd2b1844f266d6794152d5adb7380`](https://github.com/NixOS/nixpkgs/commit/be9445c0708cd2b1844f266d6794152d5adb7380)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41610336599/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/g7dzwgbh5lrh555qqmk68xpmnhdjpf9v-vale-3.26.0 \
  /nix/store/xdd71qslm4n2v60hhzly0m9m29m8zvd4-vale-ls-0.6.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xwcih3ijarw7as8l0y79y8v8150y3rgp-vale-ls-0.6.0 \
  /nix/store/1q3rxqd4zd3wsbb783kmpkicfhb8acvj-vale-3.26.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/gmcvn932053yqndjdnfq5amxzhy52q8d-vale-3.26.0 \
  /nix/store/92942k7zgb3d8rki236sswkpw87r2hmj-vale-ls-0.6.0
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- vale
- vale-ls

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- vale
- vale-ls

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 2 packages built:

- vale
- vale-ls
