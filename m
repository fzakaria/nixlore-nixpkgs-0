From: "cameronraysmith" <cameronraysmith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.gst-python: disable tests on darwin
Date: Wed, 29 Oct 2025 15:30:35 +0000
Message-ID: <456547.c3462264786@nixpkgs.nixlore.dev>
In-Reply-To: <456547@nixpkgs.nixlore.dev>
References: <456547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456547#issuecomment-3462264786
X-GitHub-Login: cameronraysmith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456547`
Commit: [`2e72b7363af18f393e7304d9f5405de0b49040b1`](https://github.com/NixOS/nixpkgs/commit/2e72b7363af18f393e7304d9f5405de0b49040b1) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2e72b7363af18f393e7304d9f5405de0b49040b1..pull/456547/head))
Merge: [`263dc3e78fb72a508f7fa393d024eb86cb8b2ca9`](https://github.com/NixOS/nixpkgs/commit/263dc3e78fb72a508f7fa393d024eb86cb8b2ca9)

Logs: https://github.com/cameronraysmith/nixpkgs-review-gha/actions/runs/18910732572

Download packages from cache:

- `aarch64-darwin`
```shell
nix-store -r --add-root nixpkgs-pr-456547-aarch64-darwin \
  --option binary-caches 'https://cache.nixos.org/ https://cameronraysmith.cachix.org' \
  --option trusted-public-keys '
  cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
  cameronraysmith.cachix.org-1:aC8ZcRCVcQql77Qn//Q1jrKkiDGir+pIUjhUunN6aio=
  ' \
  /nix/store/hxqhqsbz5wm7vqzkn4pvwfipqc01nqzw-python3.13-beets-2.5.1 \
  /nix/store/cvhs08mnnsrnwp50yp8szwrhayckjaih-python3.13-beets-2.5.1-dist \
  /nix/store/g9sfqzijpwq0mwmvf4ad5i7lkkmr0l0a-python3.13-beets-2.5.1-doc \
  /nix/store/gw2yb8990r9jzbl33b9sjsq7s9bz5689-python3.13-beets-2.5.1-man \
  /nix/store/s3f5p218q5pjg7dc52g9mdd5plfcl8s4-mediagoblin-0.14.0 \
  /nix/store/8qnmnd8dzi5wg67blk07x4xnm4qlaa6f-mediagoblin-0.14.0-dist \
  /nix/store/jwl319i7i2ssb9a6gpmxg1shlz3x0l4w-mopidy-bandcamp-1.1.5 \
  /nix/store/9clbg304v8nbpb31iq3m8b794f5zq5ri-mopidy-bandcamp-1.1.5-dist \
  /nix/store/p85v818r2h90w7vxfws52lkkz14ri0y3-mopidy-iris-3.70.0 \
  /nix/store/r2vy2h2x9f8csci83iw9sd4g42wxgq6g-mopidy-iris-3.70.0-dist \
  /nix/store/2sl80xrx42667hvy6i055aq47nspaj9x-mopidy-jellyfin-1.0.6 \
  /nix/store/6qzn578yyx0zhzb3adr192mdrqsi0jgk-mopidy-jellyfin-1.0.6-dist \
  /nix/store/bwrlgsmn7kzyryvdqvf3513l71zsssgj-mopidy-listenbrainz-0.3.0 \
  /nix/store/rl7fr4np2xxa0kxwf4ckkbcsxklk7cfx-mopidy-listenbrainz-0.3.0-dist \
  /nix/store/2nksf2yzxl7n8k2s1y992yzgb1njad15-mopidy-local-3.3.0 \
  /nix/store/01z2mpzgginfmqrrhd1j7d8f53gkydrc-mopidy-local-3.3.0-dist \
  /nix/store/r1ap6453yaxh65b7prvn8l7wcwhp4jbg-mopidy-mopify-1.7.3 \
  /nix/store/5q8a1iv44rk4x7vxi3rxqaqnk1yg7zgx-mopidy-mopify-1.7.3-dist \
  /nix/store/fnp76kfp7rfpb0jra5y6pc126540y2cm-mopidy-mpd-3.3.0 \
  /nix/store/smv56i2xvgb45aibwarvpldr7v74pnps-mopidy-mpd-3.3.0-dist \
  /nix/store/ms94m6jznykmp9al1bfxcn31xslv61c9-mopidy-mpris-3.0.3 \
  /nix/store/abbp9gcmqj9v9znn36ws4i3lpnl6kyss-mopidy-mpris-3.0.3-dist \
  /nix/store/qn9i6sf7v5qy23mdcpm82shs530vy73d-mopidy-muse-0.0.33 \
  /nix/store/wr39h4ssspwplbbxpvx9l7mjibvhdlq1-mopidy-muse-0.0.33-dist \
  /nix/store/cxxan3v823vfywph17ilzkb605nkxf0s-mopidy-musicbox-webclient-3.1.0 \
  /nix/store/lb8msgv5q1rw4ysfzvhw1imm0n842r11-mopidy-musicbox-webclient-3.1.0-dist \
  /nix/store/a7s727i8gi3yhhg2ib05ik3ssz9dwn2n-mopidy-notify-0.2.1 \
  /nix/store/ykcqsx4n0yn5x28fhgl1cijj6kwamsza-mopidy-notify-0.2.1-dist \
  /nix/store/cd2jnzphapx966j86wh7rahhalylkcx9-mopidy-podcast-3.0.1 \
  /nix/store/3cxh4acvgyi8g9kkc99ys3lpswwfj5ac-mopidy-podcast-3.0.1-dist \
  /nix/store/pdsvc7jv1f6r1hzbcryyz5vqk827xzkc-mopidy-scrobbler-2.0.1 \
  /nix/store/s905z26g0zkvbrdf0d0dcznrvip2bv9b-mopidy-scrobbler-2.0.1-dist \
  /nix/store/8i3mxd7sw18bxv7jzgrxrb0a0l73plk9-mopidy-somafm-2.0.2 \
  /nix/store/r161578bjbp41v0n1nkdjwsicj4074x7-mopidy-somafm-2.0.2-dist \
  /nix/store/mis85jbsw1vmv5sy7d6z0vbl9v5fygbs-mopidy-soundcloud-3.0.2 \
  /nix/store/fdh7bvvan6hg8mgqb1qlswwmhl9xh4kl-mopidy-soundcloud-3.0.2-dist \
  /nix/store/qcz6w4kv25jkaw7arqrphnpikd1ycr2m-mopidy-spotify-5.0.0a3 \
  /nix/store/pwn45jfxnl9zw0rm8pcfp7hrzm57n82v-mopidy-spotify-5.0.0a3-dist \
  /nix/store/87n23bja3mb5gf31d1nwgczp3pxdn3d7-mopidy-subidy-1.0.0 \
  /nix/store/bws0djkzpp5xwps4fqmysn4wzcxymrjx-mopidy-subidy-1.0.0-dist \
  /nix/store/m2bc138caki6jbmjwyg81jpm4xldl0xn-Mopidy-Tidal-0.3.11 \
  /nix/store/cmp2rbkn5sk9jp5nljiv18id254dj3q0-Mopidy-Tidal-0.3.11-dist \
  /nix/store/c7sh7rj1ng5dywnjn8rgc02aliyvz3in-mopidy-tunein-1.1.0 \
  /nix/store/nl5jmnrz5g6n37vm0g4yb2ash1spfbg8-mopidy-tunein-1.1.0-dist \
  /nix/store/miibvy7wjd3m9qmj9y0fr0mmavd761xx-mopidy-youtube-3.7 \
  /nix/store/165yh9jszwflw7rc6vdxcrwy4ws7r9nz-mopidy-youtube-3.7-dist \
  /nix/store/59hvipxvh47c6m22y4cfng91ishxc5iy-mopidy-ytmusic-0.3.9 \
  /nix/store/62r6yi0ysd5vfcmzagzpbdycb1hmhy0h-mopidy-ytmusic-0.3.9-dist \
  /nix/store/ylczfnpidqjhs4l4lgwsbq3gzk54cp8y-python3.12-beetcamp-0.22.0 \
  /nix/store/4zyvbrgkw8nnmfx40rwwc7cpbpi2s4iz-python3.12-beetcamp-0.22.0-dist \
  /nix/store/fm9fdf25liab8v9j96sacaj6pid4sdg0-python3.12-beets-2.5.1 \
  /nix/store/7r4gcbhxfil41qkb71sy78khqv0xld7f-python3.12-beets-alternatives-0.13.4 \
  /nix/store/hmia6hfcd09db3gwxih280k49ia2h101-python3.12-beets-alternatives-0.13.4-dist \
  /nix/store/0nssghqq4gdasm2yabyk88q81w6gxrs2-python3.12-beets-audible-1.0.2 \
  /nix/store/sr6f6hd2wrdcq9mr2pmqcv6k26hi2isl-python3.12-beets-audible-1.0.2-dist \
  /nix/store/fg1ib0lfvngdwjv7pm3lbx50rkfjqqw6-python3.12-beets-2.5.1 \
  /nix/store/bq6gnzh4xj741f733kpf79ambb1cn4m4-python3.12-beets-2.5.1-dist \
  /nix/store/wbzb3dkpxqy65h6vq5zw9saz49hgrv1g-python3.12-beets-2.5.1-doc \
  /nix/store/m0zksb50cb95n80837rv4gkkykxb4v5g-python3.12-beets-2.5.1-man \
  /nix/store/7m5h6kjb802ykr51zilrxam11pdbgc97-python3.12-beets-2.5.1-dist \
  /nix/store/9431i3cnsrmrp13wag8hb9rsab409zxc-python3.12-beets-2.5.1-doc \
  /nix/store/fwxr3kmimb9pjphafma8z0x7rq2cc492-python3.12-beets-2.5.1-man \
  /nix/store/hx2xznf2p70qrv11w0xx51qsc43wb1sj-python3.12-gst-python-1.26.0 \
  /nix/store/98nzflkvpbxy1w32q390cj6y8nfyg7fn-python3.12-gst-python-1.26.0-dev \
  /nix/store/ska0br2yyrninvv7krxh746sajz5jlns-python3.13-beets-alternatives-0.13.4 \
  /nix/store/2kz59vz4zw9s1dnbxy10hwh0xiwr6xs4-python3.13-beets-alternatives-0.13.4-dist \
  /nix/store/di5vp8l1dcyivg8jck9sblh6gxb3if8p-python3.13-gst-python-1.26.0 \
  /nix/store/k3rp9f0b3dag8h6y0nb66f1wvkbnlixx-python3.13-gst-python-1.26.0-dev
```
---
### `aarch64-darwin` (sandbox = true)

  :x: 10 packages failed to build:

- beets (python313Packages.beets)
- beets.dist (python313Packages.beets.dist)
- beets.doc (python313Packages.beets.doc)
- beets.man (python313Packages.beets.man)
- cavalcade
- cavalcade.dist
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.beets-audible
- python313Packages.beets-audible.dist

  :white_check_mark: 68 packages built:

- beets-minimal (python313Packages.beets-minimal)
- beets-minimal.dist (python313Packages.beets-minimal.dist)
- beets-minimal.doc (python313Packages.beets-minimal.doc)
- beets-minimal.man (python313Packages.beets-minimal.man)
- mediagoblin
- mediagoblin.dist
- mopidy-bandcamp (mopidyPackages.mopidy-bandcamp)
- mopidy-bandcamp.dist (mopidyPackages.mopidy-bandcamp.dist)
- mopidy-iris (mopidyPackages.mopidy-iris)
- mopidy-iris.dist (mopidyPackages.mopidy-iris.dist)
- mopidy-jellyfin (mopidyPackages.mopidy-jellyfin)
- mopidy-jellyfin.dist (mopidyPackages.mopidy-jellyfin.dist)
- mopidy-listenbrainz (mopidyPackages.mopidy-listenbrainz)
- mopidy-listenbrainz.dist (mopidyPackages.mopidy-listenbrainz.dist)
- mopidy-local (mopidyPackages.mopidy-local)
- mopidy-local.dist (mopidyPackages.mopidy-local.dist)
- mopidy-mopify (mopidyPackages.mopidy-mopify)
- mopidy-mopify.dist (mopidyPackages.mopidy-mopify.dist)
- mopidy-mpd (mopidyPackages.mopidy-mpd)
- mopidy-mpd.dist (mopidyPackages.mopidy-mpd.dist)
- mopidy-mpris (mopidyPackages.mopidy-mpris)
- mopidy-mpris.dist (mopidyPackages.mopidy-mpris.dist)
- mopidy-muse (mopidyPackages.mopidy-muse)
- mopidy-muse.dist (mopidyPackages.mopidy-muse.dist)
- mopidy-musicbox-webclient (mopidyPackages.mopidy-musicbox-webclient)
- mopidy-musicbox-webclient.dist (mopidyPackages.mopidy-musicbox-webclient.dist)
- mopidy-notify (mopidyPackages.mopidy-notify)
- mopidy-notify.dist (mopidyPackages.mopidy-notify.dist)
- mopidy-podcast (mopidyPackages.mopidy-podcast)
- mopidy-podcast.dist (mopidyPackages.mopidy-podcast.dist)
- mopidy-scrobbler (mopidyPackages.mopidy-scrobbler)
- mopidy-scrobbler.dist (mopidyPackages.mopidy-scrobbler.dist)
- mopidy-somafm (mopidyPackages.mopidy-somafm)
- mopidy-somafm.dist (mopidyPackages.mopidy-somafm.dist)
- mopidy-soundcloud (mopidyPackages.mopidy-soundcloud)
- mopidy-soundcloud.dist (mopidyPackages.mopidy-soundcloud.dist)
- mopidy-spotify (mopidyPackages.mopidy-spotify)
- mopidy-spotify.dist (mopidyPackages.mopidy-spotify.dist)
- mopidy-subidy (mopidyPackages.mopidy-subidy)
- mopidy-subidy.dist (mopidyPackages.mopidy-subidy.dist)
- mopidy-tidal (mopidyPackages.mopidy-tidal)
- mopidy-tidal.dist (mopidyPackages.mopidy-tidal.dist)
- mopidy-tunein (mopidyPackages.mopidy-tunein)
- mopidy-tunein.dist (mopidyPackages.mopidy-tunein.dist)
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mopidy-youtube.dist (mopidyPackages.mopidy-youtube.dist)
- mopidy-ytmusic (mopidyPackages.mopidy-ytmusic)
- mopidy-ytmusic.dist (mopidyPackages.mopidy-ytmusic.dist)
- python312Packages.beetcamp
- python312Packages.beetcamp.dist
- python312Packages.beets
- python312Packages.beets-alternatives
- python312Packages.beets-alternatives.dist
- python312Packages.beets-audible
- python312Packages.beets-audible.dist
- python312Packages.beets-minimal
- python312Packages.beets-minimal.dist
- python312Packages.beets-minimal.doc
- python312Packages.beets-minimal.man
- python312Packages.beets.dist
- python312Packages.beets.doc
- python312Packages.beets.man
- python312Packages.gst-python
- python312Packages.gst-python.dev
- python313Packages.beets-alternatives
- python313Packages.beets-alternatives.dist
- python313Packages.gst-python
- python313Packages.gst-python.dev
