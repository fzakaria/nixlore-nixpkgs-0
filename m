From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.vacuum-map-parser-{dreame,ijai,roidmi,viomi}: init
Date: Tue, 03 Nov 2026 23:02:14 +0000
Message-ID: <576102.c6617692775@nixpkgs.nixlore.dev>
In-Reply-To: <576102@nixpkgs.nixlore.dev>
References: <576102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576102#issuecomment-6617692775
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b97195b`](https://github.com/Defelo/nixpkgs-review-gha/commit/b97195bc0662f940a3114d15a5f177bbe093cc0e))

Command: `nixpkgs-review pr 576102`
Commit: [`210be17c3955f128537e33db1e158c8c2df11c8e`](https://github.com/NixOS/nixpkgs/commit/210be17c3955f128537e33db1e158c8c2df11c8e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/210be17c3955f128537e33db1e158c8c2df11c8e..pull/576102/head))
Merge: [`30b196a9691c00851108d1cdaa6d93a7ae90ba76`](https://github.com/NixOS/nixpkgs/commit/30b196a9691c00851108d1cdaa6d93a7ae90ba76)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/41733172496/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/828bm3ms1jnmlwriq4nj7317snhisqmk-python3.14-vacuum-map-parser-roidmi-0.1.3-dist \
  /nix/store/azv9bkanla0ff6y3lwwc7s8sq5jkz4w1-python3.14-vacuum-map-parser-roidmi-0.1.3 \
  /nix/store/j45p3gng7szf6akky1fjzld2y976kzyv-python3.14-vacuum-map-parser-ijai-0.1.1 \
  /nix/store/nq3mwl7ih6m2lxrrahd0mp3k02fh4nwc-python3.13-vacuum-map-parser-viomi-0.1.3 \
  /nix/store/fwndghq3zdhfsl4xynxw53mk8l28fzs6-python3.13-vacuum-map-parser-dreame-0.1.3-dist \
  /nix/store/4dc9p2n1avh7h66dfs9jxzhr7j14n1h6-python3.14-vacuum-map-parser-viomi-0.1.3 \
  /nix/store/n3cvxxpr3w5fv8vqhbipz8sjl3xmv1k4-python3.14-vacuum-map-parser-viomi-0.1.3-dist \
  /nix/store/km40g3x2x5d3hfpgisgvihbal4a55blb-python3.13-vacuum-map-parser-viomi-0.1.3-dist \
  /nix/store/xk9jkjkl47cj9mpmrab2p900c5v5glk0-python3.14-vacuum-map-parser-dreame-0.1.3 \
  /nix/store/424asxr2xw8gl2fqg2qgjcnpm44s9caa-python3.13-vacuum-map-parser-ijai-0.1.1 \
  /nix/store/sn4mzfj90bjylp7f0bf5cp33p1kvwzmq-python3.13-vacuum-map-parser-ijai-0.1.1-dist \
  /nix/store/yg5b44b2yx80izm36vvh35a8ivffn2p6-python3.14-vacuum-map-parser-ijai-0.1.1-dist \
  /nix/store/i0qbcp42mg7n3wqvs6yp2x2p5mlbs08k-python3.13-vacuum-map-parser-dreame-0.1.3 \
  /nix/store/x0hzaq460iwrhg8mw99yq6zag7p2dgwm-python3.13-vacuum-map-parser-roidmi-0.1.3-dist \
  /nix/store/dr5sa4xsw5rlwhcqsjq62crs1rkwzi5z-python3.14-vacuum-map-parser-dreame-0.1.3-dist \
  /nix/store/kgvkibykddikqsy50pfn6gk2ipd9h1gz-python3.13-vacuum-map-parser-roidmi-0.1.3
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/vb49pn5fxdvhyq6v3rl9jwpc76ksgpb4-python3.14-vacuum-map-parser-dreame-0.1.3-dist \
  /nix/store/kfclv7j9jzgaz5j39slzr4v1kyd8qd9d-python3.13-vacuum-map-parser-viomi-0.1.3-dist \
  /nix/store/38x3a2jlfn268g0lrw4ilhzy61h5vrsk-python3.14-vacuum-map-parser-roidmi-0.1.3 \
  /nix/store/fnm3jp0sy3249n6jj5kdc9yck17cz0n9-python3.13-vacuum-map-parser-ijai-0.1.1-dist \
  /nix/store/z4fnfgd8xxmvxq706jfvkzpjcabybz0w-python3.13-vacuum-map-parser-dreame-0.1.3-dist \
  /nix/store/mg7qhy2hbcmvympz4zk3ggh0yd4r0jh6-python3.13-vacuum-map-parser-viomi-0.1.3 \
  /nix/store/s26vijxnrlqv5xv85i5zf9wy057i36cn-python3.14-vacuum-map-parser-ijai-0.1.1-dist \
  /nix/store/3c0lwlwfimfz7qqlglwi60sgjvn8201y-python3.14-vacuum-map-parser-dreame-0.1.3 \
  /nix/store/1753c4f0k6sachdwq2dc91pgr7gsbibf-python3.14-vacuum-map-parser-ijai-0.1.1 \
  /nix/store/06gvs486jy3997cbv79fy0ikq7g6bh5b-python3.13-vacuum-map-parser-ijai-0.1.1 \
  /nix/store/wlavyxan2y0pvap3d9brsflq70ngh9z3-python3.14-vacuum-map-parser-roidmi-0.1.3-dist \
  /nix/store/nqcwr4nhf145h5dqnc39933rclwb693m-python3.14-vacuum-map-parser-viomi-0.1.3 \
  /nix/store/xw2cpjajbg8rcbjhs6rg72ckh1xfjyq1-python3.14-vacuum-map-parser-viomi-0.1.3-dist \
  /nix/store/w0z102k7xbg8wgmaacn6vspi8sr16b5k-python3.13-vacuum-map-parser-roidmi-0.1.3-dist \
  /nix/store/c0nwyrwh9wdm6d3ksa3rnlgby9s6z28m-python3.13-vacuum-map-parser-roidmi-0.1.3 \
  /nix/store/dllvf3m0y76478wx75kw7gk545sfai61-python3.13-vacuum-map-parser-dreame-0.1.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/cg3vq65rbm527sxdpg0q97jaa8azx7rj-python3.14-vacuum-map-parser-roidmi-0.1.3-dist \
  /nix/store/zgyhfbj7r4174br169czpb3qj4kzhafw-python3.13-vacuum-map-parser-ijai-0.1.1-dist \
  /nix/store/q6zq41a8n9nnvra5rxbz99ay7w2mb5xw-python3.14-vacuum-map-parser-viomi-0.1.3 \
  /nix/store/9783glpizvw1yzqz2rrmdh235ahlpmjb-python3.14-vacuum-map-parser-dreame-0.1.3-dist \
  /nix/store/cpwfqla0yqrk0pnyj9am6swlmzln10ml-python3.14-vacuum-map-parser-ijai-0.1.1 \
  /nix/store/26ka0n5zrq15i6ymwb368zr7ihdgx3xj-python3.13-vacuum-map-parser-viomi-0.1.3 \
  /nix/store/fprlvq19xag6m9j37b24f1zr55fn71yv-python3.14-vacuum-map-parser-ijai-0.1.1-dist \
  /nix/store/c69xggnaz4r511d5fc8fzhhpiqpppxa3-python3.13-vacuum-map-parser-viomi-0.1.3-dist \
  /nix/store/m41622a29amy9rdl2gvwqzvyfylp4nks-python3.13-vacuum-map-parser-roidmi-0.1.3 \
  /nix/store/qn286q8ln89h0a7lm0sl8h51g9rb8h8m-python3.14-vacuum-map-parser-viomi-0.1.3-dist \
  /nix/store/xbkq5z3kcl5sndfh9jz9hd3h9k0wk9mi-python3.14-vacuum-map-parser-dreame-0.1.3 \
  /nix/store/jh9i56iq08f8qaqvbp5v3vz1rbr6kc6c-python3.13-vacuum-map-parser-dreame-0.1.3-dist \
  /nix/store/yp7sxf86x1q7jgs4lxyl7q41xq416v3x-python3.13-vacuum-map-parser-ijai-0.1.1 \
  /nix/store/671ypgrizam7rnijrfg5ifz8v2saghih-python3.13-vacuum-map-parser-dreame-0.1.3 \
  /nix/store/ni855lrf5jgz3jv6rax6rapvchvd5b4n-python3.13-vacuum-map-parser-roidmi-0.1.3-dist \
  /nix/store/nn531nx97s7yqxvgyhfb7zcqaxw0jnmk-python3.14-vacuum-map-parser-roidmi-0.1.3
```
---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.vacuum-map-parser-roidmi
- python313Packages.vacuum-map-parser-viomi
- python313Packages.vacuum-map-parser-ijai
- python314Packages.vacuum-map-parser-ijai
- python314Packages.vacuum-map-parser-roidmi
- python314Packages.vacuum-map-parser-viomi
- python313Packages.vacuum-map-parser-dreame
- python314Packages.vacuum-map-parser-dreame

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.vacuum-map-parser-roidmi
- python313Packages.vacuum-map-parser-viomi
- python314Packages.vacuum-map-parser-dreame
- python313Packages.vacuum-map-parser-dreame
- python314Packages.vacuum-map-parser-roidmi
- python314Packages.vacuum-map-parser-viomi
- python313Packages.vacuum-map-parser-ijai
- python314Packages.vacuum-map-parser-ijai

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- python313Packages.vacuum-map-parser-dreame
- python313Packages.vacuum-map-parser-ijai
- python313Packages.vacuum-map-parser-roidmi
- python313Packages.vacuum-map-parser-viomi
- python314Packages.vacuum-map-parser-dreame
- python314Packages.vacuum-map-parser-ijai
- python314Packages.vacuum-map-parser-roidmi
- python314Packages.vacuum-map-parser-viomi
