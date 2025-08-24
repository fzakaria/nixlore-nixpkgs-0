From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gst_all_1.gst-plugins-rs: disable tests
Date: Sun, 24 Aug 2025 17:34:55 +0000
Message-ID: <436518.c3218257581@nixpkgs.nixlore.dev>
In-Reply-To: <436518@nixpkgs.nixlore.dev>
References: <436518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436518#issuecomment-3218257581
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436518`
Commit: `40ab1553c4fac2dafb3ab18b4710670282cbaade`

---
### `x86_64-linux`

  :x: 43 packages failed to build:

- fractal
- mopidy-bandcamp
- mopidy-bandcamp.dist
- mopidy-iris
- mopidy-iris.dist
- mopidy-jellyfin
- mopidy-jellyfin.dist
- mopidy-listenbrainz
- mopidy-listenbrainz.dist
- mopidy-local
- mopidy-local.dist
- mopidy-mopify
- mopidy-mopify.dist
- mopidy-mpd
- mopidy-mpd.dist
- mopidy-mpris
- mopidy-mpris.dist
- mopidy-muse
- mopidy-muse.dist
- mopidy-musicbox-webclient
- mopidy-musicbox-webclient.dist
- mopidy-notify
- mopidy-notify.dist
- mopidy-podcast
- mopidy-podcast.dist
- mopidy-scrobbler
- mopidy-scrobbler.dist
- mopidy-somafm
- mopidy-somafm.dist
- mopidy-soundcloud
- mopidy-soundcloud.dist
- mopidy-spotify
- mopidy-spotify.dist
- mopidy-subidy
- mopidy-subidy.dist
- mopidy-tidal
- mopidy-tidal.dist
- mopidy-tunein
- mopidy-tunein.dist
- mopidy-youtube
- mopidy-youtube.dist
- mopidy-ytmusic
- mopidy-ytmusic.dist

  :white_check_mark: 15 packages built:

- authenticator
- cobang
- daikhan
- dorion
- footage
- gnome-contacts
- gnome-decoder
- gst_all_1.gst-plugins-rs
- gst_all_1.gst-plugins-rs.dev
- muzika
- pantheon.elementary-camera
- pantheon.elementary-videos
- recordbox
- showtime
- snapshot

---

Error logs: `x86_64-linux`

fractal
<pre>Host machine cpu: x86_64
Found pkg-config: YES (/nix/store/kpm72cx1jysgxw485i2gj2dwwqrisxdk-pkg-config-wrapper-0.29.2/bin/pkg-config) 0.29.2
Run-time dependency glib-2.0 found: YES 2.84.3
Run-time dependency gio-2.0 found: YES 2.84.3
Run-time dependency gtk4 found: YES 4.18.6
Run-time dependency libadwaita-1 found: YES 1.7.5
Run-time dependency gstreamer-1.0 found: YES 1.26.3
Run-time dependency gstreamer-app-1.0 found: YES 1.26.3
Run-time dependency gstreamer-base-1.0 found: YES 1.26.3
Run-time dependency gstreamer-pbutils-1.0 found: YES 1.26.3
Run-time dependency gstreamer-play-1.0 found: YES 1.26.3
Run-time dependency gstreamer-video-1.0 found: YES 1.26.3
Run-time dependency gtksourceview-5 found: YES 5.16.0
Did not find CMake 'cmake'
Found CMake: NO
Run-time dependency libwebp found: NO (tried pkgconfig)

meson.build:35:0: ERROR: Dependency "libwebp" not found, tried pkgconfig

A full log can be found at /build/source/build/meson-logs/meson-log.txt</pre>
