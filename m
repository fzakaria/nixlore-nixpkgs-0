From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxxf86dga: 1.1.6 -> 1.1.7
Date: Thu, 18 Jun 2026 20:04:44 +0000
Message-ID: <533023.c4745711353@nixpkgs.nixlore.dev>
In-Reply-To: <533023@nixpkgs.nixlore.dev>
References: <533023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533023#issuecomment-4745711353
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 533023`
Commit: `341a01702634c0b350ecee5799e24423c7097e76`

---
### `x86_64-linux`

  :x: 13 packages failed to build:

- castero
- cine
- citrix-workspace
- dfhack (dwarf-fortress-full, dwarf-fortress-packages.dwarf-fortress-full)
- dwarf-therapist (dwarf-fortress-packages.dwarf-therapist)
- hydrus
- jellyfin-mpv-shim
- klipperscreen
- ledfx
- plex-mpv-shim
- python313Packages.mpv
- python314Packages.mpv
- scantpaper

  :white_check_mark: 113 packages built:

- _1oom
- allegro (allegro4)
- allegro5
- animatch
- atanks
- autotiling
- betterlockscreen
- bottles
- bottles-unwrapped
- cgui
- eyewitness
- ffcast
- flashfocus
- garden-of-coloured-lights
- i3-balance-workspace
- i3-resurrect
- i3-swallow
- i3-wk-switch
- i3a
- i3altlayout
- kdePackages.kinfocenter
- kitti3
- kodi (kodiPackages.kodi)
- kodi-gbm
- kodi-wayland
- kodiPackages.a4ksubtitles
- kodiPackages.archive_tool
- kodiPackages.iagl
- kodiPackages.inputstream-adaptive
- kodiPackages.inputstream-ffmpegdirect
- kodiPackages.inputstream-rtmp
- kodiPackages.invidious
- kodiPackages.joystick
- kodiPackages.kodi-platform
- kodiPackages.libretro
- kodiPackages.libretro-2048
- kodiPackages.libretro-fuse
- kodiPackages.libretro-genplus
- kodiPackages.libretro-gw
- kodiPackages.libretro-mgba
- kodiPackages.libretro-nestopia
- kodiPackages.libretro-snes9x
- kodiPackages.netflix
- kodiPackages.orftvthek
- kodiPackages.pvr-hdhomerun
- kodiPackages.pvr-hts
- kodiPackages.pvr-iptvsimple
- kodiPackages.pvr-vdr-vnsi
- kodiPackages.screensaver-asteroids
- kodiPackages.steam-controller
- kodiPackages.vfs-libarchive
- kodiPackages.vfs-rar
- kodiPackages.vfs-sftp
- kodiPackages.visualization-fishbmc
- kodiPackages.visualization-goom
- kodiPackages.visualization-matrix
- kodiPackages.visualization-pictureit
- kodiPackages.visualization-projectm
- kodiPackages.visualization-shadertoy
- kodiPackages.visualization-spectrum
- kodiPackages.visualization-starburst
- kodiPackages.visualization-waveform
- kodiPackages.youtube
- liberation-circuit
- libxxf86dga
- liquidwar5
- lutris
- lutris-free
- multilockscreen
- normcap
- nwg-displays
- nwg-panel
- nwg-wrapper
- nzportable
- opensurge
- owocr
- powerline (python313Packages.powerline)
- python313Packages.i3ipc
- python313Packages.mss
- python313Packages.nocturne
- python313Packages.nodriver
- python313Packages.py3status
- python313Packages.pyscreenshot
- python313Packages.pytest-xvfb
- python313Packages.pyvirtualdisplay
- python313Packages.qtile-bonsai
- vncdo (python313Packages.vncdo)
- python314Packages.i3ipc
- python314Packages.mss
- python314Packages.nocturne
- python314Packages.nodriver
- python314Packages.powerline
- python314Packages.py3status
- python314Packages.pyscreenshot
- python314Packages.pytest-xvfb
- python314Packages.pyvirtualdisplay
- python314Packages.qtile-bonsai
- python314Packages.vncdo
- quake3e
- racer
- raiseorlaunch
- rimsort
- rofi-screenshot
- sbclPackages.cl-liballegro-nuklear
- screenfetch
- smart-wallpaper
- sway-assign-cgroups
- sway-contrib.inactive-windows-transparency
- x11docker
- x11vnc
- xdpyinfo
- yaxg
- yubioath-flutter

---

Error logs: `x86_64-linux`

dwarf-therapist
<pre>Broken unicode: [KEY:ô]
Broken unicode: [KEY:õ]
Broken unicode: [KEY:ö]
Broken unicode: [KEY:÷]
Broken unicode: [KEY:ø]
Broken unicode: [KEY:ù]
Broken unicode: [KEY:ú]
Broken unicode: [KEY:û]
Broken unicode: [KEY:ü]
Broken unicode: [KEY:ý]
Broken unicode: [KEY:þ]
Broken unicode: [KEY:ÿ]
locale::facet::_S_create_c_locale name not valid
dfhack: redirecting stderr to stderr.log
New window size: 912x552
Font size: 8x12
Resizing grid to 114x46
Resizing font to 8x12

Couldn&#x27;t find /build/dfhack.4H54Zb/.local/share/df_linux/therapist.ini!</pre>

ledfx
<pre>INTERNALERROR&gt;             ^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/6v260cs0876rrdj5z0f82g0s0cl654ys-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121, in _multicall
INTERNALERROR&gt;     res = hook_impl.function(*args)
INTERNALERROR&gt;   File &quot;/build/source/tests/conftest.py&quot;, line 149, in pytest_sessionstart
INTERNALERROR&gt;     all_effects = get_ledfx_effects()
INTERNALERROR&gt;   File &quot;/build/source/tests/test_definitions/all_effects.py&quot;, line 14, in get_ledfx_effects
INTERNALERROR&gt;     response = http_session.send_test_api_request(
INTERNALERROR&gt;         url=f&quot;http://{SERVER_PATH}/api/schema&quot;,
INTERNALERROR&gt;         method=&quot;GET&quot;,
INTERNALERROR&gt;     )
INTERNALERROR&gt;   File &quot;/build/source/tests/test_utilities/test_utils.py&quot;, line 126, in send_test_api_request
INTERNALERROR&gt;     pytest.fail(
INTERNALERROR&gt;     ~~~~~~~~~~~^
INTERNALERROR&gt;         f&quot;An error occurred while sending the API request: {str(e)}&quot;
INTERNALERROR&gt;         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR&gt;     )
INTERNALERROR&gt;     ^
INTERNALERROR&gt;   File &quot;/nix/store/w16y0pnha1p2bkbsksilrwrw7l7n3hnx-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/outcomes.py&quot;, line 163, in __call__
INTERNALERROR&gt;     raise Failed(msg=reason, pytrace=pytrace)
INTERNALERROR&gt; Failed: An error occurred while sending the API request: HTTPConnectionPool(host=&#x27;127.0.0.1&#x27;, port=9156): Max retries exceeded with url: /api/schema (Caused by NewConnectionError(&quot;HTTPConnection(host=&#x27;127.0.0.1&#x27;, port=9156): Failed to establish a new connection: [Errno 111] Connection refused&quot;))</pre>

python313Packages.mpv
<pre>
Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig
=========================== short test summary info ============================
FAILED tests/test_mpv.py::ObservePropertyTest::test_property_observer_decorator - AssertionError: &#x27;mock&#x27; does not contain all of (call(&#x27;mute&#x27;, True),) in its...
FAILED tests/test_mpv.py::RegressionTests::test_wait_for_property_concurrency - SystemError: (&#x27;Error running mpv command&#x27;, -12, (&lt;MpvHandle object at 0x7ff...
=================== 2 failed, 45 passed in 116.01s (0:01:56) ===================</pre>

python314Packages.mpv
<pre>
Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig

Fontconfig error: No writable cache directories
	/var/cache/fontconfig
	/homeless-shelter/.cache/fontconfig
=========================== short test summary info ============================
FAILED tests/test_mpv.py::ObservePropertyTest::test_property_observer_decorator - AssertionError: &#x27;mock&#x27; does not contain all of (call(&#x27;mute&#x27;, True),) in its...
FAILED tests/test_mpv.py::RegressionTests::test_wait_for_property_concurrency - SystemError: (&#x27;Error running mpv command&#x27;, -12, (&lt;MpvHandle object at 0x7ff...
=================== 2 failed, 45 passed in 98.72s (0:01:38) ====================</pre>

scantpaper
<pre>
scantpaper/tests/test_imageview.py::test_imageview_draw
  /build/source/scantpaper/imageview.py:500: DeprecationWarning: Gtk.StyleContext.get_background_color is deprecated
    bgcol = style.get_background_color(Gtk.StateFlags.NORMAL)

scantpaper/tests/test_simplelist.py::test_error
  /build/source/scantpaper/simplelist.py:58: UserWarning: column type &#x27;new&#x27; has no &#x27;type&#x27; field; did you create a custom column type incorrectly?
  limping along with &#x27;&lt;class &#x27;str&#x27;&gt;&#x27;
    warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
================================ tests coverage ================================
_______________ coverage: platform linux, python 3.13.13-final-0 _______________

Coverage HTML written to dir htmlcov
Required test coverage of 98% reached. Total coverage: 98.81%
=========================== short test summary info ============================
FAILED scantpaper/tests/test_1111_save_pdf.py::test_save_pdf_with_hocr - subprocess.CalledProcessError: Command &#x27;[&#x27;pdftotext&#x27;, &#x27;/build/tmpo445gv57.p...
FAILED scantpaper/tests/test_371_user_defined.py::test_udt_resolution - ValueError: Page number 1 not found
= 2 failed, 926 passed, 1 skipped, 5 xfailed, 66 warnings in 514.89s (0:08:34) =</pre>
