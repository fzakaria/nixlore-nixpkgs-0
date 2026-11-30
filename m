From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libretro.vice-x128: 0-unstable-2026-11-09 -> 0-unstable-2026-11-28
Date: Mon, 30 Nov 2026 20:52:34 +0000
Message-ID: <595674.c7291592686@nixpkgs.nixlore.dev>
In-Reply-To: <595674@nixpkgs.nixlore.dev>
References: <595674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595674#issuecomment-7291592686
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 595674`
Commit: [`4dd29f83910838c3e9090a6cb9aff96f66ff7d1e`](https://github.com/NixOS/nixpkgs/commit/4dd29f83910838c3e9090a6cb9aff96f66ff7d1e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4dd29f83910838c3e9090a6cb9aff96f66ff7d1e..pull/595674/head))
Merge: [`6e83c54565b0971e7c24d6242edbc096ef975f19`](https://github.com/NixOS/nixpkgs/commit/6e83c54565b0971e7c24d6242edbc096ef975f19)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46497876129/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/40s3gf31r18s1iys8n73kp8chzh37m42-libretro-vice-x64sc-0-unstable-2026-11-28 \
  /nix/store/3wsq0sfarrcvkw1skjxdbvqz5n8q1gwn-libretro-vice-x64dtv-0-unstable-2026-11-28 \
  /nix/store/zar4py3ifd86x3jbqy5pk7gv38l9jvc3-retroarch-with-cores-1.22.2 \
  /nix/store/3xsij15b09bnw3kdlh9dp72y79yg9d5w-libretro-vice-x128-0-unstable-2026-11-28 \
  /nix/store/32bzgs8wb89vq65wh7hkibfmv7l6z0qy-retroarch-with-cores-1.22.2 \
  /nix/store/5drrm98y4319pcxlj57warjnbb61a5yy-libretro-vice-xplus4-0-unstable-2026-11-28 \
  /nix/store/l42q6n19aadq2br4y50d5sqd1ymymlki-libretro-vice-xcbm5x0-0-unstable-2026-11-28 \
  /nix/store/9rkn1rfjf9722i4yhic7psfrzhpvg0j6-libretro-vice-x64-0-unstable-2026-11-28 \
  /nix/store/kdzf5d74cjkjv2g1k817gv3gz0hdsajs-libretro-vice-xcbm2-0-unstable-2026-11-28 \
  /nix/store/hv5ijgbfzpw2fmx0xsykjfl7jxsjyg16-libretro-vice-xpet-0-unstable-2026-11-28 \
  /nix/store/q8lbik6j4vqq0xghvrxz401b60z0n8mm-libretro-vice-xvic-0-unstable-2026-11-28 \
  /nix/store/1crbz8jdyl1rapxzgnjivpwj0ys0n5c9-libretro-vice-xscpu64-0-unstable-2026-11-28
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/68nvxriz5mka0qrny2ks4lhx9w3p857j-libretro-vice-xcbm2-0-unstable-2026-11-28 \
  /nix/store/8gsrpanv2as3m2yja9mbwrs0w6jj0kz8-libretro-vice-xscpu64-0-unstable-2026-11-28 \
  /nix/store/599pc5x1rqkbjydllaic5rk5z5xbg0d1-libretro-vice-x64sc-0-unstable-2026-11-28 \
  /nix/store/3ddzmz7l1aymhw327684plnplv6jcjf7-libretro-vice-x64-0-unstable-2026-11-28 \
  /nix/store/vqk9sj9ng3dd1g9ss2xhv37a87hqb5m1-retroarch-with-cores-1.22.2 \
  /nix/store/2g31b1zaiccbs9a0jmjrnr029jy3agjb-libretro-vice-xvic-0-unstable-2026-11-28 \
  /nix/store/8ds13spbgklp9qvgnajv97cyzy0qa1aa-libretro-vice-xpet-0-unstable-2026-11-28 \
  /nix/store/b90kgd8j5myaalg70fk25iddraszjs5v-libretro-vice-xplus4-0-unstable-2026-11-28 \
  /nix/store/l45lfz461vxwjfddk91p45zsnhiyfysp-retroarch-with-cores-1.22.2 \
  /nix/store/x0ygn0z8syk348r99xbr0jk0djyvbqv3-libretro-vice-x64dtv-0-unstable-2026-11-28 \
  /nix/store/grx2xcfcy6f2zgdxzq1nyjzsnfpcf6zv-libretro-vice-xcbm5x0-0-unstable-2026-11-28 \
  /nix/store/fk6p8h0a45dhpx9ynrk5nds6gcydks0f-libretro-vice-x128-0-unstable-2026-11-28
```
---
### `x86_64-linux`

  :white_check_mark: 12 packages built:

- libretro.vice-x64
- libretro.vice-x128
- libretro.vice-xcbm2
- libretro.vice-xcbm5x0
- libretro.vice-xpet
- libretro.vice-xplus4
- libretro.vice-xscpu64
- libretro.vice-xvic
- libretro.vice-x64dtv
- libretro.vice-x64sc
- retroarch-free
- retroarch-full

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- libretro.vice-x64
- libretro.vice-x64sc
- libretro.vice-xcbm2
- libretro.vice-xcbm5x0
- libretro.vice-xpet
- libretro.vice-xplus4
- libretro.vice-xscpu64
- libretro.vice-xvic
- libretro.vice-x64dtv
- libretro.vice-x128
- retroarch-free
- retroarch-full
