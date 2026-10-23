From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.astropy-healpix: 1.1.3 -> 2.0.1
Date: Fri, 23 Oct 2026 18:40:44 +0000
Message-ID: <545755.c6372176740@nixpkgs.nixlore.dev>
In-Reply-To: <545755@nixpkgs.nixlore.dev>
References: <545755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545755#issuecomment-6372176740
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c11ea10`](https://github.com/Defelo/nixpkgs-review-gha/commit/c11ea10d993c0aab8a71f12b97c35a0c50b771d7))

Command: `nixpkgs-review pr 545755`
Commit: [`2c3fdcee27506eecf89ba0df322ff652e38b05bc`](https://github.com/NixOS/nixpkgs/commit/2c3fdcee27506eecf89ba0df322ff652e38b05bc) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2c3fdcee27506eecf89ba0df322ff652e38b05bc..pull/545755/head))
Merge: [`9160cf283e35f8bec602225861f306875226785d`](https://github.com/NixOS/nixpkgs/commit/9160cf283e35f8bec602225861f306875226785d)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39994438431/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/sxc7wa4gjrrwhi48sqwfl1cf1hhdlgj8-python3.14-spectral-cube-0.7.0-dist \
  /nix/store/yak96cg5siwy2xam2svk3ph0i7gv19zk-python3.13-aplpy-2.2.1-dist \
  /nix/store/jv4nzf6gz6dvk0vck9b9n3s2knakcr21-python3.13-spectral-cube-0.7.0 \
  /nix/store/ldywpnylf8da62dch4sjyzwwlc84qvkh-python3.14-pvextractor-0.4-dist \
  /nix/store/nhdph9jd3hwv0h7rr6vd6rjwydl3424r-python3.14-aplpy-2.2.1-dist \
  /nix/store/p44iph5p043gj7c9da0gc2s90r8szxcn-python3.13-pvextractor-0.4-dist \
  /nix/store/73yc8g5xvrf6pc75nv76bywkl9fz2yp0-python3.14-pvextractor-0.4 \
  /nix/store/2z2nsq33354i0ac0nqx0qc30yhmh656s-python3.13-astropy-healpix-2.0.1 \
  /nix/store/6dysx4j5wyy561v5g26fy5wrlv8pbfvz-python3.13-pvextractor-0.4 \
  /nix/store/vl8x3n5gcj24ny4nigx0ay8lf1fhgw1h-python3.14-reproject-0.21.0-dist \
  /nix/store/jiwhfad6338h3dd6lxzhjxhcqaz1vdrh-python3.14-astropy-healpix-2.0.1-dist \
  /nix/store/q36xsg5ybpv77yfwi6lhhar49idharyx-python3.14-aplpy-2.2.1 \
  /nix/store/rkqaqqp8vkrmbw23kl0hzj6j03k8x4l9-python3.14-spectral-cube-0.7.0 \
  /nix/store/lwamlb9gl0pigigglpgpzgzqfp3z16c2-python3.14-astropy-healpix-2.0.1 \
  /nix/store/6ry71vmmnhqdz6scl80612g1adnn09cl-python3.14-reproject-0.21.0 \
  /nix/store/456gs1jrafnh0k7rq24wh29qllq7vlxd-python3.13-reproject-0.21.0-dist \
  /nix/store/hv780b4zrvim873dwgxd88ag466qfy8f-python3.13-aplpy-2.2.1 \
  /nix/store/vhs9qx47nalvmml0w4gz19gqfg5yr7bb-python3.13-reproject-0.21.0 \
  /nix/store/ar77s0ld0ssbgbnizlyyym3p9lbivksq-python3.13-astropy-healpix-2.0.1-dist \
  /nix/store/bgxz98d7qfqic34zi1vxawwb0j6f2sf8-python3.13-spectral-cube-0.7.0-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/02mz86r9s8k7wkdgiar4hg7j1kjarbng-python3.14-astropy-healpix-2.0.1-dist \
  /nix/store/x2rpj7rhg9a92w7352gary4d5yb1x40j-python3.14-aplpy-2.2.1-dist \
  /nix/store/m3xzzx5rxlh57cgs45gb068crl3fc7mn-python3.14-pvextractor-0.4-dist \
  /nix/store/q49lwvrpiqm3i1bvsflk5v821i261mi1-python3.13-pvextractor-0.4 \
  /nix/store/1qggfkjd40521fqqp3kgjw1pxzdpzdx0-python3.14-reproject-0.21.0 \
  /nix/store/jbix517sbwj9hbvsviwvnvkmc9y0d3fz-python3.13-reproject-0.21.0 \
  /nix/store/pl6dhka99jrjx2j3cfcv3ix73snzhgbp-python3.14-spectral-cube-0.7.0 \
  /nix/store/va1ws3sdihivxrllddh35l6lky9jjnyy-python3.14-pvextractor-0.4 \
  /nix/store/4mhwzzdi34hv175ly0845jgbczg4s4wq-python3.13-aplpy-2.2.1-dist \
  /nix/store/fqdbcyr6d28h820km49w93l89k8ns71s-python3.14-astropy-healpix-2.0.1 \
  /nix/store/332c868bflr3gwxd4kwhc72zz02pvzpm-python3.14-spectral-cube-0.7.0-dist \
  /nix/store/pz20lh32igigmpmv1yhlsjmggli6ap2l-python3.13-pvextractor-0.4-dist \
  /nix/store/lmdyiiiagi8ly927lp7cmkz63bzh17vn-python3.14-aplpy-2.2.1 \
  /nix/store/rqmiw36pzsm9xd9i27csrdk9vcp5686d-python3.13-spectral-cube-0.7.0 \
  /nix/store/1ky5lg4ql1kv65m786ynia4wy9agdzr2-python3.13-spectral-cube-0.7.0-dist \
  /nix/store/ysyy0i96zms7b4n4ddbjnjm615y1mqpn-python3.13-astropy-healpix-2.0.1 \
  /nix/store/9qzwdb1vsj06v763iszmdmipm5yjz3as-python3.13-aplpy-2.2.1 \
  /nix/store/99g2jqx7b5vbxmwj9q28azn29rc9k4v6-python3.13-reproject-0.21.0-dist \
  /nix/store/zi4w0fgmhla00d1srl3z1mkfvc8f4scd-python3.13-astropy-healpix-2.0.1-dist \
  /nix/store/2wwa17692rib9i0wnz629zya2xdrgi1w-python3.14-reproject-0.21.0-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lna5v97dkmhlavpshjhbys8w77cwi92m-python3.13-aplpy-2.2.1 \
  /nix/store/4zlb7p6j7hj6xaxxs76jilmcg02rhlr1-python3.13-reproject-0.21.0 \
  /nix/store/5982pzinjq4xldw3danski8zhfglhyjn-python3.13-aplpy-2.2.1-dist \
  /nix/store/sm6qc7b6050jnc5qh87akh5jaldvsd6q-python3.14-astropy-healpix-2.0.1-dist \
  /nix/store/a24544idd41dq7krczsk62p12md4cvqv-python3.14-astropy-healpix-2.0.1 \
  /nix/store/i9qy9ki2fgzpsf7aa31fygszjxjn4rb7-python3.14-reproject-0.21.0 \
  /nix/store/h2djz23jdslqmhpy96aidih52r8j2c2k-python3.13-astropy-healpix-2.0.1-dist \
  /nix/store/742vv9aiy3v8fljgljyvvqklpikn1z8a-python3.14-aplpy-2.2.1 \
  /nix/store/xc1izhj2nzkc4a8nam4g67xm9khzcgcz-python3.14-spectral-cube-0.7.0-dist \
  /nix/store/9s3wzq3v9qf0qqcsy9kx1as4kiz3pilh-python3.14-spectral-cube-0.7.0 \
  /nix/store/lc0dr7rz1yg78piaxb1rcxfsp3q3g7vm-python3.13-astropy-healpix-2.0.1 \
  /nix/store/46mqlanah5p6z7l0cw3cjgcbzpw3mqlc-python3.13-spectral-cube-0.7.0 \
  /nix/store/yx4db42ai06hdnrrim76pzpb19cnhqab-python3.13-reproject-0.21.0-dist \
  /nix/store/s76nirx8cwmb0p26vij95bxckim5sh7w-python3.13-spectral-cube-0.7.0-dist \
  /nix/store/722k8qxd1bdhb413zkqjyzhpf3ni25i7-python3.14-reproject-0.21.0-dist \
  /nix/store/ld92ggq2wiawby33a1g61yihc2chv1hs-python3.14-aplpy-2.2.1-dist
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.sunpy
- python314Packages.sunpy

  :white_check_mark: 10 packages built:

- python313Packages.astropy-healpix
- python313Packages.reproject
- python313Packages.aplpy
- python313Packages.spectral-cube
- python313Packages.pvextractor
- python314Packages.astropy-healpix
- python314Packages.reproject
- python314Packages.aplpy
- python314Packages.spectral-cube
- python314Packages.pvextractor

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.sunpy
- python314Packages.sunpy

  :white_check_mark: 10 packages built:

- python313Packages.astropy-healpix
- python313Packages.reproject
- python313Packages.aplpy
- python313Packages.spectral-cube
- python313Packages.pvextractor
- python314Packages.astropy-healpix
- python314Packages.reproject
- python314Packages.aplpy
- python314Packages.spectral-cube
- python314Packages.pvextractor

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python313Packages.pvextractor
- python313Packages.sunpy
- python314Packages.pvextractor
- python314Packages.sunpy

  :white_check_mark: 8 packages built:

- python313Packages.aplpy
- python313Packages.astropy-healpix
- python313Packages.reproject
- python313Packages.spectral-cube
- python314Packages.aplpy
- python314Packages.astropy-healpix
- python314Packages.reproject
- python314Packages.spectral-cube
