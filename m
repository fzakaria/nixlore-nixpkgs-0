From: "Ambossmann" <Ambossmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.easyprocess: migrate to pyproject, enable __structuredAttrs, use finalAttrs
Date: Sun, 07 Jun 2026 16:26:02 +0000
Message-ID: <529181.c4643249563@nixpkgs.nixlore.dev>
In-Reply-To: <529181@nixpkgs.nixlore.dev>
References: <529181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529181#issuecomment-4643249563
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 529181`
Commit: [`cc0e18cff040f785cf74cc5e671b7198fdd180ba`](https://github.com/NixOS/nixpkgs/commit/cc0e18cff040f785cf74cc5e671b7198fdd180ba) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cc0e18cff040f785cf74cc5e671b7198fdd180ba..pull/529181/head))
Merge: [`069cb44781f89c834584fbeed83ea5d5dc9b39ed`](https://github.com/NixOS/nixpkgs/commit/069cb44781f89c834584fbeed83ea5d5dc9b39ed)

Logs: https://github.com/Ambossmann/nixpkgs-review-gha/actions/runs/27097870853

---
### `x86_64-linux`

  :x: 11 packages failed to build:

- castero
- cine
- hydrus
- jellyfin-mpv-shim
- klipperscreen
- plex-mpv-shim
- python313Packages.mpv
- python314Packages.mpv
- python314Packages.mss
- python314Packages.nodriver
- python314Packages.pyscreenshot

  :white_check_mark: 47 packages built:

- autotiling
- eyewitness
- flashfocus
- i3-balance-workspace
- i3-resurrect
- i3-swallow
- i3-wk-switch
- i3a
- i3altlayout
- kitti3
- ledfx
- normcap
- nwg-displays
- nwg-panel
- nwg-wrapper
- owocr
- powerline (python313Packages.powerline)
- python313Packages.easyprocess
- python313Packages.entrypoint2
- python313Packages.i3ipc
- python313Packages.mss
- python313Packages.nocturne
- python313Packages.nodriver
- python313Packages.py3status
- python313Packages.pyscreenshot
- python313Packages.pytest-xvfb
- python313Packages.pyunpack
- python313Packages.pyvirtualdisplay
- python313Packages.qtile-bonsai
- vncdo (python313Packages.vncdo)
- python314Packages.easyprocess
- python314Packages.entrypoint2
- python314Packages.i3ipc
- python314Packages.nocturne
- python314Packages.powerline
- python314Packages.py3status
- python314Packages.pytest-xvfb
- python314Packages.pyunpack
- python314Packages.pyvirtualdisplay
- python314Packages.qtile-bonsai
- python314Packages.vncdo
- raiseorlaunch
- rimsort
- scantpaper
- sway-assign-cgroups
- sway-contrib.inactive-windows-transparency
- yubioath-flutter

---

Error logs: `x86_64-linux`

python313Packages.mpv
<pre>	/homeless-shelter/.cache/fontconfig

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
FAILED tests/test_mpv.py::RegressionTests::test_wait_for_property_concurrency - SystemError: (&#x27;Error running mpv command&#x27;, -12, (&lt;MpvHandle object at 0x7ff...
=================== 1 failed, 46 passed in 74.51s (0:01:14) ====================</pre>

python314Packages.mpv
<pre>	/homeless-shelter/.cache/fontconfig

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
FAILED tests/test_mpv.py::RegressionTests::test_wait_for_property_concurrency - SystemError: (&#x27;Error running mpv command&#x27;, -12, (&lt;MpvHandle object at 0x7ff...
=================== 1 failed, 46 passed in 62.19s (0:01:02) ====================</pre>

python314Packages.mss
<pre>        # Install the error handler to prevent interpreter crashes: any error will raise a ScreenShotError exception
        self._handles.original_error_handler = self.xlib.XSetErrorHandler(_error_handler)

        self._handles.display = self.xlib.XOpenDisplay(display)
        if not self._handles.display:
            msg = f&quot;Unable to open display: {display!r}.&quot;
&gt;           raise ScreenShotError(msg)
E           mss.exception.ScreenShotError: Unable to open display: b&#x27;:99&#x27;.

__class__  = &lt;class &#x27;mss.linux.MSS&#x27;&gt;
display    = b&#x27;:99&#x27;
kwargs     = {&#x27;display&#x27;: &#x27;:99&#x27;}
msg        = &quot;Unable to open display: b&#x27;:99&#x27;.&quot;
self       = &lt;mss.linux.MSS object at 0x7ffff533d480&gt;

src/mss/linux.py:319: ScreenShotError
=========================== short test summary info ============================
FAILED src/tests/test_find_monitors.py::test_keys_aio - mss.exception.ScreenShotError: Unable to open display: b&#x27;:99&#x27;.
FAILED src/tests/test_get_pixels.py::test_grab_part_of_screen - mss.exception.ScreenShotError: Unable to open display: b&#x27;:99&#x27;.
============ 2 failed, 57 passed, 11 skipped, 7 deselected in 4.05s ============</pre>

---
### `aarch64-linux`

  :x: 16 packages failed to build:

- castero
- cine
- hydrus
- jellyfin-mpv-shim
- klipperscreen
- ledfx
- owocr
- plex-mpv-shim
- python313Packages.mpv
- python313Packages.mss
- python313Packages.nodriver
- python313Packages.pyscreenshot
- python314Packages.mss
- python314Packages.nodriver
- python314Packages.pyscreenshot
- yubioath-flutter

  :white_check_mark: 41 packages built:

- autotiling
- eyewitness
- flashfocus
- i3-balance-workspace
- i3-resurrect
- i3-swallow
- i3-wk-switch
- i3a
- i3altlayout
- kitti3
- normcap
- nwg-displays
- nwg-panel
- nwg-wrapper
- powerline (python313Packages.powerline)
- python313Packages.easyprocess
- python313Packages.entrypoint2
- python313Packages.i3ipc
- python313Packages.nocturne
- python313Packages.py3status
- python313Packages.pytest-xvfb
- python313Packages.pyunpack
- python313Packages.pyvirtualdisplay
- python313Packages.qtile-bonsai
- vncdo (python313Packages.vncdo)
- python314Packages.easyprocess
- python314Packages.entrypoint2
- python314Packages.i3ipc
- python314Packages.mpv
- python314Packages.nocturne
- python314Packages.powerline
- python314Packages.py3status
- python314Packages.pytest-xvfb
- python314Packages.pyunpack
- python314Packages.pyvirtualdisplay
- python314Packages.qtile-bonsai
- python314Packages.vncdo
- raiseorlaunch
- scantpaper
- sway-assign-cgroups
- sway-contrib.inactive-windows-transparency

---

Error logs: `aarch64-linux`

python313Packages.mpv
<pre>	/homeless-shelter/.cache/fontconfig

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
FAILED tests/test_mpv.py::RegressionTests::test_wait_for_property_concurrency - SystemError: (&#x27;Error running mpv command&#x27;, -12, (&lt;MpvHandle object at 0xfff...
=================== 1 failed, 46 passed in 62.74s (0:01:02) ====================</pre>

python313Packages.mss
<pre>
        # Install the error handler to prevent interpreter crashes: any error will raise a ScreenShotError exception
        self._handles.original_error_handler = self.xlib.XSetErrorHandler(_error_handler)

        self._handles.display = self.xlib.XOpenDisplay(display)
        if not self._handles.display:
            msg = f&quot;Unable to open display: {display!r}.&quot;
&gt;           raise ScreenShotError(msg)
E           mss.exception.ScreenShotError: Unable to open display: b&#x27;:99&#x27;.

__class__  = &lt;class &#x27;mss.linux.MSS&#x27;&gt;
display    = b&#x27;:99&#x27;
kwargs     = {&#x27;display&#x27;: &#x27;:99&#x27;}
msg        = &quot;Unable to open display: b&#x27;:99&#x27;.&quot;
self       = &lt;mss.linux.MSS object at 0xfffff51bc160&gt;

src/mss/linux.py:319: ScreenShotError
=========================== short test summary info ============================
FAILED src/tests/test_get_pixels.py::test_grab_monitor - mss.exception.ScreenShotError: Unable to open display: b&#x27;:99&#x27;.
============ 1 failed, 58 passed, 11 skipped, 7 deselected in 3.22s ============</pre>

python314Packages.mss
<pre>        self._handles.original_error_handler = self.xlib.XSetErrorHandler(_error_handler)

        self._handles.display = self.xlib.XOpenDisplay(display)
        if not self._handles.display:
            msg = f&quot;Unable to open display: {display!r}.&quot;
&gt;           raise ScreenShotError(msg)
E           mss.exception.ScreenShotError: Unable to open display: b&#x27;:99&#x27;.

__class__  = &lt;class &#x27;mss.linux.MSS&#x27;&gt;
display    = b&#x27;:99&#x27;
kwargs     = {&#x27;display&#x27;: &#x27;:99&#x27;}
msg        = &quot;Unable to open display: b&#x27;:99&#x27;.&quot;
self       = &lt;mss.linux.MSS object at 0xfffff4d4ba00&gt;

src/mss/linux.py:319: ScreenShotError
=========================== short test summary info ============================
FAILED src/tests/test_find_monitors.py::test_get_monitors - mss.exception.ScreenShotError: Unable to open display: b&#x27;:99&#x27;.
FAILED src/tests/test_find_monitors.py::test_keys_monitor_1 - mss.exception.ScreenShotError: Unable to open display: b&#x27;:99&#x27;.
FAILED src/tests/test_get_pixels.py::test_grab_monitor - mss.exception.ScreenShotError: Unable to open display: b&#x27;:99&#x27;.
============ 3 failed, 56 passed, 11 skipped, 7 deselected in 3.70s ============</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.pyscreenshot
- python314Packages.pyscreenshot

  :white_check_mark: 6 packages built:

- python313Packages.easyprocess
- python313Packages.entrypoint2
- python313Packages.pyunpack
- python314Packages.easyprocess
- python314Packages.entrypoint2
- python314Packages.pyunpack
