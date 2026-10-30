From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.superqt: 0.8.3 -> 0.9.2
Date: Fri, 30 Oct 2026 14:46:18 +0000
Message-ID: <578534.c6525577849@nixpkgs.nixlore.dev>
In-Reply-To: <578534@nixpkgs.nixlore.dev>
References: <578534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578534#issuecomment-6525577849
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 578534`
Commit: [`75fed64e0ee4ee49eda077ed8b5cb0b154eac8fe`](https://github.com/NixOS/nixpkgs/commit/75fed64e0ee4ee49eda077ed8b5cb0b154eac8fe) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/75fed64e0ee4ee49eda077ed8b5cb0b154eac8fe..pull/578534/head))
Merge: [`3b419495fdab2692fd70c5cbbe58559f4f78bbf8`](https://github.com/NixOS/nixpkgs/commit/3b419495fdab2692fd70c5cbbe58559f4f78bbf8)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41062804072/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/cwgd5j8i90pyhr8r74jfgmcivkx8vnxj-typstwriter-0.3 \
  /nix/store/315wrwfawafi5gag7f0c9wwpcgrn9ar5-python3.14-magicgui-0.10.2-dist \
  /nix/store/pfcv4vxv1kq9v5x1g3ybbbl5h6hx8qw1-python3.14-superqt-0.9.0-dist \
  /nix/store/94s76ih1gqappps5fjg9dxls6h0v50nl-python3.14-napari-0.7.1 \
  /nix/store/apn4z0lkfmw9hngmjv3jws9d5q51kmjm-python3.14-spyder-6.1.6 \
  /nix/store/j4b9mnh3c5hkhgfpa98r4lpa7czrzw5q-sasview-6.1.1 \
  /nix/store/9nqqppi4qg9v8qw7rl8if4x084ndhxhp-python3.13-superqt-0.9.0-dist \
  /nix/store/fyvqchsfdpgfacs5lzvyc6xaw1cp9vlz-sasview-6.1.1-dist \
  /nix/store/8d2k9bg4arnyavxnlvlwhlzn48jby32v-python3.14-superqt-0.9.0 \
  /nix/store/nm6dvkr7bps03iw1a1q8vrlp7x096zj1-python3.13-magicgui-0.10.2-dist \
  /nix/store/539g3m7j9jyyxc2h7chw59s69awa8139-python3.13-npe2-0.10.0 \
  /nix/store/zib6khngrm6f5yq8xl3l34k0xfzdmwnl-python3.13-napari-0.7.1-dist \
  /nix/store/7iq6199q4ivky77lwwk3k4bc6kp5jjhi-python3.14-napari-0.7.1 \
  /nix/store/lfpcxiz044kgvksnbra45kknbimnadk8-python3.14-npe2-0.10.0 \
  /nix/store/2kp9nqnzq3yxp6brcbgs44hn57dg4h66-typstwriter-0.3-dist \
  /nix/store/l9l071cxpykdbmjscvki0cxr0qpiv3fc-python3.14-npe2-0.10.0-dist \
  /nix/store/6qal01gyn7xbzr6g3jjzj1z0l2572z68-python3.13-spyder-6.1.6 \
  /nix/store/kl2jzdxc861zpm96jzfwmgiqps7kx4j5-python3.13-npe2-0.10.0-dist \
  /nix/store/j9nkwcpc83znqpdwxzcdlcvs2lpnig4y-python3.14-spyder-6.1.6 \
  /nix/store/1llrzpf0gr6rlnm3zkbz3knnxfmmb7xp-python3.14-napari-0.7.1-dist \
  /nix/store/g7ng6dxaj2rmy5q3afjl7psacnljxv6l-python3.13-superqt-0.9.0 \
  /nix/store/mqj5b763ndamwy38hbq8h7mjdpw0jg0i-python3.13-spyder-6.1.6-dist \
  /nix/store/fp2adwxq8x96f6dnjzqxzvxfbqn4p2xf-python3.14-spyder-6.1.6-dist \
  /nix/store/9lvs75b1x8qmhv1j2la9q0pds3pfyc3w-python3.13-napari-0.7.1 \
  /nix/store/l5l2a2l2fh2wk3qalvmakrll510rnybl-python3.14-napari-0.7.1-dist \
  /nix/store/79fdcfl7dsld9k2fr7hmq0jvyrlpgrw2-python3.13-magicgui-0.10.2 \
  /nix/store/m9zjk0cxcfg0qw970klbbpbf4hggf44r-python3.14-magicgui-0.10.2 \
  /nix/store/60h721r8hir6xm00r37myqvh9nv0n5zc-python3.14-spyder-6.1.6-dist
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/n0a08g5vz98hx8555ncgf16zvvmna9ri-python3.13-magicgui-0.10.2 \
  /nix/store/grzmrisc6kx6gl70mamdqnvsk09kc74j-python3.14-magicgui-0.10.2-dist \
  /nix/store/hkw642afz99xbhpgl49z12gmy35glw47-python3.14-superqt-0.9.0-dist \
  /nix/store/wn85w87vbi5j912qs0xikp76j31slx2x-python3.13-npe2-0.10.0 \
  /nix/store/b4hqi0lwk12jsfk1ypyz3b3lzhyl8iqg-python3.14-npe2-0.10.0 \
  /nix/store/c7la8sl7iqnclrllzskpphk3fvcdn7kb-python3.14-spyder-6.1.6 \
  /nix/store/lsgkaifcflp2l2cs7ipfl0m463nmn3n9-python3.14-magicgui-0.10.2 \
  /nix/store/zc3j16fffgwkp4ybgs0j4plf2i5623mf-python3.13-magicgui-0.10.2-dist \
  /nix/store/hgskx22010l3v7bbfkndkxw311w57l41-typstwriter-0.3 \
  /nix/store/5zx22w4aymy1i3lakvdfidr4pxz86kjv-python3.14-npe2-0.10.0-dist \
  /nix/store/88s6g5zlpc75m7jhnn6d2z1p9prxdp28-python3.13-napari-0.7.1-dist \
  /nix/store/9x7g9mj6yh0f928b51pfa0qxpp31nphb-python3.14-napari-0.7.1 \
  /nix/store/fw0cvhr2r4n4zh2g13gmksiw00sxdxcj-python3.13-npe2-0.10.0-dist \
  /nix/store/3vmbxl32kyyr1ibc7gjmmfwhbslkqai3-python3.14-superqt-0.9.0 \
  /nix/store/phd6lrrz5rha0hjqrx111qf98igbxxc6-python3.13-superqt-0.9.0-dist \
  /nix/store/wl4npim7q2knn3x1r33xxhwahihk8pqf-typstwriter-0.3-dist \
  /nix/store/v0fdv3d807n929phlx7h5pffqrhjgya7-python3.13-napari-0.7.1 \
  /nix/store/r2mbf0mzfqx9j6c54adzxmdq4yw0c8ql-sasview-6.1.1-dist \
  /nix/store/yf27gxvvg11a5r2r3m99akjqgnm4np2s-python3.13-spyder-6.1.6-dist \
  /nix/store/l8zyjsv2z151lfasbqfpyb5202ipm0ym-python3.13-superqt-0.9.0 \
  /nix/store/cikiik5cj34b6jl9xj1c0pbhqwpslrmf-python3.14-spyder-6.1.6-dist \
  /nix/store/isj19kc6p806yhizfzqyps6jy8bdph6b-python3.14-napari-0.7.1-dist \
  /nix/store/pkkr0i8z68wfanl7x2d82w02ija388cw-python3.13-spyder-6.1.6 \
  /nix/store/nwam6kr6pyz959ci07b5flq5nnjr3j6q-python3.14-napari-0.7.1 \
  /nix/store/6y8ivp154kbz7l0lhh9wiixs88ik3ndq-sasview-6.1.1 \
  /nix/store/2f8rzkb9hk9a6cc2m824kqpy4511ix2k-python3.14-spyder-6.1.6-dist \
  /nix/store/5pz4bggc91628265wxw4812l6jgzv4py-python3.14-spyder-6.1.6 \
  /nix/store/1z43df3c4nqh7fyg1y8n1f8whk4v57sy-python3.14-napari-0.7.1-dist
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/5kz6bciqnwqipibphwrqayrdk2s73nh4-python3.14-npe2-0.10.0-dist \
  /nix/store/p3i8liqp4mm4pqd3khk162schjasa7dr-python3.13-magicgui-0.10.2 \
  /nix/store/30kyx1sa8ls49pbdm5mabjx0cx35hjcq-python3.14-npe2-0.10.0 \
  /nix/store/vcclb6zyxw0drkxisx22kn4q28a2acmb-python3.13-magicgui-0.10.2-dist \
  /nix/store/hcvyfbvxf8jzzyx6v17yxrww9laraba9-python3.14-magicgui-0.10.2-dist \
  /nix/store/d7z23x8knv838x7s4p9jd2d2417z0sip-python3.14-superqt-0.9.0-dist \
  /nix/store/a4vgmpnaqw746gyk05kvaxwl0v3dx65f-python3.14-superqt-0.9.0 \
  /nix/store/mzpn4wfp8vrrl9y90h3i7jb70403ys8g-typstwriter-0.3-dist \
  /nix/store/62gsf5rscms1ik0w9kg4k83n2pkbjpaz-typstwriter-0.3 \
  /nix/store/ka4z7pnh5s6n9xd1ha5mh2vgygvk4h0v-python3.13-npe2-0.10.0-dist \
  /nix/store/6fzfnpbk4q9giln1c3nmhrc2q35018c1-python3.13-superqt-0.9.0 \
  /nix/store/n4bh6qqvwhj7g3r4f7wpyfwyzbkimv7c-python3.14-magicgui-0.10.2 \
  /nix/store/k84yjdy6fzbl19cls4pxmfpbrgyh6yla-python3.13-npe2-0.10.0 \
  /nix/store/sm5066zpnv0mnhajzanmc0208h13l3mi-python3.13-superqt-0.9.0-dist
```
---
### `x86_64-linux`

  :white_check_mark: 14 packages built:

- python313Packages.magicgui
- python313Packages.npe2
- python313Packages.spyder
- python313Packages.superqt
- python314Packages.magicgui
- napari
- python314Packages.npe2
- python314Packages.napari
- python314Packages.superqt
- python313Packages.napari
- python314Packages.spyder
- sasview
- typstwriter
- spyder

---
### `aarch64-linux`

  :white_check_mark: 14 packages built:

- python313Packages.magicgui
- python313Packages.npe2
- python313Packages.spyder
- python313Packages.superqt
- python314Packages.magicgui
- python313Packages.napari
- python314Packages.npe2
- napari
- python314Packages.superqt
- python314Packages.napari
- spyder
- typstwriter
- python314Packages.spyder
- sasview

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 7 packages built:

- python313Packages.magicgui
- python313Packages.npe2
- python313Packages.superqt
- python314Packages.magicgui
- python314Packages.npe2
- python314Packages.superqt
- typstwriter
