From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.11] vlc: 3.0.23 -> 3.0.23-2
Date: Tue, 23 Dec 2025 22:00:35 +0000
Message-ID: <473676.c3688079588@nixpkgs.nixlore.dev>
In-Reply-To: <473676@nixpkgs.nixlore.dev>
References: <473676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473676#issuecomment-3688079588
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 473676`
Commit: `7771511b45d6a33fca67201641bbafb7eeeefc08`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-vertical-canvas

  :white_check_mark: 100 packages built:

- anilibria-winmaclinux
- arcan
- arcan-all-wrapped
- arcan-wrapped
- arcan.dev
- arcan.lib
- arcan.man
- cantata
- castero
- castero.dist
- cat9-wrapped
- ctune
- durden-wrapped
- eaglemode
- gemrb
- gopro-tool
- kaffeine
- kdePackages.elisa
- kdePackages.elisa.debug
- kdePackages.elisa.dev
- kdePackages.elisa.devtools
- kdePackages.kasts
- kdePackages.kasts.debug
- kdePackages.kasts.dev
- kdePackages.kasts.devtools
- kdePackages.phonon-vlc
- kdePackages.phonon-vlc.debug
- kdePackages.phonon-vlc.dev
- kdePackages.phonon-vlc.devtools
- kphotoalbum
- libsForQt5.phonon-backend-vlc
- libvlc
- libvlcpp
- megaglest
- mfaomp
- minitube
- nixpkgs-manual
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.distroav
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
- obs-studio-plugins.looking-glass-obs
- obs-studio-plugins.obs-3d-effect
- obs-studio-plugins.obs-advanced-masks
- obs-studio-plugins.obs-aitum-multistream
- obs-studio-plugins.obs-backgroundremoval
- obs-studio-plugins.obs-browser-transition
- obs-studio-plugins.obs-command-source
- obs-studio-plugins.obs-composite-blur
- obs-studio-plugins.obs-dir-watch-media
- obs-studio-plugins.obs-dvd-screensaver
- obs-studio-plugins.obs-freeze-filter
- obs-studio-plugins.obs-gradient-source
- obs-studio-plugins.obs-gstreamer
- obs-studio-plugins.obs-hyperion
- obs-studio-plugins.obs-livesplit-one
- obs-studio-plugins.obs-markdown
- obs-studio-plugins.obs-media-controls
- obs-studio-plugins.obs-move-transition
- obs-studio-plugins.obs-multi-rtmp
- obs-studio-plugins.obs-mute-filter
- obs-studio-plugins.obs-noise
- obs-studio-plugins.obs-pipewire-audio-capture
- obs-studio-plugins.obs-recursion-effect
- obs-studio-plugins.obs-replay-source
- obs-studio-plugins.obs-retro-effects
- obs-studio-plugins.obs-rgb-levels
- obs-studio-plugins.obs-scale-to-sound
- obs-studio-plugins.obs-scene-as-transition
- obs-studio-plugins.obs-shaderfilter
- obs-studio-plugins.obs-source-clone
- obs-studio-plugins.obs-source-record
- obs-studio-plugins.obs-source-switcher
- obs-studio-plugins.obs-stroke-glow-shadow
- obs-studio-plugins.obs-teleport
- obs-studio-plugins.obs-text-pthread
- obs-studio-plugins.obs-transition-table
- obs-studio-plugins.obs-tuna
- obs-studio-plugins.obs-vaapi
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.obs-vnc
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.pixel-art
- obs-studio-plugins.waveform
- obs-studio-plugins.wlrobs
- obs-studio.debug
- pipeworld-wrapped
- prio-wrapped
- pympress
- pympress.dist
- python312Packages.python-vlc
- python312Packages.python-vlc.dist
- python313Packages.python-vlc
- python313Packages.python-vlc.dist
- reaper
- vlc
- vlc-bittorrent
- xarcan

---

Error logs: `x86_64-linux`

obs-studio-plugins.obs-color-monitor
<pre>
    Qt::GuiPrivate

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

-- Generating done (0.0s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>
