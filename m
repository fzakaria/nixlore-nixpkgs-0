From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libbluray: use minimal jdk
Date: Sun, 01 Mar 2026 04:20:04 +0000
Message-ID: <484913.c3979065621@nixpkgs.nixlore.dev>
In-Reply-To: <484913@nixpkgs.nixlore.dev>
References: <484913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484913#issuecomment-3979065621
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484913`
Commit: [`4526bfe5f7687b07e868dcb03187a32eca822bac`](https://github.com/NixOS/nixpkgs/commit/4526bfe5f7687b07e868dcb03187a32eca822bac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4526bfe5f7687b07e868dcb03187a32eca822bac..pull/484913/head))
Merge: [`43d1aa09e358d7dc135223b2b78bf4d3b15be155`](https://github.com/NixOS/nixpkgs/commit/43d1aa09e358d7dc135223b2b78bf4d3b15be155)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/22533895492

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- castero
- castero.dist
- obs-studio-plugins.distroav
- obs-studio-plugins.obs-color-monitor

  :white_check_mark: 100 packages built:

- anilibria-winmaclinux
- animeko
- arcan
- arcan-all-wrapped
- arcan-wrapped
- arcan.dev
- arcan.lib
- arcan.man
- cantata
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
- libbluray-full
- libsForQt5.phonon-backend-vlc (plasma5Packages.phonon-backend-vlc)
- libvlc
- libvlcpp
- megaglest
- mfaomp
- minitube
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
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
- obs-studio-plugins.obs-plugin-countdown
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
- obs-studio-plugins.obs-vertical-canvas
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
- python313Packages.python-vlc
- python313Packages.python-vlc.dist
- python314Packages.python-vlc
- python314Packages.python-vlc.dist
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

-- Generating done (0.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- castero
- castero.dist
- obs-studio-plugins.distroav
- obs-studio-plugins.obs-color-monitor

  :white_check_mark: 97 packages built:

- anilibria-winmaclinux
- arcan
- arcan-all-wrapped
- arcan-wrapped
- arcan.dev
- arcan.lib
- arcan.man
- cantata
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
- libbluray-full
- libsForQt5.phonon-backend-vlc (plasma5Packages.phonon-backend-vlc)
- libvlc
- libvlcpp
- megaglest
- mfaomp
- minitube
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.droidcam-obs
- obs-studio-plugins.input-overlay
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
- obs-studio-plugins.obs-plugin-countdown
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
- obs-studio-plugins.obs-vertical-canvas
- obs-studio-plugins.obs-vintage-filter
- obs-studio-plugins.obs-vkcapture
- obs-studio-plugins.obs-vnc
- obs-studio-plugins.obs-websocket
- obs-studio-plugins.pixel-art
- obs-studio-plugins.wlrobs
- obs-studio.debug
- pipeworld-wrapped
- prio-wrapped
- pympress
- pympress.dist
- python313Packages.python-vlc
- python313Packages.python-vlc.dist
- python314Packages.python-vlc
- python314Packages.python-vlc.dist
- reaper
- vlc
- vlc-bittorrent
- xarcan

---

Error logs: `aarch64-linux`

castero
<pre>  File &quot;/build/source/castero/menus/chronomenu.py&quot;, line 80 in _request_source_episodes
  File &quot;/nix/store/jbxc3f1gbnnx5wwhby9z56w95k44n0sw-python3-3.13.12/lib/python3.13/threading.py&quot;, line 995 in run
  File &quot;/nix/store/jbxc3f1gbnnx5wwhby9z56w95k44n0sw-python3-3.13.12/lib/python3.13/threading.py&quot;, line 1044 in _bootstrap_inner
  File &quot;/nix/store/jbxc3f1gbnnx5wwhby9z56w95k44n0sw-python3-3.13.12/lib/python3.13/threading.py&quot;, line 1015 in _bootstrap

Thread 0x0000fffff28ef160 (most recent call first):
  File &quot;/nix/store/ij7c0zrniygxj5r6hihs9imgqv36d1yx-python3.13-gevent-25.9.1/lib/python3.13/site-packages/gevent/_threading.py&quot;, line 36 in acquire_with_timeout
  File &quot;/nix/store/ij7c0zrniygxj5r6hihs9imgqv36d1yx-python3.13-gevent-25.9.1/lib/python3.13/site-packages/gevent/_threading.py&quot;, line 86 in wait
  File &quot;/nix/store/ij7c0zrniygxj5r6hihs9imgqv36d1yx-python3.13-gevent-25.9.1/lib/python3.13/site-packages/gevent/_threading.py&quot;, line 207 in get
  File &quot;/nix/store/ij7c0zrniygxj5r6hihs9imgqv36d1yx-python3.13-gevent-25.9.1/lib/python3.13/site-packages/gevent/threadpool.py&quot;, line 195 in run

Thread 0x0000fffff7ff4e60 (most recent call first):
  File &quot;/nix/store/jbxc3f1gbnnx5wwhby9z56w95k44n0sw-python3-3.13.12/lib/python3.13/configparser.py&quot;, line 736 in read
  File &quot;/build/source/castero/config.py&quot;, line 66 in load
  File &quot;/build/source/castero/config.py&quot;, line 43 in __init__
  File &quot;__init__&quot;, line ??? in __init__
  &lt;invalid frame&gt;

Extension modules: greenlet._greenlet, zope.interface._zope_interface_coptimizations, gevent.libev.corecext, gevent._gevent_c_greenlet_primitives, gevent._gevent_c_hub_local, gevent._gevent_c_waiter, gevent._gevent_c_hub_primitives, gevent._gevent_c_ident, gevent._gevent_cgreenlet, gevent._gevent_c_abstract_linkable, gevent._gevent_cevent, gevent._gevent_cqueue, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md, gevent._gevent_c_semaphore, gevent._gevent_c_imap, lxml._elementpath, lxml.etree (total: 19)
/nix/store/34a9zlxnaq23x3rnfwr3xlac9nkmdvr8-pytest-check-hook/nix-support/setup-hook: line 23:   315 Segmentation fault         (core dumped) /nix/store/jbxc3f1gbnnx5wwhby9z56w95k44n0sw-python3-3.13.12/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

obs-studio-plugins.obs-color-monitor
<pre>
    Qt::GuiPrivate

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

-- Generating done (0.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- libbluray-full
