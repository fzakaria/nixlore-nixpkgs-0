From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mathicgb: 1.4 -> 1.6
Date: Sun, 22 Nov 2026 09:50:00 +0000
Message-ID: <591526.c7077398914@nixpkgs.nixlore.dev>
In-Reply-To: <591526@nixpkgs.nixlore.dev>
References: <591526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591526#issuecomment-7077398914
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 591526`
Commit: [`3f370e5d2a9c095591ca580584fd571b0bb17eec`](https://github.com/NixOS/nixpkgs/commit/3f370e5d2a9c095591ca580584fd571b0bb17eec) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3f370e5d2a9c095591ca580584fd571b0bb17eec..pull/591526/head))
Merge: [`5887f7ac592382602b43c10f3eb42810db555fc7`](https://github.com/NixOS/nixpkgs/commit/5887f7ac592382602b43c10f3eb42810db555fc7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/45007107561/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s0f9bj0l8nc5y1hjzjcy0ajx17369aq4-vimplugin-macaulay2-1.26.06 \
  /nix/store/89vdd9i1m14p1j0rzwcf06p683wgwswa-macaulay2-1.26.06 \
  /nix/store/4g49fg32pwvk5qf8di8lisx3scwk6m1m-mathicgb-1.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/j1fqg6ivss1rpf8mzchi8l8c1l4vsril-mathicgb-1.6 \
  /nix/store/i7ypqwmd3ayn995wmg6pnpdm4bwj4d6g-macaulay2-1.26.06 \
  /nix/store/xavlvb402yyppjbrpin4x91mjg6fdsil-vimplugin-macaulay2-1.26.06
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/snqjp1v214nsgy861ymcgkfx1wfqw7b6-mathicgb-1.6 \
  /nix/store/i95gdsq3433b3r35g11i5d2xp6s36ii1-macaulay2-1.26.06 \
  /nix/store/2dbsjschl4h7spj13b1ps6v0917wccmd-vimplugin-macaulay2-1.26.06
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- mathicgb
- macaulay2
- vimPlugins.macaulay2

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- mathicgb
- macaulay2
- vimPlugins.macaulay2

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 3 packages built:

- macaulay2
- mathicgb
- vimPlugins.macaulay2
