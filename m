From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddev: 1.25.5 -> 1.25.6
Date: Sat, 21 Nov 2026 23:38:34 +0000
Message-ID: <591112.c7071008333@nixpkgs.nixlore.dev>
In-Reply-To: <591112@nixpkgs.nixlore.dev>
References: <591112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591112#issuecomment-7071008333
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 591112`
Commit: [`a61683194b42790c1c020bacbaf507f3498ceec3`](https://github.com/NixOS/nixpkgs/commit/a61683194b42790c1c020bacbaf507f3498ceec3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a61683194b42790c1c020bacbaf507f3498ceec3..pull/591112/head))
Merge: [`dbf9294fb15276547bc157d22c72441909458266`](https://github.com/NixOS/nixpkgs/commit/dbf9294fb15276547bc157d22c72441909458266)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44961378172/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m6w7zzrzx5nkmh1i55k05wwgd80p5262-ddev-1.25.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/m8mziynzi8d4gl629kqd4hgbh3kcib51-ddev-1.25.6
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/vz5xchjb0svzdbz7syd04nnd1yaci71w-ddev-1.25.6
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- ddev

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- ddev

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- ddev
