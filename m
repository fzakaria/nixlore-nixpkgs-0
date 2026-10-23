From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] babl: 0.1.126 -> 0.1.128
Date: Fri, 23 Oct 2026 13:08:58 +0000
Message-ID: <550357.c6365621969@nixpkgs.nixlore.dev>
In-Reply-To: <550357@nixpkgs.nixlore.dev>
References: <550357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550357#issuecomment-6365621969
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 550357`
Commit: [`06779c063ce43b22c34e70a9660a669e07834b1d`](https://github.com/NixOS/nixpkgs/commit/06779c063ce43b22c34e70a9660a669e07834b1d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/06779c063ce43b22c34e70a9660a669e07834b1d..pull/550357/head))
Merge: [`c8bf7b4b654eda273f7a2b27b03499a9e2c97159`](https://github.com/NixOS/nixpkgs/commit/c8bf7b4b654eda273f7a2b27b03499a9e2c97159)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39956304510/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qm603d0489dv3yiywnvd2prb0kz13a0y-gimp-plugin-Lightning-0-unstable-2017-08-25 \
  /nix/store/6aqj7dy5l79w905b9a6r3ybdkm196sj1-gmic-qt-gimp-3.5.0 \
  /nix/store/dxs8h4lvxw9wby49i6h0yvxg0x9iwqpi-gimp-3.2.6-man \
  /nix/store/g9g9psgngn81ii0idr82vhmxj2bnrm0x-babl-0.1.128 \
  /nix/store/sc7rdsppg4zn0gqnv5s3kc21k4q6i9p4-gegl-0.4.70 \
  /nix/store/xglzyzqibwsvqb7jgsgp5hw2anrsrfd6-gegl-0.4.70-devdoc \
  /nix/store/81lqvh5wx0p3rr6l5lpdzq64rnpzak2b-babl-0.1.128-dev \
  /nix/store/hdlzg2mjiqd0jl90n31bl2xx725hm7r3-gimp-3.2.6-devdoc \
  /nix/store/25li0vicpc9vcshhdyk5jb8wmw08lax6-gimp-plugin-resynthesizer-3.0 \
  /nix/store/dxs8h4lvxw9wby49i6h0yvxg0x9iwqpi-gimp-3.2.6-man \
  /nix/store/x01gsapzd13rddjb12jpvv8z5f75gll1-gimp-with-plugins-3.2.6 \
  /nix/store/9vgzj4sk6252drq3dkiknl78p6f5kiqq-gimp-3.2.6-dev \
  /nix/store/2jwfzdcrijlz73hlnm1v88yxfd8wx421-babl-0.1.128-devdoc \
  /nix/store/l9sblznfn0mxchjy98p8bksi7gvw0a7d-xapp-thumbnailers-1.2.10 \
  /nix/store/ax0mlrz3alxr3rk8sncp0q3knq66yq24-gimp-3.2.6 \
  /nix/store/q99n12jcw43rhij59xyhaiv531pzws1p-gegl-0.4.70-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/xbd4mvhaf75r392cnlbzv0nf1402airs-babl-0.1.128 \
  /nix/store/63qp3jk88yzwzvgrrd4fi21mph36jffy-gegl-0.4.70 \
  /nix/store/8av1g50820gq609rlnj4ghi6xiaqlna5-babl-0.1.128-dev \
  /nix/store/nmix7krjfgl1y0w5s194b1spwd9yqa1p-gimp-3.2.6-devdoc \
  /nix/store/drlc663npbzmg0ydznfmk6kamwvwy096-gegl-0.4.70-devdoc \
  /nix/store/0bbv1wr4jyc0ap2aq3h193sh51ja6h35-babl-0.1.128-devdoc \
  /nix/store/afq0chks61prrgl6xly8l2n6hy27ni8g-gimp-3.2.6-man \
  /nix/store/z642n5ngg0g8l6av1bndrl3fic3lk066-gmic-qt-gimp-3.5.0 \
  /nix/store/q4q3v8ig5craih0n8sbsamf7hc8h0mh1-gimp-3.2.6 \
  /nix/store/g8wx6qjhcz5s8z3i19wv6mjqqvdnwq6f-xapp-thumbnailers-1.2.10 \
  /nix/store/wqma7k3nn7d8v51pi9wizslp491wnxrs-gimp-plugin-resynthesizer-3.0 \
  /nix/store/v9scazi8i5fw08qfjrzhwng0mv4iw8ay-gimp-with-plugins-3.2.6 \
  /nix/store/hld3pmz4xaykyr9mbjmf41zpjjyxbj5h-gimp-3.2.6-dev \
  /nix/store/afq0chks61prrgl6xly8l2n6hy27ni8g-gimp-3.2.6-man \
  /nix/store/rj42nx3i0gr20572z91igcni5ky0my71-gegl-0.4.70-dev \
  /nix/store/y5q9jc2api7d8ssyp6dnj8mzspg3vkis-gimp-plugin-Lightning-0-unstable-2017-08-25
```
---
### `x86_64-linux`

  :fast_forward: 16 packages present in ofBorgs evaluation, but not found in the checkout:

- ctx
- gimp2
- gimp2-with-plugins
- gimp2Plugins.bimp
- gimp2Plugins.farbfeld
- gimp2Plugins.fourier
- gimp2Plugins.gimp
- gimp2Plugins.gimplensfun
- gimp2Plugins.gmic
- gimp2Plugins.lightning
- gimp2Plugins.lqrPlugin
- gimp2Plugins.texturize
- gimp2Plugins.waveletSharpen
- gnome-photos
- tests.config-nix-unit
- toppler

  :white_check_mark: 8 packages built:

- babl
- gegl
- gimp (gimpPlugins.gimp)
- gimpPlugins.lightning
- gimpPlugins.resynthesizer
- gimpPlugins.gmic
- gimp-with-plugins
- xapp-thumbnailers

---
### `aarch64-linux`

  :fast_forward: 16 packages present in ofBorgs evaluation, but not found in the checkout:

- ctx
- gimp2
- gimp2-with-plugins
- gimp2Plugins.bimp
- gimp2Plugins.farbfeld
- gimp2Plugins.fourier
- gimp2Plugins.gimp
- gimp2Plugins.gimplensfun
- gimp2Plugins.gmic
- gimp2Plugins.lightning
- gimp2Plugins.lqrPlugin
- gimp2Plugins.texturize
- gimp2Plugins.waveletSharpen
- gnome-photos
- tests.config-nix-unit
- toppler

  :white_check_mark: 8 packages built:

- babl
- gegl
- gimp (gimpPlugins.gimp)
- gimpPlugins.lightning
- gimpPlugins.resynthesizer
- gimpPlugins.gmic
- gimp-with-plugins
- xapp-thumbnailers

---
### `aarch64-darwin` (sandbox = true)

  :fast_forward: 13 packages present in ofBorgs evaluation, but not found in the checkout:

- gimp2
- gimp2-with-plugins
- gimp2Plugins.bimp
- gimp2Plugins.farbfeld
- gimp2Plugins.fourier
- gimp2Plugins.gimp
- gimp2Plugins.gimplensfun
- gimp2Plugins.gmic
- gimp2Plugins.lightning
- gimp2Plugins.lqrPlugin
- gimp2Plugins.texturize
- gimp2Plugins.waveletSharpen
- tests.config-nix-unit

  :x: 2 packages failed to build:

- babl
- gegl
