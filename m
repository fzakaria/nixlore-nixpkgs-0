From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.urwid: 3.0.3 -> 3.0.4
Date: Fri, 06 Feb 2026 04:50:03 +0000
Message-ID: <444912.c3857957781@nixpkgs.nixlore.dev>
In-Reply-To: <444912@nixpkgs.nixlore.dev>
References: <444912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444912#issuecomment-3857957781
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444912`
Commit: `f6eb2cc890cae8e64d9f7aa15b8f922d08700760`

---
### `x86_64-linux`

  :x: 20 packages failed to build:

- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- pq-cli
- pq-cli.dist
- python312Packages.mitmproxy
- python312Packages.mitmproxy.dist
- python312Packages.nomadnet
- python312Packages.nomadnet.dist
- shrinkray
- shrinkray.dist
- todoman
- todoman.dist
- todoman.doc
- todoman.man
- wapiti
- wapiti.dist
- world-wall-clock
- world-wall-clock.dist

  :white_check_mark: 94 packages built:

- alot
- alot.dist
- arcanechat-tui
- arcanechat-tui.dist
- auto-cpufreq
- auto-cpufreq.dist
- hachoir (python313Packages.hachoir)
- hachoir.dist (python313Packages.hachoir.dist)
- khal
- khal.dist
- khal.doc
- khal.man
- mongoaudit
- mongoaudit.dist
- pijuice (python313Packages.pijuice)
- pijuice.dist (python313Packages.pijuice.dist)
- python312Packages.bpython
- python312Packages.bpython.dist
- python312Packages.hachoir
- python312Packages.hachoir.dist
- python312Packages.pijuice
- python312Packages.pijuice.dist
- python312Packages.pudb
- python312Packages.pudb.dist
- python312Packages.python-fx
- python312Packages.python-fx.dist
- python312Packages.python-openzwave
- python312Packages.python-openzwave.dist
- python312Packages.recline
- python312Packages.recline.dist
- python312Packages.term-image
- python312Packages.term-image.dist
- python312Packages.upass
- python312Packages.upass.dist
- python312Packages.urwid
- python312Packages.urwid-readline
- python312Packages.urwid-readline.dist
- python312Packages.urwid-satext
- python312Packages.urwid-satext.dist
- python312Packages.urwid.dist
- python312Packages.urwidgets
- python312Packages.urwidgets.dist
- python312Packages.urwidtrees
- python312Packages.urwidtrees.dist
- python313Packages.bpython
- python313Packages.bpython.dist
- python313Packages.nomadnet
- python313Packages.nomadnet.dist
- python313Packages.pudb
- python313Packages.pudb.dist
- python313Packages.python-fx
- python313Packages.python-fx.dist
- python313Packages.python-openzwave
- python313Packages.python-openzwave.dist
- python313Packages.recline
- python313Packages.recline.dist
- python313Packages.term-image
- python313Packages.term-image.dist
- python313Packages.upass
- python313Packages.upass.dist
- python313Packages.urwid
- python313Packages.urwid-readline
- python313Packages.urwid-readline.dist
- python313Packages.urwid-satext
- python313Packages.urwid-satext.dist
- python313Packages.urwid.dist
- python313Packages.urwidgets
- python313Packages.urwidgets.dist
- python313Packages.urwidtrees
- python313Packages.urwidtrees.dist
- qemu-python-utils
- qemu-python-utils.dist
- s-tui
- s-tui.dist
- scli
- scriv
- scriv.dist
- stig
- stig.dist
- toot
- toot.dist
- topydo
- topydo.dist
- trackma-curses
- trackma-curses.dist
- upsies
- upsies.dist
- urlscan
- urlscan.dist
- vit
- vit.dist
- wikicurses
- wikicurses.dist
- wikicurses.man

---

Error logs: `x86_64-linux`

mitmproxy
<pre>adding &#x27;mitmproxy/utils/pyinstaller/hook-mitmproxy.py&#x27;
adding &#x27;mitmproxy/utils/pyinstaller/hook-mitmproxy.tools.web.py&#x27;
adding &#x27;mitmproxy-12.2.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;mitmproxy-12.2.1.dist-info/METADATA&#x27;
adding &#x27;mitmproxy-12.2.1.dist-info/WHEEL&#x27;
adding &#x27;mitmproxy-12.2.1.dist-info/entry_points.txt&#x27;
adding &#x27;mitmproxy-12.2.1.dist-info/top_level.txt&#x27;
adding &#x27;mitmproxy-12.2.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built mitmproxy-12.2.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/mitmproxy-12.2.1...OK
Repacking wheel as ./mitmproxy-12.2.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mitmproxy-12.2.1-py3-none-any.whl
  - urwid&lt;=3.0.3,&gt;=2.6.14 not satisfied by version 3.0.4</pre>

pq-cli
<pre>Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
The &quot;poetry.dev-dependencies&quot; section is deprecated and will be removed in a future version. Use &quot;poetry.group.dev.dependencies&quot; instead.
Successfully built pqcli-1.0.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/pqcli-1.0.2...OK
Repacking wheel as ./pqcli-1.0.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pqcli-1.0.2-py3-none-any.whl
  - urwid&lt;3.0.0,&gt;=2.1.2 not satisfied by version 3.0.4</pre>

shrinkray
<pre>  /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/inspect.py:1020: DeprecationWarning: urwid.treetools is moved to urwid.widget.treetools
    if ismodule(module) and hasattr(module, &#x27;__file__&#x27;):

../../nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/inspect.py:1021
  /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/inspect.py:1021: DeprecationWarning: urwid.treetools is moved to urwid.widget.treetools
    f = module.__file__

../../nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/inspect.py:922
  /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/inspect.py:922: DeprecationWarning: urwid.treetools is moved to urwid.widget.treetools
    if getattr(object, &#x27;__file__&#x27;, None):

../../nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/inspect.py:923
  /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/inspect.py:923: DeprecationWarning: urwid.treetools is moved to urwid.widget.treetools
    return object.__file__

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_main.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
======================== 24 warnings, 1 error in 5.20s =========================</pre>

todoman
<pre>tests/test_cli.py::test_two_events
  /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/inspect.py:1020: DeprecationWarning: urwid.treetools is moved to urwid.widget.treetools
    if ismodule(module) and hasattr(module, &#x27;__file__&#x27;):

tests/test_cli.py::test_two_events
  /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/inspect.py:1021: DeprecationWarning: urwid.treetools is moved to urwid.widget.treetools
    f = module.__file__

tests/test_cli.py::test_two_events
  /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/inspect.py:922: DeprecationWarning: urwid.treetools is moved to urwid.widget.treetools
    if getattr(object, &#x27;__file__&#x27;, None):

tests/test_cli.py::test_two_events
  /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/inspect.py:923: DeprecationWarning: urwid.treetools is moved to urwid.widget.treetools
    return object.__file__

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_ui.py::test_todo_editor_list - AttributeError: &#x27;bool&#x27; object has no attribute &#x27;name&#x27;
= 1 failed, 174 passed, 6 skipped, 10 deselected, 3 xfailed, 24 warnings in 4.81s =</pre>

world-wall-clock
<pre>tests/test_wwclock.py::TestAppScreenshotRun::test_run_app
  /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/inspect.py:1020: DeprecationWarning: urwid.treetools is moved to urwid.widget.treetools
    if ismodule(module) and hasattr(module, &#x27;__file__&#x27;):

tests/test_wwclock.py::TestAppScreenshotRun::test_run_app
  /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/inspect.py:1021: DeprecationWarning: urwid.treetools is moved to urwid.widget.treetools
    f = module.__file__

tests/test_wwclock.py::TestAppScreenshotRun::test_run_app
  /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/inspect.py:922: DeprecationWarning: urwid.treetools is moved to urwid.widget.treetools
    if getattr(object, &#x27;__file__&#x27;, None):

tests/test_wwclock.py::TestAppScreenshotRun::test_run_app
  /nix/store/slhpx9glq7vl99bwi93bgrhn3syv98s1-python3-3.13.11/lib/python3.13/inspect.py:923: DeprecationWarning: urwid.treetools is moved to urwid.widget.treetools
    return object.__file__

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_wwclock.py::TestAppScreenshotRun::test_run_app - io.UnsupportedOperation: redirected stdin is pseudofile, has no fileno()
================== 1 failed, 15 passed, 24 warnings in 0.56s ===================</pre>
