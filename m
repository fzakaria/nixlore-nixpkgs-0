From: "lesbiannix" <lesbiannix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tree-sitter-markdown: 0.5.0 -> 0.5.1
Date: Thu, 18 Sep 2025 22:37:29 +0000
Message-ID: <444135.c3309917965@nixpkgs.nixlore.dev>
In-Reply-To: <444135@nixpkgs.nixlore.dev>
References: <444135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444135#issuecomment-3309917965
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444135`
Commit: `68f62a7ed616395c9f980e3bbfb8b3a1919f93af`

---
### `x86_64-linux`

  :x: 28 packages failed to build:

- memray
- memray.dist
- oterm
- oterm.dist
- python312Packages.manifestoo
- python312Packages.manifestoo.dist
- python312Packages.pytest-textual-snapshot
- python312Packages.pytest-textual-snapshot.dist
- python312Packages.textual
- python312Packages.textual-autocomplete
- python312Packages.textual-autocomplete.dist
- python312Packages.textual-dev
- python312Packages.textual-dev.dist
- python312Packages.textual-fastdatatable
- python312Packages.textual-fastdatatable.dist
- python312Packages.textual-serve
- python312Packages.textual-serve.dist
- python312Packages.textual-slider
- python312Packages.textual-slider.dist
- python312Packages.textual-textarea
- python312Packages.textual-textarea.dist
- python312Packages.textual-universal-directorytree
- python312Packages.textual-universal-directorytree.dist
- python312Packages.textual.dist
- python312Packages.tt-flash
- python312Packages.tt-flash.dist
- python312Packages.tt-tools-common
- python312Packages.tt-tools-common.dist

  :white_check_mark: 63 packages built:

- bagels
- bagels.dist
- browsr
- browsr.dist
- dooit
- dooit-extras
- dooit-extras.dist
- dooit.dist
- frogmouth
- frogmouth.dist
- harlequin
- harlequin.dist
- isd
- isd.dist
- isponsorblocktv
- isponsorblocktv.dist
- mutmut
- mutmut.dist
- posting
- posting.dist
- python312Packages.tree-sitter-markdown
- python312Packages.tree-sitter-markdown.dist
- python313Packages.manifestoo
- python313Packages.manifestoo.dist
- python313Packages.pytest-textual-snapshot
- python313Packages.pytest-textual-snapshot.dist
- python313Packages.textual
- python313Packages.textual-autocomplete
- python313Packages.textual-autocomplete.dist
- python313Packages.textual-dev
- python313Packages.textual-dev.dist
- python313Packages.textual-fastdatatable
- python313Packages.textual-fastdatatable.dist
- python313Packages.textual-serve
- python313Packages.textual-serve.dist
- python313Packages.textual-slider
- python313Packages.textual-slider.dist
- python313Packages.textual-textarea
- python313Packages.textual-textarea.dist
- python313Packages.textual-universal-directorytree
- python313Packages.textual-universal-directorytree.dist
- python313Packages.textual.dist
- python313Packages.tree-sitter-markdown
- python313Packages.tree-sitter-markdown.dist
- python313Packages.tt-flash
- python313Packages.tt-flash.dist
- python313Packages.tt-tools-common
- python313Packages.tt-tools-common.dist
- rexi
- rexi.dist
- rich-cli
- rich-cli.dist
- smassh
- smassh.dist
- streamcontroller
- tftui
- tftui.dist
- toolong
- toolong.dist
- upiano
- upiano.dist
- wsrepl
- wsrepl.dist

---

Error logs: `x86_64-linux`

memray
<pre>                remaining = self._remaining_time(endtime)
                if remaining &lt;= 0:
&gt;                   raise TimeoutExpired(self.args, timeout)
E                   subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/bin/python3.13&#x27;, &#x27;-Xdev&#x27;, &#x27;-c&#x27;, &#x27;\nfrom memray import Tracker\nfrom memray._test import MemoryAllocator\n\n\ndef apple():\n    banana()\n\n\ndef banana():\n    allocator.valloc(1024 * 10)\n    animal.switch()\n    allocator.valloc(1024 * 30)\n\n\ndef ant():\n    allocator.valloc(1024 * 20)\n    fruit.switch()\n    allocator.valloc(1024 * 40)\n    bat()\n    allocator.valloc(1024 * 60)\n\n\ndef bat():\n    allocator.valloc(1024 * 50)\n\n\ndef test():\n    fruit.switch()\n    assert fruit.dead\n    animal.switch()\n    assert animal.dead\n    allocator.valloc(1024 * 70)\n\n\nallocator = MemoryAllocator()\noutput = &quot;/build/pytest-of-nixbld/pytest-0/test_importing_greenlet_after_0/test.bin&quot;\n\nwith Tracker(output):\n    import greenlet\n\n    fruit = greenlet.greenlet(apple)\n    animal = greenlet.greenlet(ant)\n    test()\n&#x27;]&#x27; timed out after 5 seconds

/nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/subprocess.py:2058: TimeoutExpired
----------------------------- Captured stderr call -----------------------------
⚠ Memray support for Greenlet is experimental ⚠
Please report any issues at https://github.com/bloomberg/memray/issues

=============================== warnings summary ===============================
tests/integration/test_processes.py: 73 warnings
  /nix/store/829wb290i87wngxlh404klwxql5v18p4-python3-3.13.7/lib/python3.13/multiprocessing/popen_fork.py:67: DeprecationWarning: This process (pid=3216) is multi-threaded, use of fork() may lead to deadlocks in the child.
    self.pid = os.fork()

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/integration/test_greenlet.py::test_importing_greenlet_after_tracking_starts - subprocess.TimeoutExpired: Command &#x27;[&#x27;/nix/store/829wb290i87wngxlh404klwxql...
= 1 failed, 500 passed, 12 skipped, 27 deselected, 73 warnings in 441.94s (0:07:21) =</pre>

python312Packages.manifestoo
<pre>tests/test_addons_path.py ......                                         [  8%]
tests/test_addons_selection.py ...                                       [ 12%]
tests/test_cmd_check_dev_status.py .............                         [ 29%]
tests/test_cmd_check_licenses.py ........                                [ 40%]
tests/test_cmd_list.py ...                                               [ 44%]
tests/test_cmd_list_codepends.py ........                                [ 54%]
tests/test_cmd_list_depends.py .........                                 [ 66%]
tests/test_cmd_list_external_dependencies.py ....                        [ 72%]
tests/test_dependency_iterator.py ..                                     [ 74%]
tests/test_echo.py .......                                               [ 84%]
tests/test_list_missing.py .                                             [ 85%]
tests/test_tree.py .                                                     [ 86%]
tests/test_utils.py ..........                                           [100%]

============================== 75 passed in 3.07s ==============================
Finished executing pytestCheckPhase
Running phase: pytestcachePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestcachePhase&quot; }
Running phase: pytestRemoveBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestRemoveBytecodePhase&quot; }</pre>

python312Packages.pytest-textual-snapshot
<pre>checking for references to /build/ in /nix/store/y9bmaz9bmy9sb2njg5gp6i89n7lpklvx-python3.12-pytest-textual-snapshot-1.1.0...
patching script interpreter paths in /nix/store/y9bmaz9bmy9sb2njg5gp6i89n7lpklvx-python3.12-pytest-textual-snapshot-1.1.0
stripping (with command strip and flags -S -p) in  /nix/store/y9bmaz9bmy9sb2njg5gp6i89n7lpklvx-python3.12-pytest-textual-snapshot-1.1.0/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/0c0x94x0bgbpiimbff2jn79i93ypnyhz-python3.12-pytest-textual-snapshot-1.1.0-dist
checking for references to /build/ in /nix/store/0c0x94x0bgbpiimbff2jn79i93ypnyhz-python3.12-pytest-textual-snapshot-1.1.0-dist...
patching script interpreter paths in /nix/store/0c0x94x0bgbpiimbff2jn79i93ypnyhz-python3.12-pytest-textual-snapshot-1.1.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pytest_textual_snapshot
Running phase: pytestcachePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestcachePhase&quot; }
Running phase: pytestRemoveBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestRemoveBytecodePhase&quot; }</pre>

python312Packages.textual
<pre>            assert visibility == [True, False]
            await pilot.press(&quot;space&quot;)
&gt;           assert visibility == [True, False, True]
E           assert [True, False] == [True, False, True]
E
E             Right contains one more item: True
E             Use -v to get more diff

tests/test_widget_visibility.py:34: AssertionError
=============================== warnings summary ===============================
tests/text_area/test_edit_via_bindings.py::test_delete_word_right_at_end_of_line
  /nix/store/sg0127cxx4nzj4fvm3jg3j8nl3q1c9cd-python3.12-textual-6.1.0/lib/python3.12/site-packages/textual/_compositor.py:1141: RuntimeWarning: coroutine &#x27;test_async_reactive_watch_callbacks_go_on_the_watcher.&lt;locals&gt;.MyApp.callback&#x27; was never awaited
    render_strips = [Strip.join(chop.values()) for chop in chops]
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_widget_visibility.py::test_hide - assert [True, False] == [True, False, True]
== 1 failed, 2908 passed, 1 skipped, 4 xfailed, 1 warning in 86.23s (0:01:26) ==</pre>

python312Packages.textual-autocomplete
<pre>Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/0d98sax7k3wl23a6jbc9n3369z77c5ha-python3.12-textual-autocomplete-4.0.5
checking for references to /build/ in /nix/store/0d98sax7k3wl23a6jbc9n3369z77c5ha-python3.12-textual-autocomplete-4.0.5...
patching script interpreter paths in /nix/store/0d98sax7k3wl23a6jbc9n3369z77c5ha-python3.12-textual-autocomplete-4.0.5
stripping (with command strip and flags -S -p) in  /nix/store/0d98sax7k3wl23a6jbc9n3369z77c5ha-python3.12-textual-autocomplete-4.0.5/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/69s0q6imvh9nrz500vp47dvdnlydi162-python3.12-textual-autocomplete-4.0.5-dist
checking for references to /build/ in /nix/store/69s0q6imvh9nrz500vp47dvdnlydi162-python3.12-textual-autocomplete-4.0.5-dist...
patching script interpreter paths in /nix/store/69s0q6imvh9nrz500vp47dvdnlydi162-python3.12-textual-autocomplete-4.0.5-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: textual typing_extensions</pre>

python312Packages.textual-dev
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/j0q7nd2rb8car353vahba278jqncxbca-python3.12-textual-dev-1.7.0
checking for references to /build/ in /nix/store/j0q7nd2rb8car353vahba278jqncxbca-python3.12-textual-dev-1.7.0...
patching script interpreter paths in /nix/store/j0q7nd2rb8car353vahba278jqncxbca-python3.12-textual-dev-1.7.0
stripping (with command strip and flags -S -p) in  /nix/store/j0q7nd2rb8car353vahba278jqncxbca-python3.12-textual-dev-1.7.0/lib /nix/store/j0q7nd2rb8car353vahba278jqncxbca-python3.12-textual-dev-1.7.0/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/dsx96k8d7qpg05c9w7l5wxy13di3b63l-python3.12-textual-dev-1.7.0-dist
checking for references to /build/ in /nix/store/dsx96k8d7qpg05c9w7l5wxy13di3b63l-python3.12-textual-dev-1.7.0-dist...
patching script interpreter paths in /nix/store/dsx96k8d7qpg05c9w7l5wxy13di3b63l-python3.12-textual-dev-1.7.0-dist
Rewriting #!/nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/bin/python3.12 to #!/nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11
wrapping `/nix/store/j0q7nd2rb8car353vahba278jqncxbca-python3.12-textual-dev-1.7.0/bin/textual&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: textual_dev</pre>

python312Packages.textual-fastdatatable
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestRemoveBytecodePhase&quot; }
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest --ignore-glob=tests/snapshot_tests/test_snapshots.py
============================= test session starts ==============================
platform linux -- Python 3.12.11, pytest-8.4.1, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: asyncio-1.1.0, textual-snapshot-1.1.0, syrupy-4.9.1
asyncio: mode=Mode.STRICT, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collecting ...
collected 30 items

tests/unit_tests/test_arrow_backend.py ..........                        [ 33%]
tests/unit_tests/test_backends.py ..................                     [ 93%]
tests/unit_tests/test_create_backend.py ..                               [100%]

============================== 30 passed in 0.60s ==============================
Finished executing pytestCheckPhase</pre>

python312Packages.textual-serve
<pre>Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/89169akyl674jbpzdq9yfhhfyyhzwhvd-python3.12-textual-serve-1.1.2
checking for references to /build/ in /nix/store/89169akyl674jbpzdq9yfhhfyyhzwhvd-python3.12-textual-serve-1.1.2...
patching script interpreter paths in /nix/store/89169akyl674jbpzdq9yfhhfyyhzwhvd-python3.12-textual-serve-1.1.2
stripping (with command strip and flags -S -p) in  /nix/store/89169akyl674jbpzdq9yfhhfyyhzwhvd-python3.12-textual-serve-1.1.2/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/2zk61q4dd33q0wlwckrnhn88qbd98adf-python3.12-textual-serve-1.1.2-dist
checking for references to /build/ in /nix/store/2zk61q4dd33q0wlwckrnhn88qbd98adf-python3.12-textual-serve-1.1.2-dist...
patching script interpreter paths in /nix/store/2zk61q4dd33q0wlwckrnhn88qbd98adf-python3.12-textual-serve-1.1.2-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: textual_serve</pre>

python312Packages.textual-slider
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/49sn0bynjdyc4ynvyz0m93adk3z88gkh-python3.12-textual-slider-0.2.0
checking for references to /build/ in /nix/store/49sn0bynjdyc4ynvyz0m93adk3z88gkh-python3.12-textual-slider-0.2.0...
patching script interpreter paths in /nix/store/49sn0bynjdyc4ynvyz0m93adk3z88gkh-python3.12-textual-slider-0.2.0
stripping (with command strip and flags -S -p) in  /nix/store/49sn0bynjdyc4ynvyz0m93adk3z88gkh-python3.12-textual-slider-0.2.0/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/dpvks7z5af6pymb2q6npqx366agzw9x3-python3.12-textual-slider-0.2.0-dist
checking for references to /build/ in /nix/store/dpvks7z5af6pymb2q6npqx366agzw9x3-python3.12-textual-slider-0.2.0-dist...
patching script interpreter paths in /nix/store/dpvks7z5af6pymb2q6npqx366agzw9x3-python3.12-textual-slider-0.2.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase</pre>

python312Packages.textual-textarea
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: textual_textarea
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_keys\)
============================= test session starts ==============================
platform linux -- Python 3.12.11, pytest-8.4.1, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
plugins: asyncio-1.1.0
asyncio: mode=Mode.STRICT, asyncio_default_fixture_loop_scope=None, asyncio_default_test_loop_scope=function
collecting ...
collecting 12 items
collected 104 items / 33 deselected / 71 selected

tests/functional_tests/test_autocomplete.py ..........</pre>

python312Packages.textual-universal-directorytree
<pre>shrinking RPATHs of ELF executables and libraries in /nix/store/n118j9jc7mb8gc2mx5nflw4ng2d2vsmv-python3.12-textual-universal-directorytree-1.7.0
checking for references to /build/ in /nix/store/n118j9jc7mb8gc2mx5nflw4ng2d2vsmv-python3.12-textual-universal-directorytree-1.7.0...
patching script interpreter paths in /nix/store/n118j9jc7mb8gc2mx5nflw4ng2d2vsmv-python3.12-textual-universal-directorytree-1.7.0
stripping (with command strip and flags -S -p) in  /nix/store/n118j9jc7mb8gc2mx5nflw4ng2d2vsmv-python3.12-textual-universal-directorytree-1.7.0/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/i1dsxlbkjnjvn3jmg4cmya1cf1xbzvlp-python3.12-textual-universal-directorytree-1.7.0-dist
checking for references to /build/ in /nix/store/i1dsxlbkjnjvn3jmg4cmya1cf1xbzvlp-python3.12-textual-universal-directorytree-1.7.0-dist...
patching script interpreter paths in /nix/store/i1dsxlbkjnjvn3jmg4cmya1cf1xbzvlp-python3.12-textual-universal-directorytree-1.7.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: textual_universal_directorytree</pre>

python312Packages.tt-flash
<pre>patching script interpreter paths in /nix/store/azp5jajcfq4nva93k5il4g3xm5j5jx4j-python3.12-tt-flash-3.3.3
stripping (with command strip and flags -S -p) in  /nix/store/azp5jajcfq4nva93k5il4g3xm5j5jx4j-python3.12-tt-flash-3.3.3/lib /nix/store/azp5jajcfq4nva93k5il4g3xm5j5jx4j-python3.12-tt-flash-3.3.3/bin
shrinking RPATHs of ELF executables and libraries in /nix/store/gnckbb4ywsxqwxjyim80f380p59w56lj-python3.12-tt-flash-3.3.3-dist
checking for references to /build/ in /nix/store/gnckbb4ywsxqwxjyim80f380p59w56lj-python3.12-tt-flash-3.3.3-dist...
patching script interpreter paths in /nix/store/gnckbb4ywsxqwxjyim80f380p59w56lj-python3.12-tt-flash-3.3.3-dist
Rewriting #!/nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11/bin/python3.12 to #!/nix/store/zsbkvanzzx4dd5va9ivsx83rs12d4dsv-python3-3.12.11
wrapping `/nix/store/azp5jajcfq4nva93k5il4g3xm5j5jx4j-python3.12-tt-flash-3.3.3/bin/tt-flash&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: tt_flash</pre>

python312Packages.tt-tools-common
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
shrinking RPATHs of ELF executables and libraries in /nix/store/6x8qkj81scaqlf4hrxkhdgv6p8a7ma33-python3.12-tt-tools-common-1.4.25
checking for references to /build/ in /nix/store/6x8qkj81scaqlf4hrxkhdgv6p8a7ma33-python3.12-tt-tools-common-1.4.25...
patching script interpreter paths in /nix/store/6x8qkj81scaqlf4hrxkhdgv6p8a7ma33-python3.12-tt-tools-common-1.4.25
stripping (with command strip and flags -S -p) in  /nix/store/6x8qkj81scaqlf4hrxkhdgv6p8a7ma33-python3.12-tt-tools-common-1.4.25/lib
shrinking RPATHs of ELF executables and libraries in /nix/store/n4wp31i6miwf2fcqdzwjff8qq63sqaby-python3.12-tt-tools-common-1.4.25-dist
checking for references to /build/ in /nix/store/n4wp31i6miwf2fcqdzwjff8qq63sqaby-python3.12-tt-tools-common-1.4.25-dist...
patching script interpreter paths in /nix/store/n4wp31i6miwf2fcqdzwjff8qq63sqaby-python3.12-tt-tools-common-1.4.25-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase</pre>
