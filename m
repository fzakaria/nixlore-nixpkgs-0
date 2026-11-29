From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnustep-make: 2.9.3 -> 2.9.4
Date: Sun, 29 Nov 2026 06:18:13 +0000
Message-ID: <594819.c7251772582@nixpkgs.nixlore.dev>
In-Reply-To: <594819@nixpkgs.nixlore.dev>
References: <594819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594819#issuecomment-7251772582
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`5fc0f89`](https://github.com/Defelo/nixpkgs-review-gha/commit/5fc0f8909cb9c0e4f23ff22fcc7139deb4ea2297))

Command: `nixpkgs-review pr 594819`
Commit: [`a5fc27d197bbcc8eae5b533d813705fa01c68dc3`](https://github.com/NixOS/nixpkgs/commit/a5fc27d197bbcc8eae5b533d813705fa01c68dc3) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a5fc27d197bbcc8eae5b533d813705fa01c68dc3..pull/594819/head))
Merge: [`ca66ee0ac23dee2216eb08095d83b1099711348c`](https://github.com/NixOS/nixpkgs/commit/ca66ee0ac23dee2216eb08095d83b1099711348c)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/46230614978/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/94ygw0qw28s7x1pi1va7m3p18s9443rp-openvpn-auth-ldap-2.0.4 \
  /nix/store/f1v59nmqn79hzyxrjg647ax657bpn9lk-python3.13-patool-4.0.5 \
  /nix/store/g6snz2rhbwmwwcfdxr9i532w4l93p9c1-gorm-1.4.0 \
  /nix/store/vqypl01ikl8pv2idb9i4nvarq4znz80m-gnustep-base-1.29.0-lib \
  /nix/store/fjz9vl2wwd8vpbvp6kqv81kbpgj8d5yn-python3.13-datalad-1.8.0 \
  /nix/store/8wh4dgyshagpxbfy9ja6i9s9r5na341z-unblob-26.6.4-dist \
  /nix/store/qq15a7lgckhnqn62xyw2bxq2lyz04kn3-python3.14-datalad-1.8.0-dist \
  /nix/store/cg6f5h0ryg9nbxhhj89ghpywd3a50rj1-projectcenter-0.7.0 \
  /nix/store/bb0dn1c4aiw66qzvbqf473ndz34kqxm2-python3.14-patool-4.0.5-dist \
  /nix/store/mvk99gl4izf9d9g6hrgh7rryvkpv1253-crosspatch-1.1.5 \
  /nix/store/mlv26mb3ywy58vq34g290xda6zs7y6r9-python3.13-heudiconv-1.5.1 \
  /nix/store/lhgwkwkdqwbcp21jxv4mjdpxsa6f5khs-bottles-67.7 \
  /nix/store/m36rn5vz74msf9h2dywj0dagyrrxr2s7-unar-1.10.8 \
  /nix/store/pj0njizkzjp8y389pdsjdawqjlnz9vq2-system-preferences-1.2.0 \
  /nix/store/sizbqyk3wy1p7l4aj8233iaal5h6mjd4-python3.13-heudiconv-1.5.1-dist \
  /nix/store/qmalcv1a42bl4d2j4kg2f8bc7x1zfvjz-python3.14-datalad-1.8.0-dist \
  /nix/store/jx8bpcbpzwcvyiir79k20hswck8cahn7-owl-compositor-0-unstable-2021-11-10 \
  /nix/store/2shr3zndbqxqb7ckalr1mvwri9ipsx5r-unrar-wrapper-1.0.0 \
  /nix/store/9fvzdk3kbc43sjjpr6bbpmy4r09svy4g-unrar-wrapper-1.0.0-dist \
  /nix/store/3gfip4c8s3hrwdkn0mp1z08g38f9qqkn-python3.14-datalad-1.8.0 \
  /nix/store/drj0djg252a7b0ykf7d48dnm3yz5bnz6-gnustep-base-1.29.0 \
  /nix/store/07ffzxd3fj2c48xghyls35zg701fzfqb-gnustep-make-2.9.4 \
  /nix/store/6f91a5c3i377ccldnqrs4x05vnkqc2hh-bookworm-1.1.2-unstable-2026-05-28 \
  /nix/store/rvlv7ix7n5wqzag7dyr20ns6fxdfdv40-gnustep-gui-0.32.0 \
  /nix/store/2hkqyijnl47lwmd5w3dx6afwhkx9ing9-python3.14-patool-4.0.5 \
  /nix/store/wyn3gg77iam49br31fwhbcy1kdfryd93-pikopixel-1.0-b10 \
  /nix/store/2wjcx8fbmnkqhnpd0ifj5a94ccdqwc08-gnustep-back-0.32.0 \
  /nix/store/2piy5r0dmx59yk7hzq3y97xz5gzwcwx9-python3.14-pyunpack-0.3-dist \
  /nix/store/gg5lnkv25h6crkavwnprqi032v11pamh-gnustep-base-1.29.0-dev \
  /nix/store/hplffbaj09arzdciavv9b1wvjml0r696-python3.13-pyunpack-0.3 \
  /nix/store/ic7v89k64i6rb6kak2mnn3dsq2209c7g-python3.13-patool-4.0.5-dist \
  /nix/store/mqs3p5f2dr1kvk8z35dhkxfs6ddb4b0a-bottles-unwrapped-67.7 \
  /nix/store/yhpsmh99mwfd2d5mqmx2715bzizqyf1j-unblob-26.6.4 \
  /nix/store/b4064kp5af6726rg8avd5sv9z0b1sm8v-python3.13-pyunpack-0.3-dist \
  /nix/store/5xz370hymjy7f6v5n66aksk1vbppf52b-python3.13-datalad-1.8.0-dist \
  /nix/store/qkl7j3kg0xfi0x8r4imp4ffm4qzwf2ph-python3.14-heudiconv-1.5.1-dist \
  /nix/store/41s9kb8qvskcgq1l9z739in9gv5ypik6-python3.14-pyunpack-0.3 \
  /nix/store/57b3k9zlkz805rdhrljlzysr6fp7lvqs-python3.14-datalad-1.8.0 \
  /nix/store/a5p352rd6sy1x4c6nbn2zk4r9kq112hr-xarchiver-0.5.4.27 \
  /nix/store/dk4jw242bclpjkv0gq5mjjkqdbk4ydfs-python3.14-heudiconv-1.5.1 \
  /nix/store/fbn49dsilylqq279y5ns6cy04i3yzydr-bazarr-1.6.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/d7kjnikmliqs1617xvm84l02m4c4n7pb-python3.13-heudiconv-1.5.1-dist \
  /nix/store/45hizgppjq8g39hhjy42aq992ip9bss5-owl-compositor-0-unstable-2021-11-10 \
  /nix/store/70i0ifxmfbqfjz3n0s8h4gmwvx98f982-system-preferences-1.2.0 \
  /nix/store/hl4mczks19xh7g4vyng98a18qdq7jrr8-gnustep-base-1.29.0 \
  /nix/store/k0yp5cschnjby17nw2l9b8ia84cq52m9-python3.13-patool-4.0.5-dist \
  /nix/store/kscn5h8p2x54h9ync9wpay169q87bfki-python3.13-patool-4.0.5 \
  /nix/store/jgbww133ass4hira8h10gkj09k2kc9yy-python3.14-patool-4.0.5 \
  /nix/store/733n6nb82zbfpja8hmfjg6wgn6sgmkq8-unblob-26.6.4 \
  /nix/store/1wcl83aw5nvzj3k6vc8h1arnr78h9f3x-unblob-26.6.4-dist \
  /nix/store/49jxq551kkx0c2mp20509n3mncgxfkmz-bookworm-1.1.2-unstable-2026-05-28 \
  /nix/store/zb9ilywzhq083dd4k4jx7lpm6wlx8cki-python3.13-pyunpack-0.3-dist \
  /nix/store/v4asgdva0gl3pg6j7m77x2pnh15423hl-python3.13-datalad-1.8.0 \
  /nix/store/y10vs3lb1cq91dj9ygn73ihnqwsb0g5b-unrar-wrapper-1.0.0-dist \
  /nix/store/v8gl46zdp5ivzqy15nc7h5p8sxbwgn7l-python3.14-datalad-1.8.0-dist \
  /nix/store/zb3ymgabaygl8nwp5zs603sjrfjz0hy4-unar-1.10.8 \
  /nix/store/0h1xgpdj1ql6k0nr36gxm4w5dhdcdn3g-bazarr-1.6.2 \
  /nix/store/179p3w9ly3x6y2lzmcppx2y24x9kwb6f-openvpn-auth-ldap-2.0.4 \
  /nix/store/ak5aq6fhskibf8dnyq4rzqkqjx5qbckp-gnustep-gui-0.32.0 \
  /nix/store/nym72d1bfpbymz43hxpjz0val5j0c4ay-gnustep-base-1.29.0-lib \
  /nix/store/nwfza7vnbk1kzsrv2dw424674ch6y965-gorm-1.4.0 \
  /nix/store/svrj24gxc9k06zrla4hpm0ncjvrb2msr-python3.14-pyunpack-0.3 \
  /nix/store/10wnapq3br3xh3iay8ydk0z198lqkh4w-python3.14-pyunpack-0.3-dist \
  /nix/store/795y6n8360nijmibyrsfw1pw9gywji8h-gnustep-base-1.29.0-dev \
  /nix/store/889rj2c13r5znbyqcrc5pikpkxysi05f-python3.14-heudiconv-1.5.1 \
  /nix/store/8nr0snr33yvgz9h2fi39accbzqkgdqvx-gnustep-make-2.9.4 \
  /nix/store/w81a6r7pjc09qdln2l7245alsbrl9j0b-python3.14-datalad-1.8.0-dist \
  /nix/store/kfjxn94jlci1a4slrpv3v067k7xq5w0n-xarchiver-0.5.4.27 \
  /nix/store/ras2w0fnaqlg4bb1hvry5v04r7bp1fb8-python3.13-pyunpack-0.3 \
  /nix/store/kll86bnf660yyjjfx2qnrzv651wyxlsm-python3.14-datalad-1.8.0 \
  /nix/store/3kvkmwj7avvvhmjv4kw94ap1j2m8xhlh-python3.14-heudiconv-1.5.1-dist \
  /nix/store/n0rm04y1iq1z7m44ahd8b85kw1kvv108-gnustep-back-0.32.0 \
  /nix/store/ci0nm3cbhr803mpcfszachj9rxvhjy2j-projectcenter-0.7.0 \
  /nix/store/fg9ri3dn3gm1z8p7nf4hm5l04c1wlbv0-python3.14-patool-4.0.5-dist \
  /nix/store/f25bxamjzar27x2za8c4950ql1z75ldb-python3.13-heudiconv-1.5.1 \
  /nix/store/9jnsiz62ajz4dhx7hbnkhcnqz6yhrnl1-pikopixel-1.0-b10 \
  /nix/store/rvfplmky9gjwbn1z71nsywp5p5v5nqzd-python3.14-datalad-1.8.0 \
  /nix/store/3caw01z216ybs26k3jyy3g90mxlvwsrw-python3.13-datalad-1.8.0-dist \
  /nix/store/bqfmhfyv2r43w3180dgvzksky7n4x132-unrar-wrapper-1.0.0 \
  /nix/store/s0j6db6jg72qp36sx9k0125r862w861l-crosspatch-1.1.5
```
---
### `x86_64-linux`

  :x: 7 packages failed to build:

- fastflix
- gworkspace
- portmod
- python313Packages.reusables
- python314Packages.reusables
- sope
- sogo

  :white_check_mark: 28 packages built:

- bookworm
- bazarr
- bottles-unwrapped
- crosspatch
- gnustep-back
- gnustep-base
- gnustep-gui
- gnustep-make
- gnustep-systempreferences
- gorm
- openvpn-auth-ldap
- owl-compositor
- patool (python314Packages.patool)
- pikopixel
- datalad
- projectcenter
- python313Packages.datalad
- python313Packages.patool
- python313Packages.pyunpack
- python314Packages.datalad
- python314Packages.heudiconv
- python314Packages.pyunpack
- python313Packages.heudiconv
- unar
- unrar-wrapper
- xarchiver
- unblob
- bottles

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- gworkspace
- portmod
- fastflix
- python313Packages.reusables
- python314Packages.reusables
- sope
- sogo

  :white_check_mark: 26 packages built:

- bazarr
- bookworm
- crosspatch
- gnustep-back
- gnustep-base
- gnustep-gui
- gnustep-make
- gnustep-systempreferences
- gorm
- openvpn-auth-ldap
- owl-compositor
- patool (python314Packages.patool)
- pikopixel
- projectcenter
- datalad
- python313Packages.patool
- python313Packages.pyunpack
- python314Packages.datalad
- python314Packages.heudiconv
- python314Packages.pyunpack
- python313Packages.datalad
- unar
- unrar-wrapper
- xarchiver
- python313Packages.heudiconv
- unblob
