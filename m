From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aquamarine: 0.15.1 -> 0.16.0
Date: Tue, 03 Nov 2026 04:48:01 +0000
Message-ID: <582422.c6595710828@nixpkgs.nixlore.dev>
In-Reply-To: <582422@nixpkgs.nixlore.dev>
References: <582422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582422#issuecomment-6595710828
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`c964f36`](https://github.com/Defelo/nixpkgs-review-gha/commit/c964f36d2d5ccbcfdd64a50066f8f8db2ee54f2c))

Command: `nixpkgs-review pr 582422`
Commit: [`411736211b7e8b63714acd8d0f9769b23d96ac34`](https://github.com/NixOS/nixpkgs/commit/411736211b7e8b63714acd8d0f9769b23d96ac34) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/411736211b7e8b63714acd8d0f9769b23d96ac34..pull/582422/head))
Merge: [`c01051530c82c25c059b921aa0e0b0201d48cf21`](https://github.com/NixOS/nixpkgs/commit/c01051530c82c25c059b921aa0e0b0201d48cf21)

Logs: https://github.com/yzhou216/nixpkgs-review-gha/actions/runs/41575912923/attempts/1

Download packages from cache:

- `x86_64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/i011ng0c3b5dmmydbm8ar6m76j2va92z-hyprmoncfg-1.22.1 \
  /nix/store/q99yhj19jbix086m50l81aaklp4sd9k3-hdrop-0.7.9 \
  /nix/store/s7z11f03ap1926ryz131h07yd5b38kb5-hyprshot-1.3.0 \
  /nix/store/6npb6q3gdzapfirxk9sj5fxi4izakh2v-python3.14-hyprshade-5.0.0-dist \
  /nix/store/jwc8yhny09wzln5kq1j175dn49dk1vz3-hyprfocus-0.57.0 \
  /nix/store/cdg3mbp9r09gafbdmbyrq7grv4wkz659-hyprland-0.57.0-man \
  /nix/store/3d7a8gmmfn3dlcllzki5h7s9920wrjaa-aquamarine-0.16.0-dev \
  /nix/store/v6ppf8bjp0w1214rjfl1znb3h6hi140m-caelestia-shell-2.5.0 \
  /nix/store/jhaxiwsbxbyfbh90bi83h4cz3i3ilk1k-hyprpaper-0.8.5-debug \
  /nix/store/ivhwvsjzmryqnqgcm0jvc6g1pdr2rl52-hyprland-0.57.0 \
  /nix/store/nm3cxplmc9jvcggzgg8z7g0k911gwdnl-hyprtoolkit-0.6.0 \
  /nix/store/a04gclklwj2ynn5ml4fsncxih8q5rgvg-grimblast-0.1-unstable-2026-10-22 \
  /nix/store/wks54f08lxwi1szj3rfhpkavxny3ybj6-hyprshell-4.10.8 \
  /nix/store/f7gw44x01vl0lgm6gdiny79y3flkc5hc-csgo-vulkan-fix-0.57.0 \
  /nix/store/df8a93kvjw8qgjb6jl0i7j6kfb6j8ni5-hyprbars-0.57.0 \
  /nix/store/5jpjs24fd1yxwx0m6ndvh19kflak7w80-nwg-panel-0.12.3-dist \
  /nix/store/yiqlw3c6q13nmgfa65czkmc0sfv547c9-hy3-0.57.0 \
  /nix/store/y58k367dlr89xwz0w4ccp21r7v0pgcz5-python3.14-hyprshade-5.0.0 \
  /nix/store/wq6sjlnir2ay27xwkl8vkih685mvzid1-hyprpaper-0.8.5 \
  /nix/store/5g7ssanll8zi3gawwkn1cj9sninv9qbl-xdg-desktop-portal-hyprland-1.5.0-debug \
  /nix/store/mpj2ywnvkv7ckz4faiyq93yms2bjva2q-hyprshutdown-0.1.1 \
  /nix/store/0ikpsyawpwxw6c0cj99y6y0vk1rgjwzz-hyprpwcenter-0.1.2 \
  /nix/store/rly1lcwyira132n6ns370vkbxwd24zg5-hyprland-0.57.0-dev \
  /nix/store/whffjdgninlhhqs6l79w66z5776jl10c-xdg-desktop-portal-hyprland-1.5.0 \
  /nix/store/kf29frrx1r3dvi74n9znbkxhikq591pz-aquamarine-0.16.0 \
  /nix/store/vrrp5qpa55m151l64ry0zdcvh0q8gbfq-hyprlauncher-0.1.7 \
  /nix/store/nql8cihmc8i2cc4jn60ad0ni267008b8-hyprpolkitagent-0.2.0 \
  /nix/store/25g6xq6di3922y29pqibmv6xpb615pli-nwg-panel-0.12.3 \
  /nix/store/432aaj203k6a3m11b6k9r017fvzbpp16-aquamarine-0.16.0-debug \
  /nix/store/6gs3isz531dyillxl5ravx8mbnq6i9xq-hyprland-0.57.0-debug \
  /nix/store/by1gzz7mq1m4dhmm3dvbc0p3nvaz118m-borders-plus-plus-0.57.0 \
  /nix/store/7vszwaiarqh5464iwip9pc3wmvm3cc2g-hyprland-guiutils-0.2.2
```
- `aarch64-linux`
```shell
nix-store -r \
  --option binary-caches 'https://cache.nixos.org/ https://yzhou216.cachix.org' \
  --option trusted-public-keys '
    cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
    yzhou216.cachix.org-1:O7nGwQnLGGBGE8zYFMipVzPVN956FcV57y9SqwEP+O8=
  ' \
  /nix/store/y702jyc539xmjdlaxyz3j147w9594g6d-grimblast-0.1-unstable-2026-10-22 \
  /nix/store/hm1wh4y9i8dqfa6fg6lcw5n3q50ia0ak-hyprpaper-0.8.5 \
  /nix/store/vpbnqg1b2m70qn42h0nnnl3aas5jl992-aquamarine-0.16.0-dev \
  /nix/store/gjd00pbaywgzyvrw9p4a07cg555w0xrv-python3.14-hyprshade-5.0.0-dist \
  /nix/store/pridk1d1i8rgd7vh5xyf52bkxf2drsp9-hyprfocus-0.57.0 \
  /nix/store/qyf4bh4vgyqb6mqbwpsv82p5npsx5a0g-hyprshot-1.3.0 \
  /nix/store/9lvv6sva2wb7kw8gx7zl82akankdirpk-aquamarine-0.16.0 \
  /nix/store/4frjwjj2qvva5537wh1q9540g9crizam-csgo-vulkan-fix-0.57.0 \
  /nix/store/q551p6ji43hpvv1dhnq5zx2q60fppz4c-borders-plus-plus-0.57.0 \
  /nix/store/hna80a6dli3rwll2lfaalwvrcwks48wv-hyprbars-0.57.0 \
  /nix/store/1gdbvq1qfahzwkrb2x1gwyillp516srx-hyprtoolkit-0.6.0 \
  /nix/store/ljnf905p03v5xs9snfn736f3svn8l35r-hyprmoncfg-1.22.1 \
  /nix/store/ar0b9iaf3plnrlhjmnnk89bk5myvlm07-hyprland-0.57.0-debug \
  /nix/store/r962w1jglyp2vas91192hil2g6zc4g5z-hyprland-0.57.0 \
  /nix/store/4l2y61xpysvncxnz9fc9gap8r1gbyjzj-hyprland-0.57.0-dev \
  /nix/store/zznfx1iv3mfkbaclkpc5xzb55k40wvcq-hyprpolkitagent-0.2.0 \
  /nix/store/nkwwz5jk233902hn13mbdynkfca2j5f5-hyprland-0.57.0-man \
  /nix/store/a6brvy6c41wiwhgqmwp10aqy28lgiq5n-caelestia-shell-2.5.0 \
  /nix/store/fqs8n85lrpgzx811yf7ds4yaq3z4zvyi-hyprshell-4.10.8 \
  /nix/store/fr725j1bdn5kcf5kr09kcs8jcagxb5zw-nwg-panel-0.12.3-dist \
  /nix/store/lwc6sb2ibdlrarfrfrximank6093b0rj-hyprpwcenter-0.1.2 \
  /nix/store/xdgd7bv8b63xbdnvy0l8x7nj3i1qv0w5-aquamarine-0.16.0-debug \
  /nix/store/3j8ccgm3jks6ikkvll0pnalhsk5vizak-python3.14-hyprshade-5.0.0 \
  /nix/store/x00yb24dy5iw6xy04n85zigayrld3c50-nwg-panel-0.12.3 \
  /nix/store/dk34yjw050y85ivc96i84jynkdwz6m65-hyprshutdown-0.1.1 \
  /nix/store/dcllgqbs011b8mnpxb9iairb2ih40qg8-hyprlauncher-0.1.7 \
  /nix/store/q7741zk0v2jnnnqd02ki362p1vq3szky-xdg-desktop-portal-hyprland-1.5.0 \
  /nix/store/ia62gqp7qvbci7a9niy4j76cnyxngrcd-xdg-desktop-portal-hyprland-1.5.0-debug \
  /nix/store/9628w0mmvp2fz1cc671jzvhykbcvbqx9-hyprland-guiutils-0.2.2 \
  /nix/store/mwbjmv6avkc0kki47dqkdcjp4xxf0gzk-hy3-0.57.0 \
  /nix/store/pcb6nksczd27qal61m89l8zg4lia9nnh-hyprpaper-0.8.5-debug \
  /nix/store/hwa689idcxr9z7w22fh8k0fkaq4fzaq0-hdrop-0.7.9
```
---
### `x86_64-linux`

  :x: 7 packages failed to build:

- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtasking
- hyprlandPlugins.imgborders

  :white_check_mark: 23 packages built:

- aquamarine
- hdrop
- hyprland
- hyprland-guiutils
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprfocus
- hyprlauncher
- hyprmoncfg
- hyprpaper
- grimblast
- hyprpolkitagent
- hyprshade
- hyprpwcenter
- hyprshot
- hyprshutdown
- hyprtoolkit
- hyprshell
- xdg-desktop-portal-hyprland
- nwg-panel
- caelestia-shell

---
### `aarch64-linux`

  :x: 7 packages failed to build:

- hyprlandPlugins.hypr-darkwindow
- hyprlandPlugins.hypr-dynamic-cursors
- hyprlandPlugins.hyprgrass
- hyprlandPlugins.hyprspace
- hyprlandPlugins.hyprsplit
- hyprlandPlugins.hyprtasking
- hyprlandPlugins.imgborders

  :white_check_mark: 23 packages built:

- aquamarine
- hdrop
- hyprland
- hyprland-guiutils
- hyprlandPlugins.borders-plus-plus
- hyprlandPlugins.csgo-vulkan-fix
- hyprlandPlugins.hy3
- hyprlandPlugins.hyprbars
- hyprlandPlugins.hyprfocus
- hyprlauncher
- hyprmoncfg
- hyprpaper
- hyprpolkitagent
- grimblast
- hyprshade
- hyprpwcenter
- hyprshot
- hyprshutdown
- hyprtoolkit
- hyprshell
- xdg-desktop-portal-hyprland
- nwg-panel
- caelestia-shell
