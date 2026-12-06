From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qbe: 1.2 -> 1.3
Date: Sun, 06 Dec 2026 23:29:20 +0000
Message-ID: <542855.c7467050080@nixpkgs.nixlore.dev>
In-Reply-To: <542855@nixpkgs.nixlore.dev>
References: <542855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542855#issuecomment-7467050080
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 542855`
Commit: [`2279e93bf18d7a883950a5a3c27e3bdcdb7d97af`](https://github.com/NixOS/nixpkgs/commit/2279e93bf18d7a883950a5a3c27e3bdcdb7d97af) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2279e93bf18d7a883950a5a3c27e3bdcdb7d97af..pull/542855/head))
Merge: [`a5496d38d6102fdaeef30a77e5dd0d0b88b00777`](https://github.com/NixOS/nixpkgs/commit/a5496d38d6102fdaeef30a77e5dd0d0b88b00777)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/47715567482/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/43ndixxjjm5bp5y9ca2h7ir481sm41km-hare-ssh-0.26.0 \
  /nix/store/ag1ybqvgifz2x0xpnh8a7rsqa32fzfq3-hare-lsp-0.2.1 \
  /nix/store/h2mgjw8dj58xvifgf5k96ldxx2azbb95-treecat-1.0.3-man \
  /nix/store/w04pcscwzafygjdpgbxsjhny0p6sgkpq-haredo-1.0.6-man \
  /nix/store/22n11dzklgxxbhri49blqarwyarhhm7x-hare-xml-0.25.2.0 \
  /nix/store/b5c3clkrqa4x6fmsjbmlwargwiiy4kq2-hare-json-0.26.0.0 \
  /nix/store/vljgn6ipba2kih3pb29jcldixhsclib4-hare-hook \
  /nix/store/9kiy33w31cynjb10cd1yqzmx6vvh84xz-hare-update-0.26.0.0 \
  /nix/store/ybwwqj92l0vvbjcihvh4skmqi0zq63x5-hare-ev-0.26.0.0 \
  /nix/store/4wn9r63y1wq6n9lrfs3danqy8lb69lkq-qbe-1.3 \
  /nix/store/bly36vasbln07z0631mfr8xb44vk5ms8-haredoc-0.26.0.1-man \
  /nix/store/hy5br5h349zzcx3yx1lxndyjdisdbz9f-hare-compress-0.25.2.0 \
  /nix/store/37j4syyvnwf1vv91dgf2qc86dcgahww0-hare-toml-0.2.1 \
  /nix/store/d4sra4f8qxfpalm85myzx1nc79hmlrgq-haredoc-0.26.0.1 \
  /nix/store/kwk3qawf48msgq88x369alh2z4d6lbwg-himitsu-0.10 \
  /nix/store/kkapi0gdgbb3mn3c0fxrdy9y0i7vlzii-treecat-1.0.3 \
  /nix/store/wlb28ardmywwpbgxg661zypf93axwmji-hare-0.26.0.1-man \
  /nix/store/b8pwqmv5ygv9mm7nyjqsc9zg4c0fv10h-hare-http-0.26.0.1 \
  /nix/store/acinw4fdw6p5ydq5jyzzmx8s28pqvg62-bonsai-1.5.1 \
  /nix/store/gb9c8rhkxyzvp8l7jw1x1kgrq6qkpqr0-harec-0.26.0 \
  /nix/store/1bp4jbp76145bx3v7xjw9gl1kn9sprzz-hare-0.26.0.1 \
  /nix/store/cwx226fs58g2h7ni2aj0rbwvifsg2r30-haredo-1.0.6
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/0vgndk8n345cr6983p5bj24dylm4vsib-haredoc-0.26.0.1-man \
  /nix/store/fda8gs4vmmgr3fh7dsihjavg03x6l86y-hare-ssh-0.26.0 \
  /nix/store/diny2j105gsfx1fi94d1f5abwiwg4b7f-qbe-1.3 \
  /nix/store/nxrmrghr84xvsdawrrklr7fmrmxywma0-hare-lsp-0.2.1 \
  /nix/store/8qbi8028p0zz0nm70z2ki7z9d33jl5i7-haredoc-0.26.0.1 \
  /nix/store/n3813llrh2zdv4djjffqwi7i1wjjiny1-hare-0.26.0.1-man \
  /nix/store/bqalxvxf42k85p634slcim7clwhbi31r-treecat-1.0.3 \
  /nix/store/g4mxwsjdpbpq489cdnfi2mlgcnyxvg08-hare-compress-0.25.2.0 \
  /nix/store/lbz8wnsg2xghq4v8pflsycc5bdm6dlj1-hare-ev-0.26.0.0 \
  /nix/store/gl4gc846l9qwq7dwhq7jvz3igbsa0xs6-haredo-1.0.6 \
  /nix/store/3nq8i9m6l7nw2fl83w0rk5qip1400jhz-hare-hook \
  /nix/store/fd0amadpwdjby48xrfcy0jfnhzqi8zhz-harec-0.26.0 \
  /nix/store/d539rph1j74xi8swyvnp20yqj6ww9ag7-hare-http-0.26.0.1 \
  /nix/store/x4k4dbbha2c9vrmbg74hrbq4bhx8blln-hare-xml-0.25.2.0 \
  /nix/store/f5qrkvqcxnh7s30grw0p9993nxh6kgng-hare-toml-0.2.1 \
  /nix/store/8cimv8vgnqab1wcjq6f9d6nglw7bhyvy-haredo-1.0.6-man \
  /nix/store/0cyjx59ph6gc6lpicag25igxisx1xv3d-hare-update-0.26.0.0 \
  /nix/store/3f5bg513dvbpx75la2rhj8b9d128h2gh-treecat-1.0.3-man \
  /nix/store/j7byf14jb187mfl0d99v8q2as161jnzi-hare-json-0.26.0.0 \
  /nix/store/1sfl5zm8drijdz7fmjv2jcw85ifn0ymh-bonsai-1.5.1 \
  /nix/store/mjhlp5k22x9nqqlzax0xpzy4cbf9d409-hare-0.26.0.1 \
  /nix/store/6pqypbxmmjbk4k6wncbsb34a4pzvndll-himitsu-0.10
```
---
### `x86_64-linux`

  :white_check_mark: 18 packages built:

- hare
- hare-update
- hareHook
- hareThirdParty.hare-compress
- hare-lsp
- hareThirdParty.hare-ev
- hareThirdParty.hare-json
- bonsai
- hareThirdParty.hare-toml
- hareThirdParty.hare-xml
- harec
- haredo
- haredoc
- himitsu
- qbe
- treecat
- hareThirdParty.hare-ssh
- hareThirdParty.hare-http

---
### `aarch64-linux`

  :white_check_mark: 18 packages built:

- hare
- hare-lsp
- hareHook
- hareThirdParty.hare-compress
- hare-update
- hareThirdParty.hare-ev
- hareThirdParty.hare-json
- hareThirdParty.hare-http
- hareThirdParty.hare-toml
- hareThirdParty.hare-xml
- harec
- haredo
- haredoc
- himitsu
- qbe
- treecat
- bonsai
- hareThirdParty.hare-ssh
