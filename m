From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vlc: 3.0.21 -> 3.0.22
Date: Tue, 02 Dec 2025 17:23:32 +0000
Message-ID: <444671.c3603172808@nixpkgs.nixlore.dev>
In-Reply-To: <444671@nixpkgs.nixlore.dev>
References: <444671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444671#issuecomment-3603172808
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444671`
Commit: [`b48eda5990d302b3128089120970323cb8978977`](https://github.com/NixOS/nixpkgs/commit/b48eda5990d302b3128089120970323cb8978977) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b48eda5990d302b3128089120970323cb8978977..pull/444671/head))
Merge: [`4c8dfa91ce9eefb539ed726f5dfcb926f460655b`](https://github.com/NixOS/nixpkgs/commit/4c8dfa91ce9eefb539ed726f5dfcb926f460655b)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/19864344113

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-vertical-canvas

  :white_check_mark: 99 packages built:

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
- libsForQt5.phonon-backend-vlc (plasma5Packages.phonon-backend-vlc)
- libvlc
- libvlcpp
- megaglest
- mfaomp
- minitube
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

-- Generating done (0.1s)
CMake Warning:
  Manually-specified variables were not used by the project:

    BUILD_TESTING
    CMAKE_EXPORT_NO_PACKAGE_REGISTRY

CMake Generate step failed.  Build files cannot be regenerated correctly.</pre>

obs-studio-plugins.obs-vertical-canvas
<pre>
    Qt::GuiPrivate

  but the target was not found.  Possible reasons include:

    * There is a typo in the target name.
    * A find_package call is missing for an IMPORTED target.
    * An ALIAS target is missing.

-- Generating done (0.2s)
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
- obs-studio-plugins.obs-color-monitor
- obs-studio-plugins.obs-vertical-canvas

  :white_check_mark: 95 packages built:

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
- libsForQt5.phonon-backend-vlc (plasma5Packages.phonon-backend-vlc)
- libvlc
- libvlcpp
- megaglest
- mfaomp
- minitube
- obs-studio
- obs-studio-plugins.advanced-scene-switcher
- obs-studio-plugins.distroav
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

Error logs: `aarch64-linux`

castero
<pre>  File &quot;/nix/store/3c1sq9g250pk6ys2ybaahllnhk5vz9b5-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/3c1sq9g250pk6ys2ybaahllnhk5vz9b5-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/xgsrb1vzrvgpwsk2mhjj83mmwkjndv5n-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 367 in pytest_runtestloop
  File &quot;/nix/store/3c1sq9g250pk6ys2ybaahllnhk5vz9b5-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/3c1sq9g250pk6ys2ybaahllnhk5vz9b5-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/3c1sq9g250pk6ys2ybaahllnhk5vz9b5-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/xgsrb1vzrvgpwsk2mhjj83mmwkjndv5n-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 343 in _main
  File &quot;/nix/store/xgsrb1vzrvgpwsk2mhjj83mmwkjndv5n-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/xgsrb1vzrvgpwsk2mhjj83mmwkjndv5n-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/3c1sq9g250pk6ys2ybaahllnhk5vz9b5-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/3c1sq9g250pk6ys2ybaahllnhk5vz9b5-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/3c1sq9g250pk6ys2ybaahllnhk5vz9b5-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/xgsrb1vzrvgpwsk2mhjj83mmwkjndv5n-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/xgsrb1vzrvgpwsk2mhjj83mmwkjndv5n-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/xgsrb1vzrvgpwsk2mhjj83mmwkjndv5n-python3.13-pytest-8.4.2/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: greenlet._greenlet, zope.interface._zope_interface_coptimizations, gevent.libev.corecext, gevent._gevent_c_greenlet_primitives, gevent._gevent_c_hub_local, gevent._gevent_c_waiter, gevent._gevent_c_hub_primitives, gevent._gevent_c_ident, gevent._gevent_cgreenlet, gevent._gevent_c_abstract_linkable, gevent._gevent_cevent, gevent._gevent_cqueue, charset_normalizer.md, requests.packages.charset_normalizer.md, requests.packages.chardet.md, gevent._gevent_c_semaphore, gevent._gevent_c_imap, lxml._elementpath, lxml.etree (total: 19)
/nix/store/cpzcpwvpwi1vpn5qn8fiyz44lc233gin-pytest-check-hook/nix-support/setup-hook: line 23:   315 Segmentation fault         (core dumped) /nix/store/zc0vzc0vp0amc9iqm3cd542bmim6vh09-python3-3.13.9/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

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

obs-studio-plugins.obs-vertical-canvas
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
