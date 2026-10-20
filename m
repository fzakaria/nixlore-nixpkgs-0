From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sparsediffpy: 0.6.1 -> 0.8.0
Date: Tue, 20 Oct 2026 02:31:27 +0000
Message-ID: <575454.c6281955541@nixpkgs.nixlore.dev>
In-Reply-To: <575454@nixpkgs.nixlore.dev>
References: <575454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575454#issuecomment-6281955541
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`549b733`](https://github.com/Defelo/nixpkgs-review-gha/commit/549b73320b214df7a1899e17a73e651bd3f003ef))

Command: `nixpkgs-review pr 575454`
Commit: [`2b6aa75254fcf5685db975d66d1108a6952542bd`](https://github.com/NixOS/nixpkgs/commit/2b6aa75254fcf5685db975d66d1108a6952542bd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2b6aa75254fcf5685db975d66d1108a6952542bd..pull/575454/head))
Merge: [`d4290cd66ea4b45b6911cd25b1c0d54741fa0138`](https://github.com/NixOS/nixpkgs/commit/d4290cd66ea4b45b6911cd25b1c0d54741fa0138)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/39337518645/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n8fzf0r5yknvaflzh8ilf1x1rg7q0dcx-python3.13-cvxpy-1.9.3-dist \
  /nix/store/k9g19mk7dixq6khb3cxrialv28jan8b9-python3.14-jaxopt-0.8.5-dist \
  /nix/store/27nlfnc97y0nbazhz7gqyv0z1kcbslsp-python3.14-pepit-0.5.1 \
  /nix/store/wgkqw8w5qrn891hq4ql659prajhir4gl-python3.14-qutip-5.3.1-dist \
  /nix/store/akr5bvhjww458nh97s4l6ykpjx26jlhi-python3.13-qutip-5.3.1 \
  /nix/store/hwps2arr51plr29j812fycpgz1b9f81n-python3.13-brax-0.14.2-dist \
  /nix/store/r24lqh2hbvn7idpbx7zxydg1v53nf9ss-python3.13-sparsediffpy-0.8.0-dist \
  /nix/store/5zjb76pr9ijkdfgd4pqxqqmnb6q2x6rp-python3.13-jaxopt-0.8.5 \
  /nix/store/aslgpis0kng0l602748vl7y21v1g6qwd-python3.14-jaxopt-0.8.5 \
  /nix/store/0hycr9af1dxv67k6kk6w5azk511081nv-python3.14-cvxpy-1.9.3 \
  /nix/store/yzdg0n1vb9gdgi91wvbnc8jrqc02pcjc-python3.13-pepit-0.5.1-dist \
  /nix/store/pf8b03rqismxn6bgsxhld9gfxbf48ypd-python3.14-evosax-0.3.2 \
  /nix/store/gv9hd6x1c0is54fyaflns2dc5pdkn9zr-python3.13-qutip-5.3.1-dist \
  /nix/store/4z5a198b3jh4qsdn9ghfrwnb9irpcm1b-python3.13-sparsediffpy-0.8.0 \
  /nix/store/462bd5n6k1rb07il62iqv1k2sy78l9a8-python3.14-cvxpy-1.9.3-dist \
  /nix/store/95kjdl16fdyv7ii390m0k0ai4qpa4rfh-python3.13-pepit-0.5.1 \
  /nix/store/xpx8q0l1i2a52fjs3mfcij4yqhfl287g-python3.13-brax-0.14.2 \
  /nix/store/89y10ig5n20yva2b1rfryhj6blq6a092-python3.14-brax-0.14.2-dist \
  /nix/store/ww2yd9ibf06v4r3jvfbq5n7wywvcmfrm-python3.14-pepit-0.5.1-dist \
  /nix/store/8yyl5qmsc00rm4dzirav1ii1fsj5hj3x-python3.13-evosax-0.3.2-dist \
  /nix/store/wqxlckmnicmfy9aksfpq5503pf8xx6r5-python3.13-evosax-0.3.2 \
  /nix/store/kvlf3lisd59x6hl0pcn4izjc8w7qs72i-python3.14-sparsediffpy-0.8.0-dist \
  /nix/store/wv03cpp72y1gm6lc6xxdi1dliyplwcvs-python3.14-sparsediffpy-0.8.0 \
  /nix/store/x9zp733h5mivzqav6s604qhlicqdsgw4-python3.14-brax-0.14.2 \
  /nix/store/9d1n8rpgqny2x8c71yq6kkgj8b23s6nr-python3.14-qutip-5.3.1 \
  /nix/store/gpnx7sjmlpifw3rimvm845f14lfm6jr8-python3.13-jaxopt-0.8.5-dist \
  /nix/store/qdibak2myp2gw5gjn6i9dvr0w0psghrj-python3.13-cvxpy-1.9.3 \
  /nix/store/zgrg1w35dbgbmmxzlpjvabnsslhfp55g-python3.14-evosax-0.3.2-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i0c7rmgj2s2834rnckzrzgszqbqcb1wk-python3.14-pepit-0.5.1-dist \
  /nix/store/zcs92z6swr2cj1qp1p66bxhzhxpq52f8-python3.13-pepit-0.5.1-dist \
  /nix/store/difci9wr2k6pgn9gvkaccnx56d3lkgbg-python3.13-jaxopt-0.8.5 \
  /nix/store/w631fhvhaj54s70by1a9ray3k0pj35dp-python3.14-brax-0.14.2 \
  /nix/store/1qrgpmbillxk3wp8z2g06vdqahdzkfy0-python3.13-brax-0.14.2-dist \
  /nix/store/9zn622b09lxd1cgjx9ck2zycdyp0nirq-python3.14-jaxopt-0.8.5 \
  /nix/store/1ggznx2v21l8kyyizyjn2vy6rzp4xrbv-python3.14-cvxpy-1.9.3-dist \
  /nix/store/j7l2qkzf5v6bggsril8zkx55175gszbk-python3.13-evosax-0.3.2-dist \
  /nix/store/gszq3wgqii59rnpchzhkzxvg7w5gjv9k-python3.13-evosax-0.3.2 \
  /nix/store/qas6whbxisl8fx91m47lk1phh9didfv1-python3.13-cvxpy-1.9.3 \
  /nix/store/bnwnm2jm466mkwfhaba7ykyrkbx5ac6x-python3.14-evosax-0.3.2 \
  /nix/store/fjjqkh6lwqmfim79rpfhpkh5ih6bsiaj-python3.14-jaxopt-0.8.5-dist \
  /nix/store/5pgzy6v70xa88f98lsb8vkn1dkzz554w-python3.14-pepit-0.5.1 \
  /nix/store/vnshawmhsfqfa9k3glkaxdjz3x1cinz1-python3.14-brax-0.14.2-dist \
  /nix/store/sj6w1n70kgsfa7n57j8ph07ig4551iz6-python3.13-jaxopt-0.8.5-dist \
  /nix/store/dnwnppn0ax5zlmrgdpa5794d7far7l94-python3.13-sparsediffpy-0.8.0-dist \
  /nix/store/bv7hrdamngl6d67qdwc7l2dnp231w0bv-python3.14-sparsediffpy-0.8.0-dist \
  /nix/store/8l2k54v3ix67zzawpynz8pj76866fp3b-python3.14-cvxpy-1.9.3 \
  /nix/store/sdy7jxndyih79yzdfxzkcd8mndbg01fs-python3.14-sparsediffpy-0.8.0 \
  /nix/store/cgx31g91rd7f65an1gnh13jf2s79cvms-python3.13-pepit-0.5.1 \
  /nix/store/rpzkigzygq7kwn82k7j8ipppxj55qldp-python3.13-brax-0.14.2 \
  /nix/store/mx7afg5bvx0dfvr8ngf7r0hv73bkabdp-python3.13-cvxpy-1.9.3-dist \
  /nix/store/9sxgqxqwbxawklgvpky4zzm9j34zlxhd-python3.13-sparsediffpy-0.8.0 \
  /nix/store/1y4i3d0d0xwl6qpvzidfhlk1pxasmwbh-python3.14-evosax-0.3.2-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5pbf07p0ymkfb1gzi3s2bh0chbb5n4xi-python3.14-jaxopt-0.8.5 \
  /nix/store/xhmxp3hiksg2p0vlpsylwplp5l9ylrqh-python3.14-pepit-0.5.1-dist \
  /nix/store/ycb9jrwcaxyrghsanglrg9lf2ilinza7-python3.14-sparsediffpy-0.8.0-dist \
  /nix/store/4jqdsq14jyirl4rl21vnjglqhk5bfbi6-python3.14-cvxpy-1.9.3 \
  /nix/store/d3hg0xs73kd0n0djcc8j0ns0gy1azw16-python3.13-jaxopt-0.8.5 \
  /nix/store/5rbrzibfdsgaf9xkyncb1jb178gcjjhq-python3.13-cvxpy-1.9.3-dist \
  /nix/store/z2xhhn3gv6fy94x7x29dwr7rh8c8x98r-python3.13-jaxopt-0.8.5-dist \
  /nix/store/damxm2w440vnpn3gjm10aays0kafyv1n-python3.14-jaxopt-0.8.5-dist \
  /nix/store/lll65fv7wl29kzfy8wz1yck8xm4qng9k-python3.14-sparsediffpy-0.8.0 \
  /nix/store/ly3k1ihnbpppmc4h42n7rfj0xfby3i2c-python3.14-pepit-0.5.1 \
  /nix/store/nfmmjckhaw9ajj93v0c557y1s6zhxily-python3.13-sparsediffpy-0.8.0-dist \
  /nix/store/pshlfakq2ghvlfwfzrcqs2448k93kpsd-python3.13-sparsediffpy-0.8.0 \
  /nix/store/ld3x9ycjqm6xlc5zzbvwdn9yq17ym5ll-python3.14-cvxpy-1.9.3-dist \
  /nix/store/5l3xdq9ngdvp2gd8a8pwndxcl82lnjn8-python3.13-cvxpy-1.9.3 \
  /nix/store/4r0yggj6gw9zbds13p7ap7vscyccfg3k-python3.13-pepit-0.5.1-dist \
  /nix/store/59r7v8dkrljsx77qr0ka3sb2ncgcpml6-python3.13-pepit-0.5.1
```
---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- python313Packages.cvxpy
- python313Packages.jaxopt
- python313Packages.pepit
- python313Packages.qutip
- python313Packages.sparsediffpy
- python313Packages.brax
- python313Packages.evosax
- python314Packages.cvxpy
- python314Packages.brax
- python314Packages.pepit
- python314Packages.qutip
- python314Packages.sparsediffpy
- python314Packages.jaxopt
- python314Packages.evosax

---
### `aarch64-linux`

  :white_check_mark: 12 packages built:

- python313Packages.cvxpy
- python313Packages.jaxopt
- python313Packages.pepit
- python313Packages.sparsediffpy
- python314Packages.brax
- python314Packages.cvxpy
- python314Packages.evosax
- python314Packages.jaxopt
- python314Packages.pepit
- python314Packages.sparsediffpy
- python313Packages.brax
- python313Packages.evosax

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 8 packages built:

- python313Packages.cvxpy
- python313Packages.jaxopt
- python313Packages.pepit
- python313Packages.sparsediffpy
- python314Packages.cvxpy
- python314Packages.jaxopt
- python314Packages.pepit
- python314Packages.sparsediffpy
