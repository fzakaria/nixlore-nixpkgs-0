From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyvista: 0.48.4 -> 0.49.0
Date: Thu, 08 Oct 2026 08:17:04 +0000
Message-ID: <570328.c6055730008@nixpkgs.nixlore.dev>
In-Reply-To: <570328@nixpkgs.nixlore.dev>
References: <570328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570328#issuecomment-6055730008
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`af6a071`](https://github.com/Defelo/nixpkgs-review-gha/commit/af6a071a7258d67caa963aefd0b41aa6d9a38f9c))

Command: `nixpkgs-review pr 570328`
Commit: [`96e7b44085f2b42e83838bb93a4de2865651cd5e`](https://github.com/NixOS/nixpkgs/commit/96e7b44085f2b42e83838bb93a4de2865651cd5e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/96e7b44085f2b42e83838bb93a4de2865651cd5e..pull/570328/head))
Merge: [`99985b3994578211c626390673aa81d1acc74dac`](https://github.com/NixOS/nixpkgs/commit/99985b3994578211c626390673aa81d1acc74dac)

Triggered by @wegank (9713184)
Logs: https://github.com/wegank/nixpkgs-review-gha/actions/runs/37746656127/attempts/2

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/905smjgh4hsqr919nj1jhc0fy0jfzb20-python3.13-gstools-1.7.0-dist \
  /nix/store/sjqabznhym9g1y72s1k60wcwaqlmhc9m-python3.13-emsutil-0.8.3-unstable-2026-08-03-dist \
  /nix/store/5v397pfzx881sr0lzrr772k8ykm01whb-python3.13-pyvista-0.49.0 \
  /nix/store/4hjamamflrhin4adb1fjcffxyk130d6z-python3.13-pyvista-validation-0.2.2 \
  /nix/store/4wfz1nlf76b0wrjw3h6xqzycyq7s5xix-python3.14-pyvista-0.49.0-dist \
  /nix/store/gj1kn77y59ixsszas6wy25yhncpdl31n-python3.13-fast-simplification-0.1.13 \
  /nix/store/273399fdw3qjsdr18x40pg6sjym3r8c2-python3.14-pyvista-validation-0.2.2-dist \
  /nix/store/flbsx52268pnrdydfwmzyllczp2wrzg1-python3.14-fast-simplification-0.1.13-dist \
  /nix/store/pmdb9gb390wsc3h767l5ln8y2d5cm843-python3.13-emmiai-noether-2026.4.0-dist \
  /nix/store/7cskyjv1gpa0inhz4mp4b3365kdwrcyg-python3.14-pyvista-validation-0.2.2 \
  /nix/store/nhas60slvrzasnj08d5y6kibsq2r26zq-python3.14-emmiai-noether-2026.4.0 \
  /nix/store/rpzslrsa327z6h9hdrl4jb4x9nyjqwvr-python3.13-pyvista-validation-0.2.2-dist \
  /nix/store/vq7x1ii1i0yssgbcw2iwyxjfqag7sd9c-python3.13-pykrige-1.7.3-dist \
  /nix/store/8kq4rmn0i7gjhyka0r0k9iq39vrr42kk-python3.14-emmiai-noether-2026.4.0-dist \
  /nix/store/6mwfvmbhrl97h5ak9kb9cbq6p0rk0wcp-python3.14-pyvista-0.49.0 \
  /nix/store/7vms2h1wx525vlv782zav3znwz41nq2z-python3.14-pykrige-1.7.3-dist \
  /nix/store/adp0yjmw7izd8pl04wcm07ndls5ziyfv-python3.13-pyvista-0.49.0-dist \
  /nix/store/ls2qjw81qim7xdq14awvvxs197mrzg1m-python3.14-gstools-1.7.0-dist \
  /nix/store/r0l0hzczldwpc96dnj30r424fs7lqnfk-python3.13-emerge-2.8.9 \
  /nix/store/g8fbcwdii0w2n4zzxagcpw6rzbxdrlnc-python3.13-emerge-2.8.9-dist \
  /nix/store/c4wbl0vnbrpp0ll52w97hvpf03haym3x-bambuddy-1.2.5.1 \
  /nix/store/al73n1x8shy2yi6c3ibpm1h634xmq0d8-python3.14-emerge-2.8.9-dist \
  /nix/store/mv7hmmq02hxsabwfrgjg8mz8xkags829-python3.14-gstools-1.7.0 \
  /nix/store/hq01f7k0x7bcjl2kdg56b8353rjlx73n-python3.13-emmiai-noether-2026.4.0 \
  /nix/store/si4qlm02gdxsi178p29rg7af5c8cvjkm-python3.14-emerge-2.8.9 \
  /nix/store/n17pcv0lkpli2dvh0lac3rmld2ff4g0g-python3.14-emsutil-0.8.3-unstable-2026-08-03 \
  /nix/store/hw22nkmr6advhl05h92zyllvyg3hn7sx-python3.14-emsutil-0.8.3-unstable-2026-08-03-dist \
  /nix/store/9rbnwnxldcvvxfd2226zbpw71fzm5n7p-python3.13-fast-simplification-0.1.13-dist \
  /nix/store/s2f8w64fp01m2j664lkjkrvs13xgqxia-python3.14-fast-simplification-0.1.13 \
  /nix/store/2myywxhzjhx30xcnc9grcdxpw25ailc3-python3.14-pykrige-1.7.3 \
  /nix/store/8sy5kgrxvsrfq7vpnivbrvnd3hx5snry-python3.13-gstools-1.7.0 \
  /nix/store/cjciqvw74gdjzm2gid6zf86m21dj9mxq-python3.13-emsutil-0.8.3-unstable-2026-08-03 \
  /nix/store/793xsrnq6p7iazynf8chmcz50jb2ffsg-python3.13-pykrige-1.7.3
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://wegank.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    wegank.cachix.org-1:xHignps7GtkPP/gYK5LvA/6UFyz98+sgaxBSy7qK0Vs=
  ' \
  /nix/store/bxr3avfg8c1wy65mp5ql8xf9cg4w7bf7-python3.13-pyvista-0.49.0 \
  /nix/store/khwxx6dml82rwrkf75lpimsxf2dngxl2-python3.14-pyvista-validation-0.2.2-dist \
  /nix/store/nwg2icdpd9namayl0g3km3sn0ii9sap8-python3.13-emerge-2.8.9 \
  /nix/store/sn64hqigjcc7x25wfb22g5yx5i3vx07r-python3.14-pykrige-1.7.3-dist \
  /nix/store/z63zffhxbcr0a6ghqsp6q2sdxdkrrnrd-python3.14-fast-simplification-0.1.13 \
  /nix/store/ch3m3fskhchrhwglq6cbqaihga0841gg-python3.14-emerge-2.8.9 \
  /nix/store/v0jswi59a58g67g6gpv27m15sn2l8phz-python3.13-emmiai-noether-2026.4.0-dist \
  /nix/store/ix8lhicrya354jy80gx5js79rafwg3cl-python3.14-gstools-1.7.0-dist \
  /nix/store/d69kbmdd8a44sb909cdhpq5k0pcb2m5h-python3.14-pyvista-0.49.0 \
  /nix/store/yilj130y7w0r65ry9p62av6f2fllyh9c-python3.13-pyvista-validation-0.2.2-dist \
  /nix/store/24nacacy2nbxkazbwfgwbzymghynqn1l-python3.14-emsutil-0.8.3-unstable-2026-08-03-dist \
  /nix/store/12sdsgkkjw5qsv1cr1wf147fhjfc3xxv-python3.14-emmiai-noether-2026.4.0 \
  /nix/store/y0f5zbv6cv910ixdvl8ln7cfwdjrch88-python3.13-pyvista-0.49.0-dist \
  /nix/store/467zsh7p5g86dlvggggbjs8c96afhdw2-python3.13-emmiai-noether-2026.4.0 \
  /nix/store/q3sydxzi92acx194df9fxmm8z3513mm0-python3.14-emerge-2.8.9-dist \
  /nix/store/8rzp8g82r69av0sfq4hxnh3iy7z3diy5-python3.13-pyvista-validation-0.2.2 \
  /nix/store/dnr3gfdgyd5fk48j8873ws5m39fdm0kr-python3.13-fast-simplification-0.1.13 \
  /nix/store/8vpsx6aff2kzblq1c9hixf3adzy79ccg-python3.13-gstools-1.7.0-dist \
  /nix/store/20bcvbp9nfhs2n8mac63x1d29kzifnpa-python3.14-pyvista-validation-0.2.2 \
  /nix/store/dx4slpfxsbzyb68xd46c7dqc5kkrlnr4-python3.14-pyvista-0.49.0-dist \
  /nix/store/hnqx8slz2s9i4493r018d0frnp7lja19-python3.14-emsutil-0.8.3-unstable-2026-08-03 \
  /nix/store/nqjaw1nakfmvvsc9gckbjlymdbzcpdb6-python3.14-gstools-1.7.0 \
  /nix/store/nmrvx0am43169v26yq7549g9axzi30cx-python3.14-fast-simplification-0.1.13-dist \
  /nix/store/f1mli03a4pszhfplwwknhyvdywzvzd5c-python3.13-emsutil-0.8.3-unstable-2026-08-03-dist \
  /nix/store/x52p9248mfqkppg7d285h44d9kf4gpgz-python3.14-pykrige-1.7.3 \
  /nix/store/vx5w9pqylsrxlbna81838d383vz3vvdm-bambuddy-1.2.5.1 \
  /nix/store/v1b164dfbppwjgh49lmrgv7lw3qsam3x-python3.13-fast-simplification-0.1.13-dist \
  /nix/store/91gvvjvga5396pyaj9ql81fskhiflvyd-python3.13-pykrige-1.7.3-dist \
  /nix/store/09jknr3y990ycwxlirkn17jvwh5s4nga-python3.13-emsutil-0.8.3-unstable-2026-08-03 \
  /nix/store/q5mp48kvvrnkjm5bkmc477qyg20nprz8-python3.14-emmiai-noether-2026.4.0-dist \
  /nix/store/pkkjd31z77xcwdfjck63lj3zghrb8ivn-python3.13-gstools-1.7.0 \
  /nix/store/j3g9i39b8ndr30h57hbh1513bda1hlha-python3.13-pykrige-1.7.3 \
  /nix/store/y0yk1zwc5d8hjzcp1gl3cvl9wn2xg2h7-python3.13-emerge-2.8.9-dist
```
---
### `x86_64-linux`
:white_check_mark: 17 packages built:

- python313Packages.emerge
- python313Packages.emsutil
- python313Packages.fast-simplification
- python313Packages.gstools
- python313Packages.emmiai-noether
- python313Packages.pyvista
- python313Packages.pyvista-validation
- bambuddy
- python314Packages.emmiai-noether
- python314Packages.emsutil
- python314Packages.fast-simplification
- python314Packages.gstools
- python314Packages.emerge
- python314Packages.pyvista
- python314Packages.pyvista-validation
- python314Packages.pykrige
- python313Packages.pykrige

---
### `aarch64-darwin` (sandbox = relaxed)
:white_check_mark: 17 packages built:

- bambuddy
- python313Packages.emerge
- python313Packages.emmiai-noether
- python313Packages.emsutil
- python313Packages.fast-simplification
- python313Packages.gstools
- python313Packages.pykrige
- python313Packages.pyvista
- python313Packages.pyvista-validation
- python314Packages.emerge
- python314Packages.emmiai-noether
- python314Packages.emsutil
- python314Packages.fast-simplification
- python314Packages.gstools
- python314Packages.pykrige
- python314Packages.pyvista
- python314Packages.pyvista-validation
