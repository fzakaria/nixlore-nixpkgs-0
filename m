From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] freerdp: 3.33.0 -> 3.33.1
Date: Tue, 17 Nov 2026 14:21:30 +0000
Message-ID: <589493.c6950737954@nixpkgs.nixlore.dev>
In-Reply-To: <589493@nixpkgs.nixlore.dev>
References: <589493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589493#issuecomment-6950737954
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`624a2c3`](https://github.com/Defelo/nixpkgs-review-gha/commit/624a2c3d2cfeaf2d4263ff894a3558f5bab91778))

Command: `nixpkgs-review pr 589493`
Commit: [`7cd3b8d5f8d174b04a77785f7c4d0cfe7ba8e5e5`](https://github.com/NixOS/nixpkgs/commit/7cd3b8d5f8d174b04a77785f7c4d0cfe7ba8e5e5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7cd3b8d5f8d174b04a77785f7c4d0cfe7ba8e5e5..pull/589493/head))
Merge: [`70156a9a6020eb441410fb3ae1fd544e3af84ae8`](https://github.com/NixOS/nixpkgs/commit/70156a9a6020eb441410fb3ae1fd544e3af84ae8)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/44096739940/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/d5gc8hpcdr87j6ivphjk908l87m8rs3f-xwayland-run-0.0.6 \
  /nix/store/zzrwggx1jn9w6nvxfjwwfg8jkgnrrip3-krdp-6.6.6-dev \
  /nix/store/4sk7qcqff7g5lg0rzba1j0wbrgrnsnd9-phosh-0.54.0 \
  /nix/store/mpv86pvv99ipnvdy5bpifhxpm0fp23k4-xwayland-run-0.0.6-man \
  /nix/store/21vdpmgr1w36b9v0w6xviqfdz9n0h4r6-winboat-0.9.0 \
  /nix/store/9s2zxnbfgpqwsd7wvqcz5g6f4vlfkwxb-medusa-2.3 \
  /nix/store/ij8g7m7wa48p7di1n1mc3rs9jd6cz1rd-gnome-remote-desktop-50.2 \
  /nix/store/b677l6k370ammjfgfw0wlw9q1yrwgv1c-gnome-control-center-50.4-debug \
  /nix/store/dm8sqhrnigbsh5yllgvz3rdjk6cc7m0j-krdc-26.04.3-devtools \
  /nix/store/92rrflskzfgmjwj8kyf28czp8gp10di1-phosh-mobile-settings-0.54.0 \
  /nix/store/4jgk3afw3vzj7v3qzd0xnm4syskiiin0-weston-15.0.1 \
  /nix/store/7g00mgzwflbx7gw462r3arpw2fr9wbfh-krdp-6.6.6-debug \
  /nix/store/j7ns9vrywc1bvzfv5x9j0ikw8pax56fb-brutespray-2.6.1 \
  /nix/store/i1qn2r8qrjn7d8629vqw0bl76sxc5z3q-crowbar-unstable-2020-04-23-dist \
  /nix/store/rly0kgnkd029hq80n5bb920nh8nfq463-krdc-26.04.3 \
  /nix/store/336fqgi22k8wgvikf9s8a1rn7sq56yl2-krdp-6.6.6-devtools \
  /nix/store/f25aby4iad93xcg2rr4f0pi3cv7v7bag-medusa-2.3-man \
  /nix/store/12bllcqypj9w210w56ipv0hpl5jxwq6m-x11docker-7.8.0 \
  /nix/store/r8anngw3sq1rqyyggqcvqsfr7q2yby6j-guacamole-server-1.6.0-unstable-2025-06-29 \
  /nix/store/qia93kygfp3gixnj21z3x2glpx9zsrfg-krdp-6.6.6 \
  /nix/store/lps5h51r8frb0cy7y31rksgn6m2jqbz5-krdc-26.04.3-dev \
  /nix/store/qjhd66pjablinm6031c6x8km37sp12b3-gtk-frdp-0-unstable-2026-07-24 \
  /nix/store/brjlqfnsq1qbgbzf502h2rbzxydxa0i4-gnome-connections-50.0 \
  /nix/store/5a859n686hzifqdpvd8jl1xp7b0hyjmj-remmina-1.4.43 \
  /nix/store/l1qv971fbcg5zidr2j1w2w6gdkdfp0vn-crowbar-unstable-2020-04-23 \
  /nix/store/vdhyy9qxkmc8bcj7igda0nb6qh1mzkm4-freerdp-3.33.1 \
  /nix/store/d7h44fhj58vlnfvmc2y1jby626iy8yc6-krdc-26.04.3-debug \
  /nix/store/dvqy4z5q5zwm2nzs93wshav2p048wssd-gnome-control-center-50.4
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://gradient.c3d2.de/cache/nixpkgs-review-gha' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    gradient.c3d2.de-nixpkgs-review-gha:pXOmxNfDINod6RrtP069IQ9kXBga6IAz5K0PvUl7jLM=
  ' \
  /nix/store/4j61dpqxbgfvq1fp4nmhzx5i1c15vgav-weston-15.0.1 \
  /nix/store/s8cgj4489mhrahqd4j5dbfw3dhgjg7fz-krdc-26.04.3-devtools \
  /nix/store/is0k71w6vjcrcf29qw59ni7gz7vvbq8g-krdp-6.6.6-debug \
  /nix/store/6wyfbg91z2rdi121mr2almx3bmwq7w7h-xwayland-run-0.0.6 \
  /nix/store/r7j7lw9q0mssw1njga5nrgwz4visrs4m-phosh-0.54.0 \
  /nix/store/s8pig5jb4kqig3ds0nqm0mxhnx6krqww-gnome-control-center-50.4-debug \
  /nix/store/nk5miwc4ggq851nlr65r9ib14kn0d4pd-medusa-2.3 \
  /nix/store/g7hgdw75gb46mhf7xy8q09nyg9kxjmdx-krdc-26.04.3-dev \
  /nix/store/7k36axr30b41q0rfw9hg8b3069scxvg9-krdc-26.04.3 \
  /nix/store/0rif2gyr3fd8b6qni9bhp1wy9g16bz30-krdp-6.6.6 \
  /nix/store/sjba3bm36bn9rvdri8iv93mwm7fjf87x-freerdp-3.33.1 \
  /nix/store/0fi01dphgz31xr2qnv8029pvpgg8afxq-gnome-control-center-50.4 \
  /nix/store/q0wh0ywn5h2iv458flif83bxyfrp6w4d-medusa-2.3-man \
  /nix/store/7ibspkvracppqhk12dl3qgv7v8266b8j-phosh-mobile-settings-0.54.0 \
  /nix/store/gdgxzdw5xkivglasjjiijzh0k1zkfbiv-krdp-6.6.6-devtools \
  /nix/store/5lvdqn2nwng6ksgw58rvzqw2xcsv6qda-gnome-remote-desktop-50.2 \
  /nix/store/bzrgyn1r4n2wkfwlp7fs1pdjdlr4ixdm-remmina-1.4.43 \
  /nix/store/jvf7gb0gbshbis8wyvy9qk40sz9lmbgy-x11docker-7.8.0 \
  /nix/store/972balx2vrkigk9ikd062szv259rwfmk-crowbar-unstable-2020-04-23 \
  /nix/store/7vffwa8q35gwjacjcn92gkvg5c7s1pgq-brutespray-2.6.1 \
  /nix/store/26rgbqrlg7gk45m8myzlzji4p210ryff-krdc-26.04.3-debug \
  /nix/store/vpisy9rxsvcziw6ddp98by98a9n7h578-gtk-frdp-0-unstable-2026-07-24 \
  /nix/store/75ckqmfms23g8d8nbr2jqkdi7lnm1if6-crowbar-unstable-2020-04-23-dist \
  /nix/store/hyambm6mmknvqxajdq0j9hw4320dqdzx-xwayland-run-0.0.6-man \
  /nix/store/6jjmjs4387cld9kkjc01d48bgiim0kpl-gnome-connections-50.0 \
  /nix/store/6x3adbxxad1sq3jla6iqnz47whfkm4d7-krdp-6.6.6-dev
```
---
### `x86_64-linux`

  :white_check_mark: 18 packages built:

- freerdp
- brutespray
- gnome-connections
- gnome-remote-desktop
- gtk-frdp
- crowbar
- guacamole-server
- gnome-control-center
- medusa
- kdePackages.krdp
- kdePackages.krdc
- remmina
- weston
- winboat
- phosh
- xwayland-run
- phosh-mobile-settings
- x11docker

---
### `aarch64-linux`

  :white_check_mark: 16 packages built:

- freerdp
- gnome-connections
- brutespray
- gnome-remote-desktop
- gtk-frdp
- crowbar
- kdePackages.krdc
- medusa
- kdePackages.krdp
- gnome-control-center
- remmina
- weston
- x11docker
- xwayland-run
- phosh
- phosh-mobile-settings
