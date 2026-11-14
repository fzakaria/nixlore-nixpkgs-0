From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dwarfs: 0.15.8 -> 0.15.10
Date: Sat, 14 Nov 2026 22:44:10 +0000
Message-ID: <588348.c6885373596@nixpkgs.nixlore.dev>
In-Reply-To: <588348@nixpkgs.nixlore.dev>
References: <588348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588348#issuecomment-6885373596
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 588348`
Commit: [`30d951f933937325a09cec47ec0afadc54907b15`](https://github.com/NixOS/nixpkgs/commit/30d951f933937325a09cec47ec0afadc54907b15) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/30d951f933937325a09cec47ec0afadc54907b15..pull/588348/head))
Merge: [`c1dd6d9d2a93a671004899b16ca37471b8c5f4b1`](https://github.com/NixOS/nixpkgs/commit/c1dd6d9d2a93a671004899b16ca37471b8c5f4b1)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43647890470/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lx1vavci3hg0b43xzx8p2pyn8y0zh8mp-gearlever-3.4.7 \
  /nix/store/z15s3q9bsh886k2fdd8i00mymkkbnri6-dwarfs-0.15.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i8l2llh3qbav79m1s6y8wj7gq6zjrw7r-gearlever-3.4.7 \
  /nix/store/ns6ranrbs4zlf2xsi0whgz6dcrqmzj2v-dwarfs-0.15.10
```
---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- dwarfs
- gearlever

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- dwarfs
- gearlever
