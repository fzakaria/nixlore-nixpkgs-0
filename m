From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.oras: 0.2.43 -> 0.2.44
Date: Fri, 20 Nov 2026 20:47:53 +0000
Message-ID: <590884.c7050253591@nixpkgs.nixlore.dev>
In-Reply-To: <590884@nixpkgs.nixlore.dev>
References: <590884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590884#issuecomment-7050253591
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`d1a8f12`](https://github.com/Defelo/nixpkgs-review-gha/commit/d1a8f12f19666c2a2eb24e4f45346b792673e3f0))

Command: `nixpkgs-review pr 590884`
Commit: [`f547f0c9180ecf0c7676ba8f415337ae0de583c6`](https://github.com/NixOS/nixpkgs/commit/f547f0c9180ecf0c7676ba8f415337ae0de583c6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f547f0c9180ecf0c7676ba8f415337ae0de583c6..pull/590884/head))
Merge: [`be07491fb4e2232085e4474fcba857365dd0f1df`](https://github.com/NixOS/nixpkgs/commit/be07491fb4e2232085e4474fcba857365dd0f1df)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/44812584364/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/scxsm90b5i0i2hk49kw48s6h3zn6amya-python3.14-appthreat-vulnerability-db-6.7.2-dist \
  /nix/store/4wa7836yy8fyxhqss1kfbxhz1h925rjs-python3.14-ssh-2.0.9-dist \
  /nix/store/rw926qab01n3il1z1hp4lfdr6l317r6w-python3.14-ssh-2.0.9 \
  /nix/store/95kwp0di5abbjayvrzxx6ksj7gj1qywr-python3.14-ds-server-lib-6.3.1-dist \
  /nix/store/v682wyq13nxjndxhabhpgk2cm7lj2bpi-python3.13-ds-server-lib-6.3.1 \
  /nix/store/rybd9ymkb7wwl8bv5cn25a4jpcffnwk9-python3.13-appthreat-vulnerability-db-6.7.2-dist \
  /nix/store/g3d9ndf8jmm63r5z31f33njr3ryklqyn-vunnel-0.68.0-dist \
  /nix/store/h2plv88r8ksh0qyfwmip1avmlw2ag00y-python3.13-ds-analysis-lib-6.3.1 \
  /nix/store/zhm3lhyxrzpcnsr2q6prz1r7lchnxxmm-python3.14-ds-analysis-lib-6.3.1 \
  /nix/store/aq238jm2r8v5zn9i0jk8i0jvijw7a4ky-python3.14-oras-0.2.44 \
  /nix/store/3nfmskbipb9zljzhcmrkgqf115ljkj8a-python3.13-oras-0.2.44 \
  /nix/store/l5prbvqnb2vggqjwb1ybq1f9q7miapwm-dep-scan-6.3.1 \
  /nix/store/cyxmb0pw2g6ay7cslqxpwhfllsbclh7c-python3.13-appthreat-vulnerability-db-6.7.2 \
  /nix/store/g7qr7gb9drdiznzdcq879fgqn7bqpyi3-python3.14-ds-analysis-lib-6.3.1-dist \
  /nix/store/scybr6i6f8p7g1qrr1qqfkcdpjdi8p0p-vunnel-0.68.0 \
  /nix/store/alhgqdb0lcdag4n741pcv92v04hl26ab-dep-scan-6.3.1-dist \
  /nix/store/myy9rfs21p7jjv7vqiq1fzl0k0zjkfhx-python3.13-ds-analysis-lib-6.3.1-dist \
  /nix/store/q0b0arq3xyxp5s7asvxg6yhy9y7x2ca6-python3.13-ds-server-lib-6.3.1-dist \
  /nix/store/x99dsav6p8ds8dcvyw8kmw7ksyzw6lpi-blint-4.0.1-dist \
  /nix/store/8ivbk0pqhfry8b5z22fq6y1hx0d2v8bf-blint-4.0.1 \
  /nix/store/0df3k09nd0bg8vr5nc64rk39p7rcvbs2-python3.14-ds-server-lib-6.3.1 \
  /nix/store/il5xj17961n1qplh16v87z169xf77ay9-python3.14-appthreat-vulnerability-db-6.7.2 \
  /nix/store/s75wwmxbzssdz835ib4jzldqscsl0fxr-python3.13-oras-0.2.44-dist \
  /nix/store/8q37hvfvbkhk7mz4ym8g3fd2p9220la0-python3.14-oras-0.2.44-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/l9g4nnj4bswdbypjarfng4kv2vyi892j-python3.14-appthreat-vulnerability-db-6.7.2-dist \
  /nix/store/gr8rwkl5q5g3gix5bzy8hg6kp5yc2ksy-python3.13-ds-analysis-lib-6.3.1-dist \
  /nix/store/vp50djcfh9x1147b9800430xxqsshlrl-python3.13-ds-analysis-lib-6.3.1 \
  /nix/store/wr39s8piypqadilldgw3aqpaxqi532xj-python3.13-ds-server-lib-6.3.1 \
  /nix/store/m4b0vlyzdmn6rq32cc7x4ykzxhslpd7n-python3.14-ds-analysis-lib-6.3.1-dist \
  /nix/store/qdgc358522clw15ik1385cvi9qsx0whg-blint-4.0.1-dist \
  /nix/store/vpvs6w4ms2509qg45isr5w4nfw4f0k3z-dep-scan-6.3.1-dist \
  /nix/store/403wzl5z5dxbcsgchgqldf63bhp3v1b7-vunnel-0.68.0 \
  /nix/store/zqkvglfnqppf0lncx073gpgwrciwyv6d-python3.14-ds-server-lib-6.3.1-dist \
  /nix/store/a9fnildsfjdbv9zcgiizwhmvhj7vdbii-python3.14-ds-server-lib-6.3.1 \
  /nix/store/zwi5pj18zk5qmb4w80z6d0knl470kg86-python3.14-ssh-2.0.9 \
  /nix/store/nzqghv9459vqq4cln69m37anp9yknmfi-python3.13-ds-server-lib-6.3.1-dist \
  /nix/store/f9wk2dvgvmpx78cwsza0xi0b3b3l601s-python3.13-appthreat-vulnerability-db-6.7.2 \
  /nix/store/ipy5hrak9mkq0hm38803y2qfmdfbnf85-python3.13-appthreat-vulnerability-db-6.7.2-dist \
  /nix/store/i4snaanx2h2g33b5ymkzkhl2z5y8ff5g-blint-4.0.1 \
  /nix/store/r9ckkdxgp4m8bsr6amiqn9fk2rblphbi-python3.13-oras-0.2.44-dist \
  /nix/store/3xi72lx9yyf9yll44ah50k4xyb9qx3rj-python3.14-ds-analysis-lib-6.3.1 \
  /nix/store/c4gxcjhvpdv26z120frmwm66rnwip46k-vunnel-0.68.0-dist \
  /nix/store/xv6s7rmlccpb7nwd0lfd3gkwl72vhqs6-python3.14-ssh-2.0.9-dist \
  /nix/store/5mw123r1r1y1r1wmwiy5c35v8f1lz3j0-python3.14-oras-0.2.44 \
  /nix/store/zqrhi2sl7wxbal5m1bldik7pmcv161ar-dep-scan-6.3.1 \
  /nix/store/nha7s1l8bkb7yxgs57cc3vcs3k1pv45z-python3.14-appthreat-vulnerability-db-6.7.2 \
  /nix/store/j0nrak4kvcb7ikxfgavp373vplyxhrjw-python3.14-oras-0.2.44-dist \
  /nix/store/71rv1502pcbsjrf2znvdc61x5g6s2lwk-python3.13-oras-0.2.44
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/agpbk7yh6fpky4xy9xkq0kcr3i57fk49-python3.14-oras-0.2.44 \
  /nix/store/y05kvzj6wrq1p13dqhxkp269xxmpgfyv-python3.13-appthreat-vulnerability-db-6.7.2-dist \
  /nix/store/nm7vinw52f7kq768c9c7ma6lciayf3lf-python3.13-ds-analysis-lib-6.3.1-dist \
  /nix/store/wdcb7aby4c4r273ri34xzwczs67h8lby-vunnel-0.68.0 \
  /nix/store/qx85hlz4wrx732f58wl037f1pbxncknz-python3.14-ssh-2.0.9-dist \
  /nix/store/98brkgiy0d263vvcgrgqkdfwhbhprsrb-python3.14-appthreat-vulnerability-db-6.7.2-dist \
  /nix/store/ayasbfipwypx99x7xjp5yl6ffp1awnyx-python3.14-ds-server-lib-6.3.1-dist \
  /nix/store/m1n183r5r5dvrnysy3m4y7fjrnqmhh4c-blint-4.0.1 \
  /nix/store/xwhz8x3n9h2kwfzzfkm1fj3w7i2826xi-python3.13-appthreat-vulnerability-db-6.7.2 \
  /nix/store/h27dbm971kbd6wr7579fa0lcwpl0knz4-python3.13-ds-server-lib-6.3.1-dist \
  /nix/store/8vmrf9k64x0cmp3vh1d1jjvvz4ij93yz-python3.14-ds-analysis-lib-6.3.1 \
  /nix/store/qfn29v7sdx5yni96934m60v646rkmn40-python3.14-ds-server-lib-6.3.1 \
  /nix/store/99nd2rm975bmyggmc71q1pw9add019ab-python3.13-ds-server-lib-6.3.1 \
  /nix/store/yb11msc59gf7mx3d3jqfdy1cybdf7x6y-python3.14-appthreat-vulnerability-db-6.7.2 \
  /nix/store/0fcrv129q53mhxlia1c2fc736mnslipb-dep-scan-6.3.1 \
  /nix/store/h6ikhrds90lmpd6kiqh9wjliijkzv5bl-python3.13-oras-0.2.44 \
  /nix/store/ynm735lfhpb4p8mddr2zacb3hqs0kaax-python3.13-ds-analysis-lib-6.3.1 \
  /nix/store/428afhxrxkspbfscxnzh9i2whnwakqyi-python3.13-oras-0.2.44-dist \
  /nix/store/nnjvwk518g0d3wfjxb0mnj4mw3fayrwf-python3.14-ssh-2.0.9 \
  /nix/store/mglynywrkpcyc4y34almw94rlm23xl52-blint-4.0.1-dist \
  /nix/store/z0swg659328jw2wq3gm9jyv1h363dmlq-dep-scan-6.3.1-dist \
  /nix/store/01y9scw8wahnpm8rv9k1l25bm6f2w62g-python3.14-oras-0.2.44-dist \
  /nix/store/sbfbxsngshl2jw675pj0876fzirjdv20-python3.14-ds-analysis-lib-6.3.1-dist \
  /nix/store/z3wqiiaqnbr7nrscpq8yn30fkqvmrsaq-vunnel-0.68.0-dist
```
---
### `x86_64-linux`

  :x: 4 packages failed to build:

- azure-cli-extensions.acrcssc
- azure-cli-extensions.aosm
- azure-cli-extensions.k8s-extension
- azure-cli-extensions.connectedk8s

  :white_check_mark: 12 packages built:

- azure-cli-extensions.ssh
- blint
- dep-scan
- python313Packages.appthreat-vulnerability-db
- python313Packages.ds-analysis-lib
- python313Packages.ds-server-lib
- python313Packages.oras
- python314Packages.appthreat-vulnerability-db
- python314Packages.ds-analysis-lib
- python314Packages.ds-server-lib
- python314Packages.oras
- vunnel

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- azure-cli-extensions.acrcssc
- azure-cli-extensions.aosm
- azure-cli-extensions.k8s-extension
- azure-cli-extensions.connectedk8s

  :white_check_mark: 12 packages built:

- azure-cli-extensions.ssh
- blint
- dep-scan
- python313Packages.appthreat-vulnerability-db
- python313Packages.ds-server-lib
- python313Packages.oras
- python314Packages.appthreat-vulnerability-db
- python314Packages.ds-analysis-lib
- python314Packages.ds-server-lib
- python314Packages.oras
- python313Packages.ds-analysis-lib
- vunnel

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- azure-cli-extensions.acrcssc
- azure-cli-extensions.aosm
- azure-cli-extensions.connectedk8s
- azure-cli-extensions.k8s-extension

  :white_check_mark: 12 packages built:

- azure-cli-extensions.ssh
- blint
- dep-scan
- python313Packages.appthreat-vulnerability-db
- python313Packages.ds-analysis-lib
- python313Packages.ds-server-lib
- python313Packages.oras
- python314Packages.appthreat-vulnerability-db
- python314Packages.ds-analysis-lib
- python314Packages.ds-server-lib
- python314Packages.oras
- vunnel
