From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.urwid: 3.0.3 -> 3.0.4
Date: Fri, 06 Feb 2026 05:00:58 +0000
Message-ID: <444912.c3857987656@nixpkgs.nixlore.dev>
In-Reply-To: <444912@nixpkgs.nixlore.dev>
References: <444912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444912#issuecomment-3857987656
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444912`
Commit: `8626f0298ea92a83afc86db2cacc9028e8a1cf34`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- python314Packages.python-fx
- python314Packages.python-fx.dist
- shrinkray
- shrinkray.dist
- todoman
- todoman.dist
- todoman.doc
- todoman.man
- world-wall-clock
- world-wall-clock.dist

  :white_check_mark: 104 packages built:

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
- mitmproxy (python313Packages.mitmproxy)
- mitmproxy.dist (python313Packages.mitmproxy.dist)
- mitmproxy2swagger
- mitmproxy2swagger.dist
- mongoaudit
- mongoaudit.dist
- pijuice (python313Packages.pijuice)
- pijuice.dist (python313Packages.pijuice.dist)
- pq-cli
- pq-cli.dist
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
- python314Packages.bpython
- python314Packages.bpython.dist
- python314Packages.hachoir
- python314Packages.hachoir.dist
- python314Packages.mitmproxy
- python314Packages.mitmproxy.dist
- python314Packages.nomadnet
- python314Packages.nomadnet.dist
- python314Packages.pijuice
- python314Packages.pijuice.dist
- python314Packages.pudb
- python314Packages.pudb.dist
- python314Packages.python-openzwave
- python314Packages.python-openzwave.dist
- python314Packages.recline
- python314Packages.recline.dist
- python314Packages.term-image
- python314Packages.term-image.dist
- python314Packages.upass
- python314Packages.upass.dist
- python314Packages.urwid
- python314Packages.urwid-readline
- python314Packages.urwid-readline.dist
- python314Packages.urwid-satext
- python314Packages.urwid-satext.dist
- python314Packages.urwid.dist
- python314Packages.urwidgets
- python314Packages.urwidgets.dist
- python314Packages.urwidtrees
- python314Packages.urwidtrees.dist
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
- wapiti
- wapiti.dist
- wikicurses
- wikicurses.dist
- wikicurses.man

---

Error logs: `x86_64-linux`

python314Packages.python-fx
<pre>    return _signature_from_callable(obj, sigcls=cls,
                                    follow_wrapper_chains=follow_wrapped,
                                    globals=globals, locals=locals, eval_str=eval_str,
                                    annotation_format=annotation_format)
  File &quot;/nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/lib/python3.14/inspect.py&quot;, line 2511, in _signature_from_callable
    return _signature_from_function(sigcls, obj,
                                    skip_bound_arg=skip_bound_arg,
                                    globals=globals, locals=locals, eval_str=eval_str,
                                    annotation_format=annotation_format)
  File &quot;/nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/lib/python3.14/inspect.py&quot;, line 2334, in _signature_from_function
    annotations = get_annotations(func, globals=globals, locals=locals, eval_str=eval_str,
                                  format=annotation_format)
  File &quot;/nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/lib/python3.14/annotationlib.py&quot;, line 957, in get_annotations
    ann = _get_dunder_annotations(obj)
  File &quot;/nix/store/hd3h6gjpy7pf5himwf8sfqb3108pz5ld-python3-3.14.2/lib/python3.14/annotationlib.py&quot;, line 1137, in _get_dunder_annotations
    ann = getattr(obj, &quot;__annotations__&quot;, None)
  File &quot;/nix/store/h2wfbm6x6vlhppnznqvnv38pf98bssdf-python3.14-python-fx-0.3.2/lib/python3.14/site-packages/pyfx/model/common/jsonpath/JSONPathListener.py&quot;, line 106, in __annotate__
    def exitFieldAccessor(self, ctx:JSONPathParser.FieldAccessorContext):
                                    ^^^^^^^^^^^^^^
NameError: name &#x27;JSONPathParser&#x27; is not defined</pre>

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
======================== 24 warnings, 1 error in 3.23s =========================</pre>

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
= 1 failed, 174 passed, 6 skipped, 10 deselected, 3 xfailed, 24 warnings in 4.49s =</pre>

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
================== 1 failed, 15 passed, 24 warnings in 0.46s ===================</pre>
