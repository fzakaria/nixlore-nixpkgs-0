From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xpraWithNvenc: 6.5.5 -> 6.5.6
Date: Sat, 07 Nov 2026 07:15:17 +0000
Message-ID: <584130.c6703803578@nixpkgs.nixlore.dev>
In-Reply-To: <584130@nixpkgs.nixlore.dev>
References: <584130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584130#issuecomment-6703803578
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584130`
Commit: [`cc0a54ba12cc5a97842cdc89da626003c4950a52`](https://github.com/NixOS/nixpkgs/commit/cc0a54ba12cc5a97842cdc89da626003c4950a52) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cc0a54ba12cc5a97842cdc89da626003c4950a52..pull/584130/head))
Merge: [`4d5550d9cbaa7c577c2f52c4e722d1ba354a31dc`](https://github.com/NixOS/nixpkgs/commit/4d5550d9cbaa7c577c2f52c4e722d1ba354a31dc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42349609197/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/s7adnqfawqh7igfzbmy0cqvbk18j3h6i-xpra-6.5.6-dist \
  /nix/store/zk7c55fv7nx510n2y3pp5001bp0l889v-xpra-6.5.6-dist \
  /nix/store/qlqjbdj1ssrd8pck31yrzv6a86avm29v-x11docker-7.8.0 \
  /nix/store/39qs9r2ay8yx0isqc9rdq4d6ng1pyv3i-xpra-6.5.6 \
  /nix/store/w4xkm20kvrclmkz5fzngwhjyb5kw5r2q-xpra-6.5.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/kw79w12d4w00ch5rld55yir5nas1ylwp-xpra-6.5.6 \
  /nix/store/9kza19ygi57nswfp03wackqsh6pscihs-x11docker-7.8.0 \
  /nix/store/d15xd9jh8qq4ik6dp1c78n731wsq6x9w-xpra-6.5.6 \
  /nix/store/4rpyf5lppql55ncc986kqhzxywx308gd-xpra-6.5.6-dist \
  /nix/store/4akzbvqnbjhp5csxnz897d6879w644yq-xpra-6.5.6-dist
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- xpra
- x11docker
- xpraWithNvenc

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- xpra
- x11docker
- xpraWithNvenc
