From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libfprint-tod: 1.94.9+tod1 -> 1.94.10
Date: Fri, 30 Oct 2026 19:19:04 +0000
Message-ID: <491579.c6531560043@nixpkgs.nixlore.dev>
In-Reply-To: <491579@nixpkgs.nixlore.dev>
References: <491579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491579#issuecomment-6531560043
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 491579 --eval local`
Commit: [`870650ae08bb88f56e5a201316f304da0127a9f4`](https://github.com/NixOS/nixpkgs/commit/870650ae08bb88f56e5a201316f304da0127a9f4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/870650ae08bb88f56e5a201316f304da0127a9f4..pull/491579/head))
Merge: [`e92390d706d360828a8b630d69d88bfd9d8a77fc`](https://github.com/NixOS/nixpkgs/commit/e92390d706d360828a8b630d69d88bfd9d8a77fc)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41112267050/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/27xg4gzxifi4f1x6pjbzafyr2b5dds29-libfprint-tod-1.94.10-devdoc \
  /nix/store/vhlqz5pd78x5srvph0v1a2x7j11p8hpp-fprintd-tod-1.90.9 \
  /nix/store/z1iwldb02mgrwb2bcn4g3x24x6390xgg-fprintd-tod-1.90.9-devdoc \
  /nix/store/3psal1bfy0zjrmxm8rygzrh3pmwfahxl-libfprint-2-tod1-goodix-0.0.6 \
  /nix/store/gh1d04mwp9jv1j24biajcaq3i94i2r7s-libfprint-2-tod1-goodix-550a-0.0.9 \
  /nix/store/ns8jfk443gl2s1in4slykw29bxlz4nk3-libfprint-tod-1.94.10
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nj6hs2pvx5xlfv62y53c9h130fgm365v-fprintd-tod-1.90.9 \
  /nix/store/hwif60r7zdbzbnydflzldg5d7w5cklzr-fprintd-tod-1.90.9-devdoc \
  /nix/store/r43z3bk3ccblg6gg9d5d0cbimh0qbmbs-libfprint-2-tod1-goodix-0.0.6 \
  /nix/store/rayry6zx348fjxyzzscf7zhny4h2bzfl-libfprint-tod-1.94.10-devdoc \
  /nix/store/34pqq65my9kjdgba5wii8wssk31sgp9p-libfprint-2-tod1-goodix-550a-0.0.9 \
  /nix/store/2a530zxa65k7b9mdrm2y815rjj1s833q-libfprint-tod-1.94.10
```
---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- libfprint-2-tod1-vfs0090

  :x: 3 packages failed to build:

- libfprint-2-tod1-broadcom-cv3plus
- libfprint-2-tod1-elan
- libfprint-2-tod1-broadcom

  :white_check_mark: 4 packages built:

- libfprint-2-tod1-goodix
- libfprint-2-tod1-goodix-550a
- libfprint-tod
- fprintd-tod

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- libfprint-2-tod1-vfs0090

  :white_check_mark: 4 packages built:

- libfprint-2-tod1-goodix-550a
- libfprint-tod
- libfprint-2-tod1-goodix
- fprintd-tod
