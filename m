From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mdbook: enable structuredAttrs
Date: Wed, 14 Oct 2026 11:45:28 +0000
Message-ID: <573863.c6167578085@nixpkgs.nixlore.dev>
In-Reply-To: <573863@nixpkgs.nixlore.dev>
References: <573863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573863#issuecomment-6167578085
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c28ca54`](https://github.com/Defelo/nixpkgs-review-gha/commit/c28ca54ed1671ec15dbe3bee1313d65117b09bd1))

Command: `nixpkgs-review pr 573863 -c commit -p lixPackageSets.git.lix -p just -p lix -p lixPackageSets.latest.lix -p lixPackageSets.lix_2_95.lix -p lixPackageSets.stable.lix -p engage -p kdePackages.wayland -p wayland -p mdbook-cmdrun -p hydra -p helix-unwrapped`
Commit: [`0bc00b49de1d24f33d87ff506cb67863e9233568`](https://github.com/NixOS/nixpkgs/commit/0bc00b49de1d24f33d87ff506cb67863e9233568) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0bc00b49de1d24f33d87ff506cb67863e9233568..pull/573863/head))
Merge: [`6056e9fcc6d1896e59189c0e4840d90627183eec`](https://github.com/NixOS/nixpkgs/commit/6056e9fcc6d1896e59189c0e4840d90627183eec)

Logs: https://github.com/rntpts/nixpkgs-review-gha/actions/runs/38505117907/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/85b7wqf68hjlshn1gl6mdjj9iawcgkir-lix-2.95.3-man \
  /nix/store/pr3f1mb21awqqmbjq2q5j8lvxws0g71b-engage-0.3.0 \
  /nix/store/a3s7db6qj0lg37zj2yw4fsyx3x1jp5yy-lix-2.96.0-pre-20260408_bc9fb560ac2d \
  /nix/store/wkxg2qvy2xiyfhfaizd95w9lgns8ni6s-wayland-1.26.0 \
  /nix/store/6kylzv6gbw5q4qc8zp8pg2x31dazwz28-lix-2.95.3-debug \
  /nix/store/cidsw88jnwpqi6jfg778jm9qgsgfnbxq-lix-2.95.3-devdoc \
  /nix/store/kgc1z701qfwj18zpqcbsxbz7ajwx29im-helix-unwrapped-25.07.1 \
  /nix/store/5jimd5z6n9wqgw695kibxn7bcyiw22jl-just-1.58.0 \
  /nix/store/jcd1sl916zb8bica8dns9kxznl92vjaa-hydra-0-unstable-2026-10-08 \
  /nix/store/xx5508kf5l0in1207y9mf0yp1d386dwv-just-1.58.0-doc \
  /nix/store/kj7kwm8jvy0j3s11ssz6a47k4c3vnns6-wayland-1.26.0-man \
  /nix/store/h8mmh3fa9c0sgpzsa9al53iw8nc8qr9d-lix-2.96.0-pre-20260408_bc9fb560ac2d-man \
  /nix/store/03m11l907xaa0ffwj8z7hj4nw0zzx2aj-lix-2.96.0-pre-20260408_bc9fb560ac2d-debug \
  /nix/store/ydgnwz9arvb3b8qzzxx2bqcg28sy6lnq-wayland-1.26.0-doc \
  /nix/store/cpckk0n8cdh8n5n5bgzyblr5hd9x6zba-hydra-0-unstable-2026-10-08-doc \
  /nix/store/j99gk4swkd3cyhrmycaa35p3kphj884k-lix-2.95.3-doc \
  /nix/store/hz0qcxqcvvwgyg6n2m52w8s57llkqm0j-lix-2.95.3-dev \
  /nix/store/6rca6qfj106vyslkqvvi7fxh70p4zrya-mdbook-cmdrun-0.7.3-unstable-2025-12-22 \
  /nix/store/dldg8n991w9dnjzm3dwwyxn6x7pmabny-lix-2.95.3 \
  /nix/store/3iayljzh75aly0vaqkisbdv5da1j58zs-lix-2.96.0-pre-20260408_bc9fb560ac2d-dev \
  /nix/store/rlrxpwqcw8g70kr06wi0k4vqzsbi4n8z-helix-unwrapped-25.07.1-doc \
  /nix/store/3g46kbj7f4w20hmcv1az20dgsmqmxh87-lix-2.96.0-pre-20260408_bc9fb560ac2d-doc \
  /nix/store/l9g6188c66csxgj3mfppbj25gh01sag1-wayland-1.26.0-debug \
  /nix/store/z7ni1m45ylqnprk3h99w0vqh6skcjjik-lix-2.96.0-pre-20260408_bc9fb560ac2d-devdoc \
  /nix/store/hilwwpc84j3xff90djs7l26f2dq0cpky-just-1.58.0-man \
  /nix/store/31yqv8wrgfbdczjxf0whxhp1qgjqan2y-wayland-1.26.0-dev
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/r4jyp0wk6j0hrlqn6fhv7igq0v563ab4-just-1.58.0 \
  /nix/store/7p9a1p1zz9fiyb3dky7r6s5m9vkqfbca-wayland-1.26.0-debug \
  /nix/store/9rxy51zhdn0ff1w8rxq4xdp81nf7iw7a-helix-unwrapped-25.07.1-doc \
  /nix/store/i46yb9aqldqw9b0gfdvwi1bky5q3cwv8-lix-2.95.3 \
  /nix/store/yj0219dbpsm1yi4cc1131462h9a2p643-wayland-1.26.0-doc \
  /nix/store/bjh8x59mz2xr8jl558xwpd81z1l458l9-engage-0.3.0 \
  /nix/store/9qphj2my985xryazi7bzc9pqrb1zplqn-lix-2.95.3-man \
  /nix/store/dsrwj6rd3z4kwr3hxl3r2sxj9hfnciik-wayland-1.26.0-dev \
  /nix/store/2xa8mg2ig8li3v0qlzx39w6d44fzsqkw-wayland-1.26.0-man \
  /nix/store/jyl5ijz13jvlpxhgggjk87pa0l3c38dz-lix-2.95.3-doc \
  /nix/store/p1xhrm5ymjxp0n1ffaagvr933gd5m3jk-lix-2.96.0-pre-20260408_bc9fb560ac2d-man \
  /nix/store/cqdmlcx2ybj256x8k1fzyry2zcp48b4v-just-1.58.0-doc \
  /nix/store/gybkxb715dx5dx0834npwxwkkv10pp74-lix-2.96.0-pre-20260408_bc9fb560ac2d-devdoc \
  /nix/store/6csx3v7xrqwj762awnplfqhg57jbgla5-hydra-0-unstable-2026-10-08-doc \
  /nix/store/cndrqgp8zc049yj0883yq4x061ipywah-lix-2.96.0-pre-20260408_bc9fb560ac2d \
  /nix/store/qhzkz328dccgv6qy4x3xp6z5wby2gb09-lix-2.96.0-pre-20260408_bc9fb560ac2d-dev \
  /nix/store/d4w2rkjry8vyps8wi03lcikk1dwayy0d-lix-2.95.3-devdoc \
  /nix/store/3h8wad9156m09daic3ln3fk37qgkwrrz-just-1.58.0-man \
  /nix/store/xlkymsi5x446334cknm2m8xnl9vgfz8a-lix-2.96.0-pre-20260408_bc9fb560ac2d-doc \
  /nix/store/n6s2l9wy5w6jx6bzsbk6421cxzj6yhhn-lix-2.96.0-pre-20260408_bc9fb560ac2d-debug \
  /nix/store/dlqysyiyq393rrf2d9nak66fr0hgbbsh-wayland-1.26.0 \
  /nix/store/qhs65f8mp64bgpirjddnqdfwya8ps8p7-lix-2.95.3-dev \
  /nix/store/pb0l525h90jmrifmahcxvwj9z0d48a5l-hydra-0-unstable-2026-10-08 \
  /nix/store/qlv9k3n1i3sgcckmw63jjr02rjs80mrm-mdbook-cmdrun-0.7.3-unstable-2025-12-22 \
  /nix/store/dmjgrhsfznwk832sbi08zsljjnvcpwbx-helix-unwrapped-25.07.1 \
  /nix/store/3cd05apfzn7wr40s2v5ji9p60x1xb243-lix-2.95.3-debug
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://attic.rntpts.de/nrgha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    nrgha:LpzKqNGIDoo2FcVxLOoXWAoDB6LN1lZlQPQ/RoAWDG8=
  ' \
  /nix/store/ashyx5wq5vk3sf6q1nkam46lb0snvm35-lix-2.96.0-pre-20260408_bc9fb560ac2d-devdoc \
  /nix/store/s0kyks0zh0iv0s4cfj6s9xi6nj7dnipy-lix-2.95.3 \
  /nix/store/h3n2scnjhdacm41s7mbqhsgpib3sms63-lix-2.95.3-doc \
  /nix/store/7lf87q1mxnjd94i81lcnvfk7m8c0j0w3-lix-2.95.3-dev \
  /nix/store/lblnf43yig6sd6875vi8kq2v2yhlw2sv-just-1.58.0-doc \
  /nix/store/glr300z6g5sap89hmwz4dv1xdfzk7ah7-lix-2.96.0-pre-20260408_bc9fb560ac2d \
  /nix/store/dawyp0ayxnfyk859414aw6xzq4984962-helix-unwrapped-25.07.1 \
  /nix/store/gvn7wx7v8lk7z6nsripkhns5hs44gkhn-lix-2.96.0-pre-20260408_bc9fb560ac2d-man \
  /nix/store/mz40iq28gpna7rrczrmk39viv2dzhicw-lix-2.95.3-man \
  /nix/store/z08hfhq1h41flczday4g4qkidfgmmpm1-just-1.58.0 \
  /nix/store/mjfn8d8y464iihpk35kwsippp99l0l5h-mdbook-cmdrun-0.7.3-unstable-2025-12-22 \
  /nix/store/ymg88xh0h66vijvvdqvxggb58cm8mirs-lix-2.96.0-pre-20260408_bc9fb560ac2d-dev \
  /nix/store/2dxi971nk20xszcdkzxxdxcbicjvmki6-just-1.58.0-man \
  /nix/store/rr5q0mqivv4ayqy2fcaxzq6x4n5q9diz-lix-2.96.0-pre-20260408_bc9fb560ac2d-doc \
  /nix/store/hij9h5dba661fc7wlpsnj09vc995d6ss-helix-unwrapped-25.07.1-doc \
  /nix/store/fin6k1lfypmcsbxxrpwccdg3qkvldaby-lix-2.95.3-devdoc \
  /nix/store/ld4qrix1qybjn852s5bh3sj000dxviir-engage-0.3.0
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- engage
- just
- helix-unwrapped
- lixPackageSets.git.lix
- mdbook-cmdrun
- wayland
- lix
- hydra

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- engage
- just
- helix-unwrapped
- lixPackageSets.git.lix
- mdbook-cmdrun
- wayland
- lix
- hydra

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 6 packages built:

- engage
- helix-unwrapped
- just
- lix
- lixPackageSets.git.lix
- mdbook-cmdrun
