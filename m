From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.traits: 7.1.0 -> 7.3.0
Date: Thu, 22 Oct 2026 07:09:00 +0000
Message-ID: <568985.c6334945841@nixpkgs.nixlore.dev>
In-Reply-To: <568985@nixpkgs.nixlore.dev>
References: <568985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568985#issuecomment-6334945841
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`93f858e`](https://github.com/Defelo/nixpkgs-review-gha/commit/93f858e2278ab923d9f715ea7bca9cd2f5ec0cac))

Command: `nixpkgs-review pr 568985`
Commit: [`8382f9ae355e9387908c187795e014f3a09178d4`](https://github.com/NixOS/nixpkgs/commit/8382f9ae355e9387908c187795e014f3a09178d4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8382f9ae355e9387908c187795e014f3a09178d4..pull/568985/head))
Merge: [`4a1373210fba765d1d394c50194a6ba68a7d9987`](https://github.com/NixOS/nixpkgs/commit/4a1373210fba765d1d394c50194a6ba68a7d9987)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39629994452/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/1bg6v4256byv68dsj05f30vz0m76kbrp-python3.13-pyface-8.0.0 \
  /nix/store/z7naywmyb7yl92ikdhylvz1vmfl3bijf-python3.14-niworkflows-1.14.4 \
  /nix/store/i463z03cabi3vpzb0y5i3h6ssscy1anj-python3.14-traitsui-8.0.0 \
  /nix/store/4bl5shybdmk02h3dc7xh57a1qrgf8w6h-python3.14-pyface-8.0.0-dist \
  /nix/store/lylgd6vrxa2fp6afrgg658x1rbidgdgl-python3.14-traits-7.2.0 \
  /nix/store/dvpmngnd31kg6s9lg5l55h4m96d12w4x-python3.13-heudiconv-1.5.1-dist \
  /nix/store/k3kfsx2x51fd4f2jjasxm8gqrraw1gir-python3.13-pyface-8.0.0-dist \
  /nix/store/7jhwiwnfqzaxyqqg31xs8lqc9l0s4gcb-python3.14-apptools-5.3.1 \
  /nix/store/nmlpz7qin4n8c7fz5f4yz7qxmzrb14xy-python3.13-traits-7.2.0 \
  /nix/store/2gmmsyfr5akyjkk713f795g3bc9yd5j8-python3.13-traitsui-8.0.0 \
  /nix/store/iaqkcq22bssdfpbvfs16s3k1sb3nld79-python3.13-traitsui-8.0.0-dist \
  /nix/store/901vwmrs8xf4b9y66m0yzw03w80qj4kp-python3.14-apptools-5.3.1-dist \
  /nix/store/wyha9q8a9cgjjk270j2i48mj8m3n56kh-python3.14-heudiconv-1.5.1-dist \
  /nix/store/fc3qabx7y1kvlw4xqfwlci23ldzvcjk1-python3.14-niworkflows-1.14.4-dist \
  /nix/store/ihpghql8zyg08ynbvjndnjacawa1a4c7-python3.13-nipype-1.11.0-dist \
  /nix/store/zxg269iwjvm0gz33bx0aybgipx71akhc-python3.13-envisage-7.0.4-unstable-2026-07-07 \
  /nix/store/kn5pm297rjclkingk869v4vfrmg2rvlc-python3.13-mayavi-4.9.0-dist \
  /nix/store/aggja5ggnyi8r2qyk4f30nnqim80i81f-python3.14-traits-7.2.0-dist \
  /nix/store/22ankkfwh2ic5gx5dsb1rzaqjyd39dvk-python3.14-traitsui-8.0.0-dist \
  /nix/store/1wnj162xbxdrsk0gs0vkk86amj7m52gs-python3.13-niworkflows-1.14.4 \
  /nix/store/xbbx1yfha51mlmi3l8iki9jxb21na95i-python3.13-traits-7.2.0-dist \
  /nix/store/fy2ikahb4kmpsg94qkgx4h9jk5sh4pnb-python3.14-mayavi-4.9.0-dist \
  /nix/store/gf2lmxq91b9gyiy68glnjrvmwjlw3ckm-python3.14-nipype-1.11.0 \
  /nix/store/vjyh6cfhdx7sd178yrdpq1mw8pqv53ps-python3.13-envisage-7.0.4-unstable-2026-07-07-dist \
  /nix/store/ihmpablbkahz1gnxvlrrhjhhjraq432w-python3.14-envisage-7.0.4-unstable-2026-07-07-dist \
  /nix/store/akgwrdphxg9mm23b8qy1dydp38ja2xxl-python3.13-mayavi-4.9.0 \
  /nix/store/3zfs4v6bwmh4r2b6zkix593bv2d0z8qb-python3.14-pyface-8.0.0 \
  /nix/store/l4c4ps3v42k0ilwb6044023sk23sjbr3-python3.13-apptools-5.3.1-dist \
  /nix/store/w1pkf4ga54cn2nvcqn6a920laz22lwiv-python3.13-heudiconv-1.5.1 \
  /nix/store/k71vxk8kv94pb5i4xk88jhkj9ys0nk14-python3.13-apptools-5.3.1 \
  /nix/store/m9rmfpjq6zxf2l1jvmg3cmn08n3cg5cy-python3.14-mayavi-4.9.0 \
  /nix/store/qn1cmj5j2jwrj4jfpvb3iba8fwk35rl8-python3.14-envisage-7.0.4-unstable-2026-07-07 \
  /nix/store/mqnyhl5b6s6yb84sr9w0ildmbn82xjws-python3.14-nipype-1.11.0-dist \
  /nix/store/fhylv7741y5i29dm1z2fb1qg5k5gqdd4-python3.13-nipype-1.11.0 \
  /nix/store/a9zcv45k2i6y0smv9358v2jcf12z7vxj-python3.14-heudiconv-1.5.1 \
  /nix/store/a4n8lyr2lisqh9xhvlm2j0lx3va0yq09-python3.13-niworkflows-1.14.4-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/fpxcb4scwbhyhwbzkybcxc70ki3nb7gl-python3.14-pyface-8.0.0-dist \
  /nix/store/ng1hms3vy6qyzv5xh1wnf8d6hj1mdnk8-python3.13-traits-7.2.0-dist \
  /nix/store/3pwmja9lx61hcap8nhqrn9h8p2r98pra-python3.13-niworkflows-1.14.4-dist \
  /nix/store/k1pvmjxn8rjg67x6llxqg164z7vxvaxs-python3.14-heudiconv-1.5.1-dist \
  /nix/store/4cd0dnvx05ad1s5g1w3imj1kj8wcz0mb-python3.13-apptools-5.3.1 \
  /nix/store/npfwj7cxvf5l81sll1fmyqivs5fbh611-python3.14-pyface-8.0.0 \
  /nix/store/inbdi7a9cf3g4ic6f6snbbrir5i5962g-python3.14-apptools-5.3.1 \
  /nix/store/4n8lxf0fbik1dzxvnd3qsmsip648lrz5-python3.14-traitsui-8.0.0-dist \
  /nix/store/rdy5mmpbq68fphrl3vx4wkls0chgxr04-python3.13-nipype-1.11.0-dist \
  /nix/store/g7jw0vx5nxfh6xx6hlw969kk6gpmfsa3-python3.13-traits-7.2.0 \
  /nix/store/rf2qc1dmvn4wmiw85mlhxwxfgaclhby3-python3.13-mayavi-4.9.0 \
  /nix/store/477lf1aizwdxdrci43y46rw7dhwpakpz-python3.13-heudiconv-1.5.1 \
  /nix/store/c7s9igwan602fax9gi93yswr84q3s31p-python3.14-nipype-1.11.0-dist \
  /nix/store/f3nnj2x97rgqj8jwxjv3jh1yyrkg4a4p-python3.13-pyface-8.0.0 \
  /nix/store/0zridyxvzm91acwm7435g0qnbhf98g19-python3.14-mayavi-4.9.0 \
  /nix/store/2364m6l0l47bj135i8n3hnah2jcrj17q-python3.14-heudiconv-1.5.1 \
  /nix/store/4gm6wm9wdj2xdbxhpjfb85lq9p0iy5fv-python3.14-traits-7.2.0 \
  /nix/store/zvfy0q4y2lz74ik67wb3kqm4qlcxkbwz-python3.14-mayavi-4.9.0-dist \
  /nix/store/5zfs9yld17zh0blz4j675i32ah6lj4x3-python3.14-envisage-7.0.4-unstable-2026-07-07 \
  /nix/store/r5kiadbm1x0p1cn6prpaz6wrnq0jzkqs-python3.13-envisage-7.0.4-unstable-2026-07-07-dist \
  /nix/store/69w7rzgd68xcxvh4sdcxlpfcxicrlldy-python3.14-traitsui-8.0.0 \
  /nix/store/lwvcnlq7qvp54yrss6s3hpzpamdg6s9s-python3.14-niworkflows-1.14.4-dist \
  /nix/store/x187nga7hkk2ifdigfvjrzwy5i52w6p0-python3.13-envisage-7.0.4-unstable-2026-07-07 \
  /nix/store/wpy7m7x6lmvpkykl3xz2blpwr2wxxz68-python3.13-apptools-5.3.1-dist \
  /nix/store/17rq3xd4a9k5sk77cix9bc5pqbqamjd3-python3.13-heudiconv-1.5.1-dist \
  /nix/store/f1xpvpgdip63irmwri0kvgmd67kyikri-python3.13-nipype-1.11.0 \
  /nix/store/3pkg6lyib5mly4parmp8k6ybm5dnlyg0-python3.14-envisage-7.0.4-unstable-2026-07-07-dist \
  /nix/store/h6l8hj45payd2jh62kh3zl797jxhpm7p-python3.13-pyface-8.0.0-dist \
  /nix/store/83dyl5vc8jfkzhfhn90i57w011q4hhzd-python3.13-mayavi-4.9.0-dist \
  /nix/store/lanjm4xxwdvcq92lbfsfbf621d6h0bby-python3.14-nipype-1.11.0 \
  /nix/store/3dh14pq2wv5fsirzk6myc0f46zyi6ng1-python3.13-traitsui-8.0.0-dist \
  /nix/store/8jhdfz90qwf85r2xcylpaqz56447s3h4-python3.13-traitsui-8.0.0 \
  /nix/store/g5sa5fplb5zh300wq4pk9z2cbz0f0vzf-python3.14-apptools-5.3.1-dist \
  /nix/store/15g5dqclckmakm3zd83338k926wfll4s-python3.14-traits-7.2.0-dist \
  /nix/store/jnsbpy44xwq876yik7zca8g2j2qbp7rl-python3.13-niworkflows-1.14.4 \
  /nix/store/r2pgh3yx0asvhd70nvani411phprdnhn-python3.14-niworkflows-1.14.4
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/ck048daynxibxa9cd6byvd4vxmv6alfw-python3.14-pyface-8.0.0-dist \
  /nix/store/qj2isvcmgpzc28b1ysbwvsq3c0hnrr07-python3.14-apptools-5.3.1-dist \
  /nix/store/ngbdb0h91sq1ph9bknl9m4dv6r4nsn9c-python3.13-apptools-5.3.1-dist \
  /nix/store/29h7b1w9qz4g1ikyrwhah62h3v2x4a6j-python3.13-pyface-8.0.0 \
  /nix/store/dlmrk61yhkhihn2hpwamjw75gazw4isb-python3.14-apptools-5.3.1 \
  /nix/store/jkda75n2lggw546m9lazw67ic3447fii-python3.13-niworkflows-1.14.4-dist \
  /nix/store/30c470q5svyxfjagjcyk34f2588ysfg7-python3.14-pyface-8.0.0 \
  /nix/store/gayz31f5gfrwg2grvcl13l4qd96fygad-python3.13-niworkflows-1.14.4 \
  /nix/store/lf2njvyj531xaywkaryik3qwv9xnz4z0-python3.14-traitsui-8.0.0-dist \
  /nix/store/0nafinvc1vawf22mqckms4sv7ac5s5xx-python3.13-traitsui-8.0.0-dist \
  /nix/store/y3wq73cmv1zmi6ymhq7xpsxqf26sqp4g-python3.13-traitsui-8.0.0 \
  /nix/store/h54jjmbpxwral95kdp4qkxiys6krz6wx-python3.13-envisage-7.0.4-unstable-2026-07-07 \
  /nix/store/5mkb6qgyddlil8x33kjvv2j8vgjyz78n-python3.13-pyface-8.0.0-dist \
  /nix/store/yfgziib16c6ar1a32dmydfy4pbrly422-python3.13-apptools-5.3.1 \
  /nix/store/zyygd2ynzzx7xdv36wp2n14krrzcl5j3-python3.14-heudiconv-1.5.1 \
  /nix/store/m6vdw4ns10f79ha8j9hmxiw352h8cnpq-python3.13-nipype-1.11.0 \
  /nix/store/g85x5dg2gak374h2698ayz1bqxrw47m7-python3.13-traits-7.2.0 \
  /nix/store/dvlfagh7ya91lvsvpny8xyacgk5lknzg-python3.14-envisage-7.0.4-unstable-2026-07-07-dist \
  /nix/store/dm33m2c1r2y9xxri3x0mh7cl46lq04f0-python3.14-nipype-1.11.0-dist \
  /nix/store/sl13ayz31vcsi2az75wy5vzyhhcnmcmf-python3.14-traits-7.2.0 \
  /nix/store/wv4gbrfvv0mhx48rb3r9rgwnpz19sdpd-python3.13-envisage-7.0.4-unstable-2026-07-07-dist \
  /nix/store/6p8sii0dbwc2pvsq4jfxf2b91b21grnf-python3.14-nipype-1.11.0 \
  /nix/store/v1h5ga2h45fzfz4jpp8n3qsv8hgm3d3v-python3.13-traits-7.2.0-dist \
  /nix/store/c66xwhc0sz3mvv30qzrskyadr30hc2hj-python3.14-envisage-7.0.4-unstable-2026-07-07 \
  /nix/store/y78nhgj0cb381pa47nvg7v3a0lzzjlqm-python3.14-traits-7.2.0-dist \
  /nix/store/p18s1drj1zv8rxkhl7s7hnrf1pjhfb90-python3.13-nipype-1.11.0-dist \
  /nix/store/hmh2b06ypfh1j3ccfvx2ar9g3wxibbmg-python3.14-heudiconv-1.5.1-dist \
  /nix/store/29svlclq9jpcj34rw64z687rcimwnn9b-python3.14-traitsui-8.0.0
```
---
### `x86_64-linux`

  :white_check_mark: 18 packages built:

- python313Packages.apptools
- python313Packages.envisage
- python313Packages.nipype
- python313Packages.heudiconv
- python313Packages.pyface
- python313Packages.traits
- python313Packages.traitsui
- python314Packages.apptools
- python314Packages.envisage
- python314Packages.heudiconv
- python313Packages.mayavi
- python314Packages.nipype
- python314Packages.mayavi
- python314Packages.pyface
- python314Packages.traits
- python314Packages.traitsui
- python313Packages.niworkflows
- python314Packages.niworkflows

---
### `aarch64-linux`

  :white_check_mark: 18 packages built:

- python313Packages.apptools
- python313Packages.envisage
- python313Packages.nipype
- python313Packages.heudiconv
- python313Packages.pyface
- python313Packages.traits
- python313Packages.traitsui
- python314Packages.apptools
- python314Packages.envisage
- python314Packages.heudiconv
- python313Packages.mayavi
- python314Packages.nipype
- python314Packages.mayavi
- python314Packages.pyface
- python314Packages.traits
- python314Packages.traitsui
- python313Packages.niworkflows
- python314Packages.niworkflows

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python313Packages.heudiconv
- python313Packages.mayavi
- python314Packages.mayavi
- python314Packages.niworkflows

  :white_check_mark: 14 packages built:

- python313Packages.apptools
- python313Packages.envisage
- python313Packages.nipype
- python313Packages.niworkflows
- python313Packages.pyface
- python313Packages.traits
- python313Packages.traitsui
- python314Packages.apptools
- python314Packages.envisage
- python314Packages.heudiconv
- python314Packages.nipype
- python314Packages.pyface
- python314Packages.traits
- python314Packages.traitsui
