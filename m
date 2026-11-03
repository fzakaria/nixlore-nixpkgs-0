From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp: 3.2.6 -> 3.2.8
Date: Tue, 03 Nov 2026 04:09:34 +0000
Message-ID: <582505.c6595220539@nixpkgs.nixlore.dev>
In-Reply-To: <582505@nixpkgs.nixlore.dev>
References: <582505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582505#issuecomment-6595220539
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582505`
Commit: [`0eea652611a370b3d09823d7ce481c6bd4b13597`](https://github.com/NixOS/nixpkgs/commit/0eea652611a370b3d09823d7ce481c6bd4b13597) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0eea652611a370b3d09823d7ce481c6bd4b13597..pull/582505/head))
Merge: [`b284483566ee95576f8b3bf5cdf8af07084e5ee7`](https://github.com/NixOS/nixpkgs/commit/b284483566ee95576f8b3bf5cdf8af07084e5ee7)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41575040066/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/w84d4pair278227frys5h9fbdipqafzb-xapp-thumbnailers-1.2.10 \
  /nix/store/6hyvyymxkyr0fd7n6bb1hb6pvcc1x5bm-gimp-plugin-resynthesizer-3.0 \
  /nix/store/8qci7snkcjhljd5w55qc4hkikc2n7fcs-gimp-3.2.8-man \
  /nix/store/dlhakiqav254jri5jnz6slpjfar6lr7f-gimp-with-plugins-3.2.8 \
  /nix/store/apm9942lghy12vbxxv7cd3wjqwnjfr85-gimp-3.2.8-devdoc \
  /nix/store/d0n3kzl13bgqc0vvbx1zqj9gv1djf42f-gimp-3.2.8 \
  /nix/store/mh9b4rn1zwxv04rkmb03rmsklha87as7-gmic-qt-gimp-3.5.0 \
  /nix/store/baivqnv6m3mx40lhlflk2jw82vjxs893-gimp-plugin-Lightning-0-unstable-2017-08-25 \
  /nix/store/8qci7snkcjhljd5w55qc4hkikc2n7fcs-gimp-3.2.8-man \
  /nix/store/d4p8gy11rl6vvwib7f9xblk25nh145fq-gimp-3.2.8-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l29bi30pbmfzhb22kb6fvcwgbjgjrdym-gimp-3.2.8-dev \
  /nix/store/k6mfbw13cza1is813sir0smqghypc2j2-gimp-3.2.8 \
  /nix/store/68j8q6f8j0sk76lnv51vw1mlq57l40px-gimp-with-plugins-3.2.8 \
  /nix/store/fz26qqczi2kajc1m6f8w6y2k93f82gy0-gimp-3.2.8-devdoc \
  /nix/store/f7blybm70500kc2rin4f8b9c6rbhglr8-gimp-3.2.8-man \
  /nix/store/1lfs6m8dac7l9r2l32x6kcvv05ig9nla-gmic-qt-gimp-3.5.0 \
  /nix/store/dsfixq3iqki4pqc4lym4jp61b0ajvv9k-xapp-thumbnailers-1.2.10 \
  /nix/store/z9dafbij5cmiss2xsz0kgsczk7qms1p2-gimp-plugin-Lightning-0-unstable-2017-08-25 \
  /nix/store/f7blybm70500kc2rin4f8b9c6rbhglr8-gimp-3.2.8-man \
  /nix/store/jxw7z64ibdwlsy8z3jdv9rx72chh8bsa-gimp-plugin-resynthesizer-3.0
```
---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- gimp (gimpPlugins.gimp)
- gimpPlugins.lightning
- gimpPlugins.resynthesizer
- gimpPlugins.gmic
- gimp-with-plugins
- xapp-thumbnailers

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- gimp (gimpPlugins.gimp)
- gimpPlugins.lightning
- gimpPlugins.resynthesizer
- gimpPlugins.gmic
- gimp-with-plugins
- xapp-thumbnailers
