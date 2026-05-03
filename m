From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vncdotool: 1.2.0 -> 1.3.0
Date: Sun, 03 May 2026 07:12:35 +0000
Message-ID: <512872.c4365630714@nixpkgs.nixlore.dev>
In-Reply-To: <512872@nixpkgs.nixlore.dev>
References: <512872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512872#issuecomment-4365630714
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nocturne and nodriver are existing failures. Can't get a reliable `aarch64-linux` run rn, unfortunately.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 512872`
Commit: `cb6c08e7f2966bd99ce97b0179ab38e77c47f8e8`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.nocturne
- python313Packages.nocturne.dist
- python314Packages.nocturne
- python314Packages.nocturne.dist
- python314Packages.nodriver
- python314Packages.nodriver.dist

  :white_check_mark: 90 packages built:

- autotiling
- autotiling.dist
- castero
- castero.dist
- cine
- eyewitness
- flashfocus
- flashfocus.dist
- hydrus
- hydrus.doc
- i3-balance-workspace
- i3-balance-workspace.dist
- i3-resurrect
- i3-resurrect.dist
- i3-swallow
- i3-swallow.dist
- i3-wk-switch
- i3a
- i3a.dist
- i3altlayout
- i3altlayout.dist
- jellyfin-mpv-shim
- jellyfin-mpv-shim.dist
- kitti3
- kitti3.dist
- klipperscreen
- ledfx
- ledfx.dist
- normcap
- normcap.dist
- nwg-displays
- nwg-displays.dist
- nwg-panel
- nwg-panel.dist
- nwg-wrapper
- nwg-wrapper.dist
- owocr
- owocr.dist
- plex-mpv-shim
- plex-mpv-shim.dist
- powerline (python313Packages.powerline)
- powerline.dist (python313Packages.powerline.dist)
- python313Packages.i3ipc
- python313Packages.i3ipc.dist
- python313Packages.mpv
- python313Packages.mpv.dist
- python313Packages.mss
- python313Packages.mss.dist
- python313Packages.nodriver
- python313Packages.nodriver.dist
- python313Packages.py3status
- python313Packages.py3status.dist
- python313Packages.pyscreenshot
- python313Packages.pyscreenshot.dist
- python313Packages.pytest-xvfb
- python313Packages.pytest-xvfb.dist
- python313Packages.pyvirtualdisplay
- python313Packages.pyvirtualdisplay.dist
- python313Packages.qtile-bonsai
- python313Packages.qtile-bonsai.dist
- vncdo (python313Packages.vncdo)
- vncdo.dist (python313Packages.vncdo.dist)
- python314Packages.i3ipc
- python314Packages.i3ipc.dist
- python314Packages.mpv
- python314Packages.mpv.dist
- python314Packages.mss
- python314Packages.mss.dist
- python314Packages.powerline
- python314Packages.powerline.dist
- python314Packages.py3status
- python314Packages.py3status.dist
- python314Packages.pyscreenshot
- python314Packages.pyscreenshot.dist
- python314Packages.pytest-xvfb
- python314Packages.pytest-xvfb.dist
- python314Packages.pyvirtualdisplay
- python314Packages.pyvirtualdisplay.dist
- python314Packages.qtile-bonsai
- python314Packages.qtile-bonsai.dist
- python314Packages.vncdo
- python314Packages.vncdo.dist
- raiseorlaunch
- raiseorlaunch.dist
- rimsort
- sway-assign-cgroups
- sway-contrib.inactive-windows-transparency
- yubioath-flutter
- yubioath-flutter.debug
- yubioath-flutter.pubcache

---

Error logs: `x86_64-linux`

python313Packages.nocturne
<pre>      |       ~~~~^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
/nix/store/sanx9fg8mry8mq92zhlm5qvb83qlxrlx-gcc-15.2.0/include/c++/15.2.0/bits/stl_construct.h:133:7: error: use of deleted function ‘nocturne::RoadPoint::RoadPoint(const nocturne::RoadPoint&amp;)’
  133 |       ::new(static_cast&lt;void*&gt;(__p)) _Tp(std::forward&lt;_Args&gt;(__args)...);
      |       ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated due to -Wfatal-errors.
make[2]: *** [CMakeFiles/nocturne_cpp.dir/build.make:135: CMakeFiles/nocturne_cpp.dir/pybind11/src/scenario.cc.o] Error 1
make[2]: *** Waiting for unfinished jobs....
[ 95%] Linking CXX static library ../../../lib/libgmock_main.a
[ 95%] Built target gmock_main
make[1]: *** [CMakeFiles/Makefile2:228: CMakeFiles/nocturne_cpp.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 97%] Linking CXX executable nocturne_test
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[ 97%] Built target nocturne_test
make: *** [Makefile:136: all] Error 2
Aborting due to errors when running command [&#x27;cmake&#x27;, &#x27;--build&#x27;, &#x27;.&#x27;, &#x27;--config&#x27;, &#x27;Release&#x27;, &#x27;--&#x27;, &#x27;-j24&#x27;]

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.nocturne
<pre>warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[ 95%] Linking CXX static library ../../../lib/libgmock_main.a
[ 95%] Built target gmock_main
make[1]: *** [CMakeFiles/Makefile2:228: CMakeFiles/nocturne_cpp.dir/all] Error 2
make[1]: *** Waiting for unfinished jobs....
[ 97%] Linking CXX executable nocturne_test
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
warning: Skipping impure flag -march=native because NIX_ENFORCE_NO_NATIVE is set
[ 97%] Built target nocturne_test
make: *** [Makefile:136: all] Error 2
Aborting due to errors when running command [&#x27;cmake&#x27;, &#x27;--build&#x27;, &#x27;.&#x27;, &#x27;--config&#x27;, &#x27;Release&#x27;, &#x27;--&#x27;, &#x27;-j24&#x27;]

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.nodriver
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/4ajc1djzvwiznba28j5kirnf82dc4rnb-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/__init__.py&quot;, line 9, in &lt;module&gt;
    from nodriver import cdp
  File &quot;/nix/store/4ajc1djzvwiznba28j5kirnf82dc4rnb-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/cdp/__init__.py&quot;, line 6, in &lt;module&gt;
    from . import (accessibility, animation, audits, autofill, background_service, bluetooth_emulation, browser, css, cache_storage, cast, console, dom, dom_debugger, dom_snapshot, dom_storage, debugger, device_access, device_orientation, emulation, event_breakpoints, extensions, fed_cm, fetch, file_system, headless_experimental, heap_profiler, io, indexed_db, input_, inspector, layer_tree, log, media, memory, network, overlay, pwa, page, performance, performance_timeline, preload, profiler, runtime, schema, security, service_worker, storage, system_info, target, tethering, tracing, web_audio, web_authn)
  File &quot;/nix/store/4ajc1djzvwiznba28j5kirnf82dc4rnb-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/cdp/accessibility.py&quot;, line 14, in &lt;module&gt;
    from . import dom
  File &quot;/nix/store/4ajc1djzvwiznba28j5kirnf82dc4rnb-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/cdp/dom.py&quot;, line 14, in &lt;module&gt;
    from . import page
  File &quot;/nix/store/4ajc1djzvwiznba28j5kirnf82dc4rnb-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/cdp/page.py&quot;, line 16, in &lt;module&gt;
    from . import emulation
  File &quot;/nix/store/4ajc1djzvwiznba28j5kirnf82dc4rnb-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/cdp/emulation.py&quot;, line 15, in &lt;module&gt;
    from . import network
  File &quot;/nix/store/4ajc1djzvwiznba28j5kirnf82dc4rnb-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/cdp/network.py&quot;, line 1365
    #: JSON (�Inf).
             ^
SyntaxError: Non-UTF-8 code starting with &#x27;\xb1&#x27; on line 1365, but no encoding declared; see https://peps.python.org/pep-0263/ for details</pre>

---
### `aarch64-darwin` (sandbox = false)

  :white_check_mark: 4 packages built:

- vncdo (python313Packages.vncdo)
- vncdo.dist (python313Packages.vncdo.dist)
- python314Packages.vncdo
- python314Packages.vncdo.dist
