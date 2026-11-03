From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lis: 2.1.16 -> 2.1.20
Date: Tue, 03 Nov 2026 11:28:22 +0000
Message-ID: <581058.c6602616046@nixpkgs.nixlore.dev>
In-Reply-To: <581058@nixpkgs.nixlore.dev>
References: <581058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581058#issuecomment-6602616046
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 581058`
Commit: [`8855c4c8057f3dbfdd82d4a8e0ff28f20227dd84`](https://github.com/NixOS/nixpkgs/commit/8855c4c8057f3dbfdd82d4a8e0ff28f20227dd84) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8855c4c8057f3dbfdd82d4a8e0ff28f20227dd84..pull/581058/head))
Merge: [`f9cdb10f9d463d027e07026023dc864a22359d20`](https://github.com/NixOS/nixpkgs/commit/f9cdb10f9d463d027e07026023dc864a22359d20)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41625535500/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cgx8wrngqz6bd8mp3v5jfnvl88l5m4sj-lis-2.1.20
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n4sqxg1l5lx0d1fljk3nb3hqg2g98piy-lis-2.1.20
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/bis04zvy0q6vwcngvv1q4a67bpd3x6nl-lis-2.1.20
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- lis

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- lis

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- lis
