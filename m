From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.gearcoleco: 1.7.6 -> 1.8.0
Date: Mon, 16 Nov 2026 22:14:04 +0000
Message-ID: <589064.c6930979693@nixpkgs.nixlore.dev>
In-Reply-To: <589064@nixpkgs.nixlore.dev>
References: <589064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589064#issuecomment-6930979693
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 589064`
Commit: [`af808a85c6f9bf9051bc25286b3eb5612c201696`](https://github.com/NixOS/nixpkgs/commit/af808a85c6f9bf9051bc25286b3eb5612c201696) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/af808a85c6f9bf9051bc25286b3eb5612c201696..pull/589064/head))
Merge: [`2b11ebe9a66903f9c0b9b408ce2f5bf698741538`](https://github.com/NixOS/nixpkgs/commit/2b11ebe9a66903f9c0b9b408ce2f5bf698741538)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43957221298/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/plksdsfvl878zmpckra273n6wckf73hx-retroarch-with-cores-1.22.2 \
  /nix/store/wzlj8b17wyj6pamh25lxyz7zqxrzflq0-retroarch-with-cores-1.22.2 \
  /nix/store/m4bimbcmsp2qii2qaq9rlkhkxb324gy7-libretro-gearcoleco-1.8.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xdbdkyljv6b1z1hrrgrnjqnlfxjvxyjn-libretro-gearcoleco-1.8.0 \
  /nix/store/l21bbhwlnvwjnbmjmy4gq56568b6b3br-retroarch-with-cores-1.22.2 \
  /nix/store/k82wfdryarxrsx6wz2905x2xj68cs2rp-retroarch-with-cores-1.22.2
```
---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libretro.gearcoleco
- retroarch-full
- retroarch-free

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libretro.gearcoleco
- retroarch-free
- retroarch-full
