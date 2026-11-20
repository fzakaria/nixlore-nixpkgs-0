From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wyoming-piper: 2.5.2 -> 2.5.4
Date: Fri, 20 Nov 2026 21:08:48 +0000
Message-ID: <590752.c7050668277@nixpkgs.nixlore.dev>
In-Reply-To: <590752@nixpkgs.nixlore.dev>
References: <590752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590752#issuecomment-7050668277
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590752`
Commit: [`31fdd64c871f140016e2ba9e58e504befec09d38`](https://github.com/NixOS/nixpkgs/commit/31fdd64c871f140016e2ba9e58e504befec09d38) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/31fdd64c871f140016e2ba9e58e504befec09d38..pull/590752/head))
Merge: [`deba83c95a656029d141a23353df79cbb466db53`](https://github.com/NixOS/nixpkgs/commit/deba83c95a656029d141a23353df79cbb466db53)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44816375310/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/c7gc6yqbzc4qccwgh06wp10nqavm4bch-wyoming-piper-2.5.4 \
  /nix/store/gkvphrppcknhqa4ia0k85l0j87c46fp2-wyoming-piper-2.5.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/6m1064lbd4zi24lrmml2253043gcvya8-wyoming-piper-2.5.4 \
  /nix/store/ygmlz4ph8nkc244k7nfx68n44ls0w280-wyoming-piper-2.5.4-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n5gk3k1yjr35hz7wd30d13z3xglajjls-wyoming-piper-2.5.4 \
  /nix/store/9jgv2a72hqr16bhjqd5kzqmxccm4lql1-wyoming-piper-2.5.4-dist
```
---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- wyoming-piper

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- wyoming-piper

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 1 package built:

- wyoming-piper
