From: "nixpkgs-review-gha" <nixpkgs-review-gha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-plugins-rs: Include nasm only when targeting x86 arch
Date: Tue, 01 Dec 2026 01:10:31 +0000
Message-ID: <595194.c7297177702@nixpkgs.nixlore.dev>
In-Reply-To: <595194@nixpkgs.nixlore.dev>
References: <595194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595194#issuecomment-7297177702
X-GitHub-Login: nixpkgs-review-gha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`dfefdaa`](https://github.com/Defelo/nixpkgs-review-gha/commit/dfefdaad33f55bc290131a000e1382bb2806bacf))

Command: `nixpkgs-review pr 595194`
Commit: [`1d68891abd0b123a9359d90aabd0d2ce249de736`](https://github.com/NixOS/nixpkgs/commit/1d68891abd0b123a9359d90aabd0d2ce249de736) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1d68891abd0b123a9359d90aabd0d2ce249de736..pull/595194/head))
Merge: [`4583d98fe069cc847cb79cba2d99b9510a2ee501`](https://github.com/NixOS/nixpkgs/commit/4583d98fe069cc847cb79cba2d99b9510a2ee501)

Triggered by @NickCao (15247171)
Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/46521345950/attempts/3

---
### `x86_64-linux`
:x: 1 package failed to build:

- mopidy-spotify (mopidyPackages.mopidy-spotify)
:white_check_mark: 37 packages built:

- authenticator
- cobang
- footage
- daikhan
- gelly
- fractal
- gnome-decoder
- gst_all_1.gst-plugins-rs
- mopidy-bandcamp (mopidyPackages.mopidy-bandcamp)
- mopidy-iris (mopidyPackages.mopidy-iris)
- mopidy-jellyfin (mopidyPackages.mopidy-jellyfin)
- mopidy-listenbrainz (mopidyPackages.mopidy-listenbrainz)
- mopidy-local (mopidyPackages.mopidy-local)
- mopidy-mopify (mopidyPackages.mopidy-mopify)
- mopidy-mpd (mopidyPackages.mopidy-mpd)
- mopidy-mpris (mopidyPackages.mopidy-mpris)
- mopidy-muse (mopidyPackages.mopidy-muse)
- mopidy-musicbox-webclient (mopidyPackages.mopidy-musicbox-webclient)
- mopidy-notify (mopidyPackages.mopidy-notify)
- mopidy-podcast (mopidyPackages.mopidy-podcast)
- mopidy-scrobbler (mopidyPackages.mopidy-scrobbler)
- mopidy-somafm (mopidyPackages.mopidy-somafm)
- mopidy-soundcloud (mopidyPackages.mopidy-soundcloud)
- mopidy-subidy (mopidyPackages.mopidy-subidy)
- mopidy-tidal (mopidyPackages.mopidy-tidal)
- mopidy-tunein (mopidyPackages.mopidy-tunein)
- dorion
- mopidy-ytmusic (mopidyPackages.mopidy-ytmusic)
- gnome-contacts
- pantheon.elementary-camera
- pantheon.elementary-videos
- recordbox
- showtime
- snapshot
- strawberry
- warp
- mopidy-youtube (mopidyPackages.mopidy-youtube)

---
### `aarch64-linux`
:x: 2 packages failed to build:

- mopidy-spotify (mopidyPackages.mopidy-spotify)
- strawberry
:white_check_mark: 36 packages built:

- authenticator
- cobang
- footage
- daikhan
- gelly
- fractal
- gnome-decoder
- gst_all_1.gst-plugins-rs
- mopidy-bandcamp (mopidyPackages.mopidy-bandcamp)
- mopidy-iris (mopidyPackages.mopidy-iris)
- mopidy-jellyfin (mopidyPackages.mopidy-jellyfin)
- mopidy-listenbrainz (mopidyPackages.mopidy-listenbrainz)
- mopidy-local (mopidyPackages.mopidy-local)
- mopidy-mopify (mopidyPackages.mopidy-mopify)
- mopidy-mpd (mopidyPackages.mopidy-mpd)
- mopidy-mpris (mopidyPackages.mopidy-mpris)
- mopidy-muse (mopidyPackages.mopidy-muse)
- mopidy-musicbox-webclient (mopidyPackages.mopidy-musicbox-webclient)
- mopidy-notify (mopidyPackages.mopidy-notify)
- mopidy-podcast (mopidyPackages.mopidy-podcast)
- mopidy-scrobbler (mopidyPackages.mopidy-scrobbler)
- mopidy-somafm (mopidyPackages.mopidy-somafm)
- mopidy-soundcloud (mopidyPackages.mopidy-soundcloud)
- mopidy-subidy (mopidyPackages.mopidy-subidy)
- mopidy-tidal (mopidyPackages.mopidy-tidal)
- mopidy-tunein (mopidyPackages.mopidy-tunein)
- gnome-contacts
- mopidy-ytmusic (mopidyPackages.mopidy-ytmusic)
- dorion
- pantheon.elementary-camera
- pantheon.elementary-videos
- recordbox
- showtime
- snapshot
- warp
- mopidy-youtube (mopidyPackages.mopidy-youtube)

---
### `aarch64-darwin` (sandbox = relaxed)
:x: 1 package failed to build:

- mopidy-spotify (mopidyPackages.mopidy-spotify)
:white_check_mark: 22 packages built:

- gst_all_1.gst-plugins-rs
- mopidy-bandcamp (mopidyPackages.mopidy-bandcamp)
- mopidy-iris (mopidyPackages.mopidy-iris)
- mopidy-jellyfin (mopidyPackages.mopidy-jellyfin)
- mopidy-listenbrainz (mopidyPackages.mopidy-listenbrainz)
- mopidy-local (mopidyPackages.mopidy-local)
- mopidy-mopify (mopidyPackages.mopidy-mopify)
- mopidy-mpd (mopidyPackages.mopidy-mpd)
- mopidy-mpris (mopidyPackages.mopidy-mpris)
- mopidy-muse (mopidyPackages.mopidy-muse)
- mopidy-musicbox-webclient (mopidyPackages.mopidy-musicbox-webclient)
- mopidy-notify (mopidyPackages.mopidy-notify)
- mopidy-podcast (mopidyPackages.mopidy-podcast)
- mopidy-scrobbler (mopidyPackages.mopidy-scrobbler)
- mopidy-somafm (mopidyPackages.mopidy-somafm)
- mopidy-soundcloud (mopidyPackages.mopidy-soundcloud)
- mopidy-subidy (mopidyPackages.mopidy-subidy)
- mopidy-tidal (mopidyPackages.mopidy-tidal)
- mopidy-tunein (mopidyPackages.mopidy-tunein)
- mopidy-youtube (mopidyPackages.mopidy-youtube)
- mopidy-ytmusic (mopidyPackages.mopidy-ytmusic)
- showtime
