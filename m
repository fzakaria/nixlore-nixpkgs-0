From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-buildx: 0.38.1 -> 0.39.1
Date: Wed, 11 Nov 2026 11:29:15 +0000
Message-ID: <586397.c6794613975@nixpkgs.nixlore.dev>
In-Reply-To: <586397@nixpkgs.nixlore.dev>
References: <586397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586397#issuecomment-6794613975
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b235b9e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b235b9e4da123d6dafc1fa91a2ff039ff900e49d))

Command: `nixpkgs-review pr 586397`
Commit: [`c24c3754d27dd10a4e63f652097ddabec5503985`](https://github.com/NixOS/nixpkgs/commit/c24c3754d27dd10a4e63f652097ddabec5503985) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c24c3754d27dd10a4e63f652097ddabec5503985..pull/586397/head))
Merge: [`234e351d6c01b7bae91860fa1bee60186e837039`](https://github.com/NixOS/nixpkgs/commit/234e351d6c01b7bae91860fa1bee60186e837039)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/43009037633/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/wjnbvxdnrxbfba6ni0j5n0mf663pwdla-docker-29.9.2 \
  /nix/store/jmvnj6g3afp1nb551m86n77pwq96fnf4-charliecloud-0.38 \
  /nix/store/48hkalp871178wch9mcbsvpy3shr5cbq-docker-25.0.16 \
  /nix/store/pva7r3ck8v2xgd5l6lg1sn1rwacm0xjw-copacetic-0.14.2 \
  /nix/store/cd9aplmm377hxym6pmilrirap9qwzm4h-airlift-0.4.0 \
  /nix/store/nxcjni46pqdg7d1xm0s975kkpm3yymra-docker-vackup-0-unstable-2025-12-02 \
  /nix/store/1w3m4lndvjxa72a5rvwnff4fy2yrqhq7-python3.13-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/7cwpqgw4kys3v615pm5lldw7h8h7pynv-ddev-1.25.5 \
  /nix/store/kcyc687r46s3mg4jmw8crrx381h1gqhy-pipework-2017-08-22 \
  /nix/store/j2lcd9vwp1xzpg1xhlmbvfn8877png6s-docker-29.9.2 \
  /nix/store/x8whn4h76460s9fyh4029952yrwyz36k-docker-gc-0.1.0-unstable-2015-10-05 \
  /nix/store/7ah3nmqrx5k26rs9ai589lxzxbli4sa6-python3.14-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/3mq2vj3azk58awsdn2f2h88jg58h51bv-airlift-0.4.0-dist \
  /nix/store/j975b0mszh0l9zq0mkknwbjqamx9bcz2-python3.13-jupyter-repo2docker-2025.12.0 \
  /nix/store/r0k11hv8pm7b3pkphf6s3x2rp08csmkw-gefyra-2.5.7 \
  /nix/store/q128q3w8gj4j2dq2ngz9425qv0gahrv8-wrkflw-0.8.0 \
  /nix/store/mjpg58kn6igjdzvj7g0g69jbscapzpgs-clickable-8.10.0 \
  /nix/store/qfck5qvw2v7h7qnw2d36nl2xii45ls0c-fn-0.6.70 \
  /nix/store/cxl0k2xbyb9fg8acmg9nigkzfm5smbij-colima-0.10.3 \
  /nix/store/bd17dbcql6kr7r61ajhh12a2ffxr2s8q-docker-language-server-0.20.1 \
  /nix/store/h4y7mzqg521lq5jqc5q99m0rdlfs98fz-clickable-8.10.0-dist \
  /nix/store/bk6f3swlg8dx8ajscz2m33f4vhmlc0kb-docker-sbom-0.7.0 \
  /nix/store/i1ddcl9zy838mlj0lfinya0hfdhi91if-docker-buildx-0.38.2 \
  /nix/store/ask37w26kixip2h2qfy2491sfxl58a1m-devcontainer-0.89.0 \
  /nix/store/sx0954blmpmxk0li3xi0f25vfbnhy6yf-python3.14-jupyter-repo2docker-2025.12.0
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q87wpv22yihnq47iibqhlaajkrp31nwy-clickable-8.10.0-dist \
  /nix/store/b2fjham7d0zn582fs1p58lvdql5l9gqk-docker-29.9.2 \
  /nix/store/y0b6mn3j1wndh349cdyk8mi5g39bdlzw-clickable-8.10.0 \
  /nix/store/z9p5q4q97qxk8lp0wiqba4q1q7fwv1i0-python3.14-jupyter-repo2docker-2025.12.0 \
  /nix/store/v8fa023jbjxdakds9kc8dylsgh23ld8w-devcontainer-0.89.0 \
  /nix/store/4ny2wv7d9n81xl53drrlvc1h9w8arcgy-docker-vackup-0-unstable-2025-12-02 \
  /nix/store/6mjpckjdlxpf4r2qnqashgmrn8zdk2yb-docker-language-server-0.20.1 \
  /nix/store/v3zp479rzyb6ij88nc0ql8y4pys0cjq3-airlift-0.4.0 \
  /nix/store/xiqx7386rcacn00ykmjdhlg07haxmrgf-fn-0.6.70 \
  /nix/store/qaa8pxamdaxb3m1yv8cig5ybb72v298p-python3.13-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/d0nyvzp5mbxl8n76d32zah6h5iiwy955-charliecloud-0.38 \
  /nix/store/vqc8j9bsddm9b3n0d2xk7916i7rss7ak-python3.13-jupyter-repo2docker-2025.12.0 \
  /nix/store/lqirxh167fs9k0ny8di4vfd2xix4d7b1-airlift-0.4.0-dist \
  /nix/store/nfpsiyvbnydg28rshs8gw3kalk9n0w86-python3.14-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/0ln151bxr58nq4z1v7myg3h2d1w4f4gw-colima-0.10.3 \
  /nix/store/lcxzv0d7x07znyvhya6kyhj3qd6862bz-docker-sbom-0.7.0 \
  /nix/store/rwajk30720d1l15b6lx1bcwjrx4hrsbw-docker-buildx-0.38.2 \
  /nix/store/2gaq9gk1h7y8mpv49rpia4pw0qacszlh-docker-29.9.2 \
  /nix/store/mg1rcrxpry1lms5fjd74mfyx3pgfigyn-docker-gc-0.1.0-unstable-2015-10-05 \
  /nix/store/4nak2fvzavqa9qgfn6csiqvmhbwx24i1-copacetic-0.14.2 \
  /nix/store/ahlviy36799rvp0dkbs6gnmr322b18kh-pipework-2017-08-22 \
  /nix/store/yalsf7lwla8w5pnyc6n4vggmrljpgghj-ddev-1.25.5 \
  /nix/store/bxkp18b3ha5cpvzlyywdkd28aqkw44vb-gefyra-2.5.7 \
  /nix/store/y1nfdk171incy9nrbs9dcr97vfcyzp2l-wrkflw-0.8.0
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/q2fl3dx125jym22yghjrwlzvj686bsgy-docker-29.9.2 \
  /nix/store/dm5gvvxhcf59p8vnij57fr23s5xmnxw3-docker-vackup-0-unstable-2025-12-02 \
  /nix/store/2fhwciyvngb8gz8rdwiszbmclbsbdnn9-docker-language-server-0.20.1 \
  /nix/store/0cds828q5qicdhn6dl5qjb60k9a6n40c-airlift-0.4.0-dist \
  /nix/store/5chlc6vb0s2f0xd590gzr2azxqnacals-airlift-0.4.0 \
  /nix/store/y66ql2vhgynxjlpv7djam4clscbg1x6n-python3.14-jupyter-repo2docker-2025.12.0 \
  /nix/store/2qh2aw621qj5gl5zhzfi62mdzl1b6n4g-python3.14-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/9fc45wys2rqk0xbm9zm08m5ckya3mnmn-copacetic-0.14.2 \
  /nix/store/nyfm7qjx45bqdmhf39vwfzr6ld6pmxd7-clickable-8.10.0-dist \
  /nix/store/bmpajjsz1szjjdjmky9izqc5n3f2w786-docker-gc-0.1.0-unstable-2015-10-05 \
  /nix/store/23zs1lpz4a2nmxynh3wh8123n7w7nbmm-clickable-8.10.0 \
  /nix/store/ircmyplvlh41hhbjlr0gyjr98wmk3mah-ddev-1.25.5 \
  /nix/store/s0s9hz0j3r97yziilxhxgpskvjj26cyb-devcontainer-0.89.0 \
  /nix/store/2i8j0jjgrxdf5w2s9l56a69d0vch3d7s-docker-25.0.16 \
  /nix/store/cz1zzw5qs9gy20lv2dxw1maiiw8vzf6y-colima-0.10.3 \
  /nix/store/663qmn9ykm1kjid508166k5n7b0fhnwp-docker-buildx-0.38.2 \
  /nix/store/zr7qr0bphlx7sq6m2y1aki6qmln8dzcq-python3.13-jupyter-repo2docker-2025.12.0-dist \
  /nix/store/h3rmpmxyy9gajlm8jf154qp6d9qj0afh-python3.13-jupyter-repo2docker-2025.12.0
```
---
### `x86_64-linux`

  :white_check_mark: 21 packages built:

- airlift
- charliecloud
- copacetic
- ddev
- clickable
- docker (docker_29)
- docker-buildx
- docker-client
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- docker_25
- fn-cli
- gefyra
- pipework
- devcontainer
- python313Packages.jupyter-repo2docker
- wrkflw
- python314Packages.jupyter-repo2docker
- colima

---
### `aarch64-linux`

  :x: 1 package failed to build:

- docker_25

  :white_check_mark: 20 packages built:

- charliecloud
- airlift
- copacetic
- ddev
- clickable
- docker (docker_29)
- docker-buildx
- docker-client
- docker-gc
- docker-language-server
- docker-sbom
- docker-vackup
- fn-cli
- gefyra
- pipework
- devcontainer
- python313Packages.jupyter-repo2docker
- wrkflw
- python314Packages.jupyter-repo2docker
- colima

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- docker-sbom
- fn-cli
- wrkflw

  :white_check_mark: 14 packages built:

- airlift
- clickable
- colima
- copacetic
- ddev
- devcontainer
- docker (docker-client, docker_29)
- docker-buildx
- docker-gc
- docker-language-server
- docker-vackup
- docker_25
- python313Packages.jupyter-repo2docker
- python314Packages.jupyter-repo2docker
