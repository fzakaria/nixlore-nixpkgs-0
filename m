From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtp: 2.10.4 -> 2.11.1
Date: Sat, 14 Nov 2026 08:11:58 +0000
Message-ID: <587884.c6874355445@nixpkgs.nixlore.dev>
In-Reply-To: <587884@nixpkgs.nixlore.dev>
References: <587884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587884#issuecomment-6874355445
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 587884`
Commit: [`a5e5d8702f1cf2054519b347f141beebc8964728`](https://github.com/NixOS/nixpkgs/commit/a5e5d8702f1cf2054519b347f141beebc8964728) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a5e5d8702f1cf2054519b347f141beebc8964728..pull/587884/head))
Merge: [`b454f0324b4968eb3e6df864d512957b6593e169`](https://github.com/NixOS/nixpkgs/commit/b454f0324b4968eb3e6df864d512957b6593e169)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43574199318/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ggp37d2d0dzq5k9gxj3vijsilqm8dyzm-wtp-2.11.1
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cs1m3pfr011k12fdqi6l8snlrkxjqdyv-wtp-2.11.1
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sfg76zv0hgdiw4j0xpi1rzsypbrqvyin-wtp-2.11.1
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wtp

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wtp

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- wtp
