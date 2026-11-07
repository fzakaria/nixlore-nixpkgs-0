From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.setuptools-gettext: 0.1.19 -> 0.1.20
Date: Sat, 07 Nov 2026 07:23:36 +0000
Message-ID: <584253.c6703878263@nixpkgs.nixlore.dev>
In-Reply-To: <584253@nixpkgs.nixlore.dev>
References: <584253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584253#issuecomment-6703878263
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`fc5210b`](https://github.com/Defelo/nixpkgs-review-gha/commit/fc5210b67d9381cd3b3dd1e3adb34d9e758fd7e2))

Command: `nixpkgs-review pr 584253`
Commit: [`3741bf2d0176d5735e2ce7fa676e0d646460cdb5`](https://github.com/NixOS/nixpkgs/commit/3741bf2d0176d5735e2ce7fa676e0d646460cdb5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3741bf2d0176d5735e2ce7fa676e0d646460cdb5..pull/584253/head))
Merge: [`327165a8296910e188eac62c826516f5ca732daf`](https://github.com/NixOS/nixpkgs/commit/327165a8296910e188eac62c826516f5ca732daf)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/42349518361/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/lynvzxbv5lakaizlg7airnvbividkmcy-python3.14-breezy-3.3.21 \
  /nix/store/52s8amvbgiqm8zy0p8klgl9gzwq3zn4x-nix-prefetch-bzr-26.11 \
  /nix/store/f5kp311rdk1hl6yg3wcvj73bk8imng1a-python3.14-check-manifest-0.51-dist \
  /nix/store/8smz5y1rha1b16532g8svmqv7mlvgqhy-nix-update-source-0.7.0 \
  /nix/store/csfigzgqlp1cgj1dgyaizjwp42fbbjgn-python3.14-check-manifest-0.51 \
  /nix/store/kvcdy946dl7qqygyfisbah4590h35529-devpi-client-7.2.1-dist \
  /nix/store/47f7kf15p5daswp3y692a020cn3pgdrw-python3.13-check-manifest-0.51-dist \
  /nix/store/450ndd0ag0frii885xy8hixcin4g3i08-python3.14-breezy-3.3.21-dist \
  /nix/store/cwn07yhaays61h116s38j4gdyq6sp4b0-python3.14-breezy-3.3.21 \
  /nix/store/yy2g9ypcvdm06crzv5rg4ci3xrpg76hb-python3.13-breezy-3.3.21 \
  /nix/store/pjc94fraiswjxipbryyx6m0y9bhmph6f-luarocks-packages-updater-0.0.1-dist \
  /nix/store/25indwa95ayc3g2x7ibbak44vxy0cxwq-python3.14-setuptools-gettext-0.1.20-dist \
  /nix/store/66wpmx9jfdms5i871bhcskkabr4932as-nix-update-source-0.7.0-dist \
  /nix/store/8a6d76cs9mvgvs5s8a3ag468ayvv3mbw-nix-prefetch-scripts \
  /nix/store/qabr11w664hi6yv20wwlqb5d5hszbiby-luarocks-packages-updater-0.0.1 \
  /nix/store/nhj7y57gidi2zdgvbl19nvqav4grwrfz-python3.13-breezy-3.3.21-dist \
  /nix/store/3h3j40i4wqj0pvj56lxdmr516i7x6n9h-variety-0.9.0-b1-dist \
  /nix/store/kyklcv2b1m1gg8m35pwpjm3gksf2rk81-devpi-client-7.2.1 \
  /nix/store/zbjlxpz7yp893bi9vmzkir2n1lqskhvs-python3.13-check-manifest-0.51 \
  /nix/store/kcz3criawgbkrwwqgjycn717l2pz2lpd-cabal2nix-2.21.3 \
  /nix/store/vcrjkpail4bgg1wwprqlzqpjqhl1fiw2-python3.13-setuptools-gettext-0.1.20-dist \
  /nix/store/h2lssrldmddqgz56cann9sxi98pq6zv8-variety-0.9.0-b1 \
  /nix/store/15kgkqn67a5gd99sbvk2kq8b9i3ij1wl-flatpak-builder-1.4.10 \
  /nix/store/av0w8frfpl3q24vjzddp1f3j9dqq7rfl-python3.14-setuptools-gettext-0.1.20 \
  /nix/store/9rxw0x88qcbmvkiki4qvr67463npkddl-vcs2l-1.1.7-dist \
  /nix/store/caxbpk0mpyiyvadssypddx98alf1vb5q-hydra-0-unstable-2026-11-03 \
  /nix/store/cyy72an1qcg0s7jms1w3j7wp2rkr7apg-devede-4.22.1 \
  /nix/store/04w2qf95yy5nww7cq8rcdfqlb7p4j1f1-python3.13-setuptools-gettext-0.1.20 \
  /nix/store/b08b4qg30l4b78gjfgn9j7163yfjzfz7-zenmap-7.991 \
  /nix/store/jclk9sp6nv4ia2l5n1p7497r9di8lbam-vcs2l-1.1.7 \
  /nix/store/llqia42fq295lknkp65hnpk3qi80b5s6-silver-platter-0.8.4 \
  /nix/store/zisxynkvwn5q5j2n4rnkbiv60f0rm2a5-python3.14-breezy-3.3.21-dist \
  /nix/store/y08c7pbin5w4lpq2jg75li1jpwh78mbg-flatpak-builder-1.4.10-installedTests \
  /nix/store/x5590rrgv68sk8k06dmvhayxd5cx1mv7-zenmap-7.991-dist \
  /nix/store/fv72sj7y7i3zqk536jhj4326y02g0d0c-devede-4.22.1-dist \
  /nix/store/n4y4qp8whwcrlm7cvnjm617f9mllfjqj-flatpak-builder-1.4.10-man \
  /nix/store/vqg591711nw2hgnvnd9ymcaqxddbnbrj-flatpak-builder-1.4.10-doc \
  /nix/store/484rsw9sb49ig2l6kgjfa20cdvsflydr-hydra-0-unstable-2026-11-03-doc
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/nxqd3cvp77f70h10zsm422npkgxx5dh2-python3.14-check-manifest-0.51 \
  /nix/store/b4cfhcb48h2p00qz911q5k3hjy0r203b-variety-0.9.0-b1 \
  /nix/store/mcrcyqg9lp9n2yi3a4wi0gzb9r3k8r8c-python3.13-setuptools-gettext-0.1.20 \
  /nix/store/cr00vailsip2l9pyhiqnjv7ycd923n30-devede-4.22.1-dist \
  /nix/store/wcc4gjscnyksmr76s125c6m6dyk58b28-python3.13-check-manifest-0.51 \
  /nix/store/66nspavgznhgcbm1mj6xvk7vijppyb9w-hydra-0-unstable-2026-11-03-doc \
  /nix/store/lwiqig61mghpnhzpggzbdsznmbc461kq-variety-0.9.0-b1-dist \
  /nix/store/zbaiavpmxy16649rbfy0j8hjxw2kgxfx-devpi-client-7.2.1 \
  /nix/store/snvms5d5da593ydvgc88mfb47iw0lfp3-python3.14-breezy-3.3.21-dist \
  /nix/store/8bygg6c5lcvabwq5w0igz9fdn9z1wxij-python3.13-breezy-3.3.21-dist \
  /nix/store/69h2v8j5az7afa0x5zdf22p2g8ljjrv9-python3.14-setuptools-gettext-0.1.20-dist \
  /nix/store/adpbmrma1kj5g4fnc5rfnh46bjx85qfy-vcs2l-1.1.7 \
  /nix/store/bcil5k1b1gnzfgr7f8asdma8k1v86k7c-flatpak-builder-1.4.10-doc \
  /nix/store/hlsg5llyx5vv0y60fn2i02b0nscwza9x-python3.14-breezy-3.3.21 \
  /nix/store/hab9wwr9rl1gfxq4dib9mm92klaq953f-devede-4.22.1 \
  /nix/store/l2fj96mnylgs0178shsnqqm5yn704jv1-cabal2nix-2.21.3 \
  /nix/store/b5035cz2z09asrbp01mlrf1adwj5i6yh-python3.13-breezy-3.3.21 \
  /nix/store/9q670b980dqyc14bzp7wwvwggmzl4p03-flatpak-builder-1.4.10-installedTests \
  /nix/store/zj2m9dj8ych9ks3rqad749q2m2x3wpns-python3.14-breezy-3.3.21-dist \
  /nix/store/sjyr34yhfp04kwf2m9jb8crbd4pjg5z4-zenmap-7.991-dist \
  /nix/store/bj06k2g88ig0sryqjpvy2676d76n10ik-zenmap-7.991 \
  /nix/store/355inrqjz8324hx4p0g7bpi5zm2rgjfc-python3.14-breezy-3.3.21 \
  /nix/store/jg24bbz733w2i03hzh3k2imqcvqr6id8-python3.14-setuptools-gettext-0.1.20 \
  /nix/store/xlzzzdydm1l5frb73rkbcf4vyzqkk3q4-hydra-0-unstable-2026-11-03 \
  /nix/store/bphq11jbfrim2fb3fv59756rl1dvrpjc-luarocks-packages-updater-0.0.1-dist \
  /nix/store/9apwjd54wb1bwzamd35gl5h2ffr8xbkl-python3.14-check-manifest-0.51-dist \
  /nix/store/8qg7qwq1bsj5ws17dxaq8yhjp8ibhvxn-nix-update-source-0.7.0 \
  /nix/store/3apsb7b0mm925b0dggq6isznvhk95jfa-python3.13-check-manifest-0.51-dist \
  /nix/store/3a1vxf8cv2l19amqc9wxym6m99zqg5zb-nix-prefetch-bzr-26.11 \
  /nix/store/k2bw4fh27c1fkx4m6llqy2dpqhrsmmj1-luarocks-packages-updater-0.0.1 \
  /nix/store/aqs3xb0h74wz8g2fqhv6njcnqas06w1z-devpi-client-7.2.1-dist \
  /nix/store/nm7vmi277pglm8vz0sx5pqjk6v4kzpwd-vcs2l-1.1.7-dist \
  /nix/store/byb7pgpw1bw4x5ndxpjcf4hy6xb8vpyj-nix-update-source-0.7.0-dist \
  /nix/store/b0xg5hxh48xfsm8nnwsrndkwmh8zypfn-flatpak-builder-1.4.10-man \
  /nix/store/qcml47h5x591dcqqk22kk27fl3yj6kpl-silver-platter-0.8.4 \
  /nix/store/mav3kda3m5dird256jbsz8b4v0y5y20k-python3.13-setuptools-gettext-0.1.20-dist \
  /nix/store/zjkhsih8zx3viblvyyd5dpibrfp57czh-nix-prefetch-scripts \
  /nix/store/si2m0w12qibqcpf0pniqymx9d4528i2c-flatpak-builder-1.4.10
```
- `aarch64-darwin`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/40qclv4r22vqqsnrx1knv2vv2rxsdsb7-python3.13-check-manifest-0.51-dist \
  /nix/store/bjxbljg633hr4rf3f3cx9w7rp3i0skk0-python3.14-breezy-3.3.21 \
  /nix/store/dw90m55a21v92hcyr2x98d7by079fzbk-python3.14-breezy-3.3.21-dist \
  /nix/store/ax18f77sfc08bcmf6myi7g7cs015vvqz-python3.13-breezy-3.3.21-dist \
  /nix/store/kps9pna2s2j9aib0s06c2swzhja25pym-python3.14-breezy-3.3.21 \
  /nix/store/rmbmmdpxfxjiwvqvahi8y51al9frc45g-python3.14-breezy-3.3.21-dist \
  /nix/store/55l6qh4k2ffmm8yihr9afg0mffp1wbas-python3.13-breezy-3.3.21 \
  /nix/store/25dw5lk811yn9n8s1y8iwzciry6j43cj-devpi-client-7.2.1 \
  /nix/store/31kwyfls19kksmakzfdw9r8ny4683wz6-vcs2l-1.1.7 \
  /nix/store/ziyd2zqvwm7idrnbpmkv2wm3f3hpnmrf-vcs2l-1.1.7-dist \
  /nix/store/ysm6kvq3w9mg4fkdrwrfavahna9rvhd6-luarocks-packages-updater-0.0.1-dist \
  /nix/store/5iaaphnccwm45cga1ygmdxfnr7bpiywq-python3.14-check-manifest-0.51 \
  /nix/store/k7imavfvq1p1zyszm5gg5iqsgyagwh1l-luarocks-packages-updater-0.0.1 \
  /nix/store/pplmzwihq7imk3n5alh257rvk5kw8zw4-python3.13-check-manifest-0.51 \
  /nix/store/z8h2dkhxncv85y7kvsg658gv8gm6xjsg-nix-prefetch-scripts \
  /nix/store/2ddd0zwr03yp8mrm1xr5zd4biwpd7pjp-nix-update-source-0.7.0-dist \
  /nix/store/jnigrpny64maavnj781fbwnll2y3y0y8-python3.14-setuptools-gettext-0.1.20-dist \
  /nix/store/944fh4yig52d92hsz1xy6mxfc3yi9rgd-nix-prefetch-bzr-26.11 \
  /nix/store/n87xvfhyjw0jgqnzfx2scrnlw0rv8g90-python3.14-check-manifest-0.51-dist \
  /nix/store/99j1bxv1scddjsfx79dsnyil224r2pz9-devpi-client-7.2.1-dist \
  /nix/store/9lix41cakqxkjzy9xz08lf27km3pwvd9-python3.14-setuptools-gettext-0.1.20 \
  /nix/store/zh29sgh31znmh93rs9pw54df0n2jrzc5-silver-platter-0.8.4 \
  /nix/store/22rdyfrwpfbmdmj5h6inxhc9x1xkhk2m-nix-update-source-0.7.0 \
  /nix/store/gj6fbf3wx728gpyjabq7kgvgq1m2qn8d-python3.13-setuptools-gettext-0.1.20-dist \
  /nix/store/ydjq6hiaxnxcvb3an0a37i0blg4nfj09-python3.13-setuptools-gettext-0.1.20 \
  /nix/store/bli4adx5ja33hrv409ji1z59481my9cp-cabal2nix-2.21.3
```
---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.silver-platter
- python313Packages.silver-platter

  :white_check_mark: 20 packages built:

- breezy
- devpi-client
- cabal2nix
- devede
- flatpak-builder
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- luarocks-packages-updater
- hydra
- python313Packages.setuptools-gettext
- python313Packages.breezy
- python314Packages.breezy
- python314Packages.check-manifest
- python314Packages.setuptools-gettext
- python313Packages.check-manifest
- silver-platter
- vcs2l
- zenmap
- variety

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.silver-platter
- python314Packages.silver-platter

  :white_check_mark: 20 packages built:

- breezy
- devpi-client
- devede
- cabal2nix
- flatpak-builder
- nix-prefetch-bzr
- luarocks-packages-updater
- nix-update-source
- nix-prefetch-scripts
- python313Packages.breezy
- python313Packages.setuptools-gettext
- python313Packages.check-manifest
- python314Packages.breezy
- python314Packages.check-manifest
- python314Packages.setuptools-gettext
- silver-platter
- vcs2l
- zenmap
- variety
- hydra

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- python313Packages.silver-platter
- python314Packages.silver-platter
- zenmap

  :white_check_mark: 15 packages built:

- breezy
- cabal2nix
- devpi-client
- luarocks-packages-updater
- nix-prefetch-bzr
- nix-prefetch-scripts
- nix-update-source
- python313Packages.breezy
- python313Packages.check-manifest
- python313Packages.setuptools-gettext
- python314Packages.breezy
- python314Packages.check-manifest
- python314Packages.setuptools-gettext
- silver-platter
- vcs2l
