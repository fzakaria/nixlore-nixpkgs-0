From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rjsmin: 1.2.5 -> 1.3.0
Date: Sun, 25 Oct 2026 06:43:21 +0000
Message-ID: <575834.c6394506830@nixpkgs.nixlore.dev>
In-Reply-To: <575834@nixpkgs.nixlore.dev>
References: <575834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575834#issuecomment-6394506830
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 575834`
Commit: [`5b2f28229400855870616167690184eacfba8046`](https://github.com/NixOS/nixpkgs/commit/5b2f28229400855870616167690184eacfba8046) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/5b2f28229400855870616167690184eacfba8046..pull/575834/head))
Merge: [`38392989c88dd472fe71bbc06d2fbf7793bb0aba`](https://github.com/NixOS/nixpkgs/commit/38392989c88dd472fe71bbc06d2fbf7793bb0aba)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/40169342120/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d1na16mnggx2hy5xmxlmln7xjczwcadf-umap-3.8.1-dist \
  /nix/store/x3lzmwgjdgs810m3sgc49l9lgcnhjarp-powerdns-admin-2026.08.1 \
  /nix/store/xgklz70q3qwwa9zmi1764bn9bfd7fpdv-python3.14-hyperkitty-1.3.12 \
  /nix/store/bbrxi73iijq2rsk0nf6lmwsnkp9vjap9-python3.13-django-compressor-4.6 \
  /nix/store/gxn4xln040r6x7p4ix111a2wj3y4cdla-python3.13-django-libsass-0.9-dist \
  /nix/store/b1kjccvcpypa2irfq5r48zhgq3b822dg-odoo-18.0.20260420-dist \
  /nix/store/bnpsxvslmnrcf5a0hy9i0v4dmwda6147-healthchecks-4.4 \
  /nix/store/jcjxxbrcayf5wyryfkkx9kgjshygpzm7-python3.14-django-libsass-0.9 \
  /nix/store/fk0rz3rf6hic1khvfhhx9lyndqdsx4bw-umap-3.8.1 \
  /nix/store/i2hxjkk0vywxrnj5gvhm6zcdmrk1jf25-python3.13-django-compressor-4.6-dist \
  /nix/store/4ibd11az1disw80snla3421srr2fsiyv-python3.13-rjsmin-1.3.0 \
  /nix/store/gqshza2riyx7p1wrpfnw2vx42zkmw6p4-python3.14-rjsmin-1.3.0-dist \
  /nix/store/yblm2py737k2l8zd8z06l6975gaa3mr1-pretix-2026.8.0 \
  /nix/store/hsazjkihw5kd3y9mh57x9f4b7xrkvqvp-devtoolbox-1.3.0 \
  /nix/store/f23ryvxqkjp6jdsrsqzdgdn1b67jnf16-python3.14-rjsmin-1.3.0 \
  /nix/store/dw7wsyb43q071mp50ya47ia6vf4azaa1-python3.14-mailman_web-0.0.9-dist \
  /nix/store/xm1cxs2plynbsqsx1k9ccxwm554dknc4-python3.13-django-libsass-0.9 \
  /nix/store/64xm0wwavhk5w3b0hj741nw2javxsz86-python3.14-django-compressor-4.6-dist \
  /nix/store/dpamgbpiypgswqwz79yad3cn87r4hygn-odoo-18.0.20260420 \
  /nix/store/6ik8lkg9amy7mjvsf9md10gfkzkwshjq-python3.14-django-compressor-4.6 \
  /nix/store/n51mxixmhfrg539jb3pgk705izgm9r13-python3.13-rjsmin-1.3.0-dist \
  /nix/store/57q19md7wgh82g8l0n0q91lbrzyfqp5q-python3.14-hyperkitty-1.3.12-dist \
  /nix/store/ncav3vfpnqjdrx82jsj1alginn4kl1sn-python3.14-django-libsass-0.9-dist \
  /nix/store/kw7xwg1dsc2vclkdbalaj846p0afrn9v-python3.14-mailman_web-0.0.9 \
  /nix/store/m2m6vxp4vwb3ayh330lciihk429czm2n-pretix-2026.8.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/p850y0kb8inj6yy60njyhh57k7x874yc-python3.13-django-compressor-4.6 \
  /nix/store/gvpis5gfidfv3km4p4qdwl7jgflhd7fn-python3.14-django-compressor-4.6 \
  /nix/store/mdy54vncdwic3s36rdirq4cr6vznyfxr-powerdns-admin-2026.08.1 \
  /nix/store/gw4wpi3jjsbl7hncg450a9r39lw4nvr4-devtoolbox-1.3.0 \
  /nix/store/8dgxyfwp22zrhz7qw8g21vz8k8sx5yw0-python3.14-django-libsass-0.9-dist \
  /nix/store/vjpfx6xl56sax7crkbar729z8wsf8d8g-python3.13-django-libsass-0.9-dist \
  /nix/store/krdxlblw274iy6lxais195p8sxdc9qqz-umap-3.8.1-dist \
  /nix/store/viwf723mix165gfib35sxnvh217d0mj1-umap-3.8.1 \
  /nix/store/0wjy69c8sqnzv4k5axkwdnsbvjyxzd2p-python3.13-rjsmin-1.3.0-dist \
  /nix/store/4igp9c2ap7qiz11jizcvincymccz4sf0-odoo-18.0.20260420-dist \
  /nix/store/w5lf6frs9avj99qjjpmigsnc8zm543qr-python3.14-django-compressor-4.6-dist \
  /nix/store/bs3dzxn2q1b2iwc8lfm4gcj2zyl43zfv-python3.14-django-libsass-0.9 \
  /nix/store/2sqxr6hjfl5pxnp2kzcz6z7fxy39426j-pretix-2026.8.0-dist \
  /nix/store/ykgnpimvfpl54784fjkw3bv9v2wj3bpf-python3.13-django-libsass-0.9 \
  /nix/store/xws4h73dwyxwf78zbq7x62r5sqz05x33-pretix-2026.8.0 \
  /nix/store/mdkz7jj6yjc86sc16izn8q9229z1i0c4-healthchecks-4.4 \
  /nix/store/8p26f1d2c937cscjzi3asw37rfb6s84c-python3.13-django-compressor-4.6-dist \
  /nix/store/1dnhbll00n31lsf6b0zbj20jsyid8kxy-python3.14-rjsmin-1.3.0 \
  /nix/store/34r3srvch2hd61dpd7bincs2vxfyqs0x-python3.13-rjsmin-1.3.0 \
  /nix/store/9kwszip1rql014527wymqrlnsy3v435r-odoo-18.0.20260420 \
  /nix/store/qavy7scqrrcmdx9cyhir6ix7av3rvwx2-python3.14-rjsmin-1.3.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/qk5i0mkfsl0ygnl54xfkv5y3dpbphddw-python3.14-django-compressor-4.6 \
  /nix/store/0fj6y6prw0p15v1c779sjlhcnsw1dz28-python3.13-django-libsass-0.9-dist \
  /nix/store/wmysznpmkm8ap2myllc3iwy3z5kxhsxg-python3.13-rjsmin-1.3.0 \
  /nix/store/rngv649nhmqk2n0mp4mpvhnsk0dcs3sz-python3.13-django-compressor-4.6-dist \
  /nix/store/q3kjgdlcaz4z7djz0knrgsp51367bzli-python3.14-rjsmin-1.3.0 \
  /nix/store/2fd007s30dck1vrzfkzcb4llrmh62z8d-python3.13-django-compressor-4.6 \
  /nix/store/k6hihx1brzbardz29bdlsb0kwv3318fx-python3.14-django-libsass-0.9-dist \
  /nix/store/x7fhs1p1wynsiyv5lgmnq52dr40hjajg-python3.14-django-compressor-4.6-dist \
  /nix/store/fkrifiq28p41r4b22qb2v8a4wbl6bx8k-python3.13-rjsmin-1.3.0-dist \
  /nix/store/1b14lfq275kqcnc03xmpky0ppndy6bpy-healthchecks-4.4 \
  /nix/store/il8aw2qmj14khhnq9f3fylbb2d35la2j-python3.14-rjsmin-1.3.0-dist \
  /nix/store/6bsvf2fc37f4jyg0sprd0azxlgg83vdl-python3.13-django-libsass-0.9 \
  /nix/store/c5a55rrihrg66mxg7s34zl3gr8a8bjim-python3.14-django-libsass-0.9
```
---
### `x86_64-linux`

  :x: 1 package failed to build:

- odoo19

  :white_check_mark: 14 packages built:

- healthchecks
- mailmanPackages.hyperkitty
- mailman-web (mailmanPackages.web)
- devtoolbox
- powerdns-admin
- odoo18
- python313Packages.django-compressor
- python313Packages.rjsmin
- python313Packages.django-libsass
- python314Packages.django-compressor
- python314Packages.rjsmin
- python314Packages.django-libsass
- pretix
- umap

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- mailmanPackages.hyperkitty
- mailman-web (mailmanPackages.web)
- odoo19

  :white_check_mark: 12 packages built:

- healthchecks
- odoo18
- devtoolbox
- powerdns-admin
- python313Packages.django-compressor
- python313Packages.rjsmin
- python313Packages.django-libsass
- python314Packages.django-libsass
- python314Packages.rjsmin
- python314Packages.django-compressor
- pretix
- umap

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- powerdns-admin

  :white_check_mark: 7 packages built:

- healthchecks
- python313Packages.django-compressor
- python313Packages.django-libsass
- python313Packages.rjsmin
- python314Packages.django-compressor
- python314Packages.django-libsass
- python314Packages.rjsmin
