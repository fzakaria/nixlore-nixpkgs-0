From: "alejo7797" <alejo7797@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gst-plugins-rs: 0.14.2 -> 0.14.4
Date: Thu, 04 Dec 2025 04:39:40 +0000
Message-ID: <467598.c3610089268@nixpkgs.nixlore.dev>
In-Reply-To: <467598@nixpkgs.nixlore.dev>
References: <467598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467598#issuecomment-3610089268
X-GitHub-Login: alejo7797
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 467598`
Commit: [`e71559b1d50f20a08978f25c309dcaca0baf21ce`](https://github.com/NixOS/nixpkgs/commit/e71559b1d50f20a08978f25c309dcaca0baf21ce) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e71559b1d50f20a08978f25c309dcaca0baf21ce..pull/467598/head))
Merge: [`cbcb61b75447dffced3c5a5f94143a774ac7e529`](https://github.com/NixOS/nixpkgs/commit/cbcb61b75447dffced3c5a5f94143a774ac7e529)

Logs: https://github.com/alejo7797/nixpkgs-review-gha/actions/runs/19915088842

---
### `x86_64-linux`

  :x: 1 package failed to build:

- daikhan

  :white_check_mark: 59 packages built:

- authenticator
- cobang
- dorion
- footage
- fractal
- gnome-contacts
- gnome-decoder
- gst_all_1.gst-plugins-rs
- gst_all_1.gst-plugins-rs.dev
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
- muzika
- pantheon.elementary-camera
- pantheon.elementary-videos
- recordbox
- showtime
- snapshot
- strawberry
- warp

---

Error logs: `x86_64-linux`

daikhan
<pre>C linker for the host machine: gcc ld.bfd 2.44
Vala compiler for the host machine: valac (valac 0.56.18)
Host machine cpu family: x86_64
Host machine cpu: x86_64
Library m found: YES
Found pkg-config: YES (/nix/store/8vdiwpbh0g4avsd6x5v4s0di32vcl3dp-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency libadwaita-1 found: YES 1.8.1
Run-time dependency gdk-pixbuf-2.0 found: YES 2.44.4
Run-time dependency gio-2.0 found: YES 2.86.1
Run-time dependency gstreamer-1.0 found: YES 1.26.5
Run-time dependency gstreamer-audio-1.0 found: YES 1.26.5
Run-time dependency gstreamer-tag-1.0 found: YES 1.26.5
Run-time dependency libxxhash found: YES 0.8.3
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency gstgtk4 found: NO (tried pkgconfig)

meson.build:36:0: ERROR: Dependency &quot;gstgtk4&quot; not found, tried pkgconfig

A full log can be found at /build/source/build/meson-logs/meson-log.txt</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- daikhan

  :white_check_mark: 59 packages built:

- authenticator
- cobang
- dorion
- footage
- fractal
- gnome-contacts
- gnome-decoder
- gst_all_1.gst-plugins-rs
- gst_all_1.gst-plugins-rs.dev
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
- muzika
- pantheon.elementary-camera
- pantheon.elementary-videos
- recordbox
- showtime
- snapshot
- strawberry
- warp

---

Error logs: `aarch64-linux`

daikhan
<pre>C linker for the host machine: gcc ld.bfd 2.44
Vala compiler for the host machine: valac (valac 0.56.18)
Host machine cpu family: aarch64
Host machine cpu: aarch64
Library m found: YES
Found pkg-config: YES (/nix/store/lbiigi8qbp7mzf1lpr7p982l1kyf01ql-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency libadwaita-1 found: YES 1.8.1
Run-time dependency gdk-pixbuf-2.0 found: YES 2.44.4
Run-time dependency gio-2.0 found: YES 2.86.1
Run-time dependency gstreamer-1.0 found: YES 1.26.5
Run-time dependency gstreamer-audio-1.0 found: YES 1.26.5
Run-time dependency gstreamer-tag-1.0 found: YES 1.26.5
Run-time dependency libxxhash found: YES 0.8.3
Did not find CMake &#x27;cmake&#x27;
Found CMake: NO
Run-time dependency gstgtk4 found: NO (tried pkgconfig)

meson.build:36:0: ERROR: Dependency &quot;gstgtk4&quot; not found, tried pkgconfig

A full log can be found at /build/source/build/meson-logs/meson-log.txt</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- footage
- muzika

  :white_check_mark: 45 packages built:

- gst_all_1.gst-plugins-rs
- gst_all_1.gst-plugins-rs.dev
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
- showtime

---

Error logs: `x86_64-darwin`

footage
<pre>      - /nix/store/i1hq9jj7gclzqqbz7v7a2wmvb9z6s961-libadwaita-1.8.1-dev/lib/pkgconfig
      - /nix/store/dysr5h69s3adfxy8yzqyflw3wwhk8xn2-a52dec-0.8.0/lib/pkgconfig
      - /nix/store/nip51cbrgnd9rwcr7bsk0z4fpb8wm3y7-fdk-aac-2.0.3-dev/lib/pkgconfig
      - /nix/store/5jn79m47i62srkzw58yjf344ixbvhrqb-ffmpeg-8.0-dev/lib/pkgconfig
      - /nix/store/qxx7yvj3h033v6jpsdisy3wsqw7axqx0-x264-0-unstable-2025-01-03-dev/lib/pkgconfig
      - /nix/store/fyv9dqj7wg4nrqmb0mbzbn092vsr9qf9-x265-4.1-dev/lib/pkgconfig
      - /nix/store/9lh6l0hq6qm5cr4cvi9mjcn15w3cnjxa-vo-aacenc-0.1.3/lib/pkgconfig
      - /nix/store/732243l5p3qrpnnmh3hyn5ggbqcqdfcj-svt-av1-3.1.2/lib/pkgconfig
      - /nix/store/inr6ia2ynz2zri9hmcwkb2waxsah5q93-libmpeg2-0.5.1/lib/pkgconfig
      - /nix/store/hqyyrcwqbpsbijflgx1kmkka4ykjdx4z-gst-plugins-base-1.26.5-dev/lib/pkgconfig
      - /nix/store/prpr267fwjwnbk6vqaskl8k65v3s55by-gstreamer-1.26.5-dev/lib/pkgconfig
      - /nix/store/14wd84jr2wwfmvrkz9ncw953pvkn3wvp-gst-plugins-bad-1.26.5-dev/lib/pkgconfig
      - /nix/store/0qp96f3rzaiiig6wafrpy0gig09gkabk-gst-editing-services-1.26.5-dev/lib/pkgconfig

  HINT: you may need to install a package such as gtk4-x11, gtk4-x11-dev or gtk4-x11-devel.

warning: build failed, waiting for other jobs to finish...
FAILED: [code=101] src/footage
/nix/store/f8q9yh6ry4pz5z1hf8sw0ah3gznqs8sr-coreutils-9.8/bin/env CARGO_HOME=/nix/build/nix-21501-3440856152/source/build/cargo-home /nix/store/vc9ij5iq2ga02875g3i8dxz7mpa11ygf-cargo-1.91.1/bin/cargo build --manifest-path /nix/build/nix-21501-3440856152/source/Cargo.toml --target-dir /nix/build/nix-21501-3440856152/source/build/src --release &amp;&amp; cp src/release/footage src/footage
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- footage
- muzika

  :white_check_mark: 45 packages built:

- gst_all_1.gst-plugins-rs
- gst_all_1.gst-plugins-rs.dev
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
- showtime

---

Error logs: `aarch64-darwin`

footage
<pre>      - /nix/store/n0v3jmcz157j9vc6ndiwwnyfh584nhik-libadwaita-1.8.1-dev/lib/pkgconfig
      - /nix/store/ibdxk40v313qdyb4dnsgvr31xbygw0xq-a52dec-0.8.0/lib/pkgconfig
      - /nix/store/26pgxminmqj4440fczwcn7kn7jnvy3pr-fdk-aac-2.0.3-dev/lib/pkgconfig
      - /nix/store/lmvr3707jh523597vq6daaaxm2w4bdnm-ffmpeg-8.0-dev/lib/pkgconfig
      - /nix/store/x9lv91c2rcjq6ich7rzz505yij349agi-x264-0-unstable-2025-01-03-dev/lib/pkgconfig
      - /nix/store/gkcddajkvmn0baarjqy32qj3gsl386bp-x265-4.1-dev/lib/pkgconfig
      - /nix/store/r7dsy89693xr54siridvdp17b434ij46-vo-aacenc-0.1.3/lib/pkgconfig
      - /nix/store/n51niynkjgr44cbz64f1id81cmn7l6va-svt-av1-3.1.2/lib/pkgconfig
      - /nix/store/rf94r2zmz6cvmmbkj95pi1gfjq4hxlky-libmpeg2-0.5.1/lib/pkgconfig
      - /nix/store/cwblf20gf22n7hmrgl15dg78r11nffnr-gst-plugins-base-1.26.5-dev/lib/pkgconfig
      - /nix/store/7w1ff2cb8gga6pkx3zrxxmcwxw1iil83-gstreamer-1.26.5-dev/lib/pkgconfig
      - /nix/store/fshrypq9r5h16ngd18sni4w3ncvxq9g5-gst-plugins-bad-1.26.5-dev/lib/pkgconfig
      - /nix/store/8rzdzap4c32gnvjyqfb948g52yn5kmd7-gst-editing-services-1.26.5-dev/lib/pkgconfig

  HINT: you may need to install a package such as gtk4-x11, gtk4-x11-dev or gtk4-x11-devel.

warning: build failed, waiting for other jobs to finish...
FAILED: [code=101] src/footage
/nix/store/1swaqmkr1329q50ky497sps80p16fn95-coreutils-9.8/bin/env CARGO_HOME=/nix/build/nix-12951-1114641391/source/build/cargo-home /nix/store/45b258b3av4kwr5pljhaghpkn2b076gp-cargo-1.91.1/bin/cargo build --manifest-path /nix/build/nix-12951-1114641391/source/Cargo.toml --target-dir /nix/build/nix-12951-1114641391/source/build/src --release &amp;&amp; cp src/release/footage src/footage
ninja: build stopped: subcommand failed.</pre>
