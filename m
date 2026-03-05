From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.mss: make tests less flaky
Date: Thu, 05 Mar 2026 21:07:51 +0000
Message-ID: <496367.c4007797165@nixpkgs.nixlore.dev>
In-Reply-To: <496367@nixpkgs.nixlore.dev>
References: <496367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496367#issuecomment-4007797165
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496367`
Commit: [`a8bce0c17070caccdb1612e0ecdb54d108c6fe3b`](https://github.com/NixOS/nixpkgs/commit/a8bce0c17070caccdb1612e0ecdb54d108c6fe3b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a8bce0c17070caccdb1612e0ecdb54d108c6fe3b..pull/496367/head))
Merge: [`0c00beee200fbbb341f8a63714feba67d3925133`](https://github.com/NixOS/nixpkgs/commit/0c00beee200fbbb341f8a63714feba67d3925133)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/22727884283

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.nodriver
- python314Packages.nodriver.dist

  :white_check_mark: 17 packages built:

- ledfx
- ledfx.dist
- owocr
- owocr.dist
- python313Packages.mss
- python313Packages.mss.dist
- python313Packages.nodriver
- python313Packages.nodriver.dist
- python313Packages.pyscreenshot
- python313Packages.pyscreenshot.dist
- python314Packages.mss
- python314Packages.mss.dist
- python314Packages.pyscreenshot
- python314Packages.pyscreenshot.dist
- yubioath-flutter
- yubioath-flutter.debug
- yubioath-flutter.pubcache

---

Error logs: `x86_64-linux`

python314Packages.nodriver
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/r0vdndah3wbl74cyhxjwasi2v7qbbrym-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/__init__.py&quot;, line 9, in &lt;module&gt;
    from nodriver import cdp
  File &quot;/nix/store/r0vdndah3wbl74cyhxjwasi2v7qbbrym-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/cdp/__init__.py&quot;, line 6, in &lt;module&gt;
    from . import (accessibility, animation, audits, autofill, background_service, bluetooth_emulation, browser, css, cache_storage, cast, console, dom, dom_debugger, dom_snapshot, dom_storage, debugger, device_access, device_orientation, emulation, event_breakpoints, extensions, fed_cm, fetch, file_system, headless_experimental, heap_profiler, io, indexed_db, input_, inspector, layer_tree, log, media, memory, network, overlay, pwa, page, performance, performance_timeline, preload, profiler, runtime, schema, security, service_worker, storage, system_info, target, tethering, tracing, web_audio, web_authn)
  File &quot;/nix/store/r0vdndah3wbl74cyhxjwasi2v7qbbrym-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/cdp/accessibility.py&quot;, line 14, in &lt;module&gt;
    from . import dom
  File &quot;/nix/store/r0vdndah3wbl74cyhxjwasi2v7qbbrym-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/cdp/dom.py&quot;, line 14, in &lt;module&gt;
    from . import page
  File &quot;/nix/store/r0vdndah3wbl74cyhxjwasi2v7qbbrym-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/cdp/page.py&quot;, line 16, in &lt;module&gt;
    from . import emulation
  File &quot;/nix/store/r0vdndah3wbl74cyhxjwasi2v7qbbrym-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/cdp/emulation.py&quot;, line 15, in &lt;module&gt;
    from . import network
  File &quot;/nix/store/r0vdndah3wbl74cyhxjwasi2v7qbbrym-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/cdp/network.py&quot;, line 1365
    #: JSON (�Inf).
             ^
SyntaxError: Non-UTF-8 code starting with &#x27;\xb1&#x27; on line 1365, but no encoding declared; see https://peps.python.org/pep-0263/ for details</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python314Packages.nodriver
- python314Packages.nodriver.dist

  :white_check_mark: 17 packages built:

- ledfx
- ledfx.dist
- owocr
- owocr.dist
- python313Packages.mss
- python313Packages.mss.dist
- python313Packages.nodriver
- python313Packages.nodriver.dist
- python313Packages.pyscreenshot
- python313Packages.pyscreenshot.dist
- python314Packages.mss
- python314Packages.mss.dist
- python314Packages.pyscreenshot
- python314Packages.pyscreenshot.dist
- yubioath-flutter
- yubioath-flutter.debug
- yubioath-flutter.pubcache

---

Error logs: `aarch64-linux`

python314Packages.nodriver
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/i4wzwphar2bd3x4qd8v38wr9whmmkz4c-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/__init__.py&quot;, line 9, in &lt;module&gt;
    from nodriver import cdp
  File &quot;/nix/store/i4wzwphar2bd3x4qd8v38wr9whmmkz4c-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/cdp/__init__.py&quot;, line 6, in &lt;module&gt;
    from . import (accessibility, animation, audits, autofill, background_service, bluetooth_emulation, browser, css, cache_storage, cast, console, dom, dom_debugger, dom_snapshot, dom_storage, debugger, device_access, device_orientation, emulation, event_breakpoints, extensions, fed_cm, fetch, file_system, headless_experimental, heap_profiler, io, indexed_db, input_, inspector, layer_tree, log, media, memory, network, overlay, pwa, page, performance, performance_timeline, preload, profiler, runtime, schema, security, service_worker, storage, system_info, target, tethering, tracing, web_audio, web_authn)
  File &quot;/nix/store/i4wzwphar2bd3x4qd8v38wr9whmmkz4c-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/cdp/accessibility.py&quot;, line 14, in &lt;module&gt;
    from . import dom
  File &quot;/nix/store/i4wzwphar2bd3x4qd8v38wr9whmmkz4c-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/cdp/dom.py&quot;, line 14, in &lt;module&gt;
    from . import page
  File &quot;/nix/store/i4wzwphar2bd3x4qd8v38wr9whmmkz4c-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/cdp/page.py&quot;, line 16, in &lt;module&gt;
    from . import emulation
  File &quot;/nix/store/i4wzwphar2bd3x4qd8v38wr9whmmkz4c-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/cdp/emulation.py&quot;, line 15, in &lt;module&gt;
    from . import network
  File &quot;/nix/store/i4wzwphar2bd3x4qd8v38wr9whmmkz4c-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/cdp/network.py&quot;, line 1365
    #: JSON (�Inf).
             ^
SyntaxError: Non-UTF-8 code starting with &#x27;\xb1&#x27; on line 1365, but no encoding declared; see https://peps.python.org/pep-0263/ for details</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- python313Packages.pyscreenshot
- python313Packages.pyscreenshot.dist
- python314Packages.nodriver
- python314Packages.nodriver.dist
- python314Packages.pyscreenshot
- python314Packages.pyscreenshot.dist

  :white_check_mark: 6 packages built:

- python313Packages.mss
- python313Packages.mss.dist
- python313Packages.nodriver
- python313Packages.nodriver.dist
- python314Packages.mss
- python314Packages.mss.dist

---

Error logs: `aarch64-darwin`

python314Packages.nodriver
<pre>  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/d7dy0hj8bhffj45pa7lwbpvdk945zy97-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/__init__.py&quot;, line 9, in &lt;module&gt;
    from nodriver import cdp
  File &quot;/nix/store/d7dy0hj8bhffj45pa7lwbpvdk945zy97-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/cdp/__init__.py&quot;, line 6, in &lt;module&gt;
    from . import (accessibility, animation, audits, autofill, background_service, bluetooth_emulation, browser, css, cache_storage, cast, console, dom, dom_debugger, dom_snapshot, dom_storage, debugger, device_access, device_orientation, emulation, event_breakpoints, extensions, fed_cm, fetch, file_system, headless_experimental, heap_profiler, io, indexed_db, input_, inspector, layer_tree, log, media, memory, network, overlay, pwa, page, performance, performance_timeline, preload, profiler, runtime, schema, security, service_worker, storage, system_info, target, tethering, tracing, web_audio, web_authn)
  File &quot;/nix/store/d7dy0hj8bhffj45pa7lwbpvdk945zy97-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/cdp/accessibility.py&quot;, line 14, in &lt;module&gt;
    from . import dom
  File &quot;/nix/store/d7dy0hj8bhffj45pa7lwbpvdk945zy97-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/cdp/dom.py&quot;, line 14, in &lt;module&gt;
    from . import page
  File &quot;/nix/store/d7dy0hj8bhffj45pa7lwbpvdk945zy97-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/cdp/page.py&quot;, line 16, in &lt;module&gt;
    from . import emulation
  File &quot;/nix/store/d7dy0hj8bhffj45pa7lwbpvdk945zy97-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/cdp/emulation.py&quot;, line 15, in &lt;module&gt;
    from . import network
  File &quot;/nix/store/d7dy0hj8bhffj45pa7lwbpvdk945zy97-python3.14-nodriver-0.48.1/lib/python3.14/site-packages/nodriver/cdp/network.py&quot;, line 1365
    #: JSON (�Inf).
             ^
SyntaxError: Non-UTF-8 code starting with &#x27;\xb1&#x27; on line 1365, but no encoding declared; see https://peps.python.org/pep-0263/ for details</pre>
