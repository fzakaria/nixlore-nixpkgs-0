From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python314Packages.pscript: fix build, python314Packages.timetagger: 25.12.1 -> 26.1.1
Date: Mon, 05 Jan 2026 20:49:13 +0000
Message-ID: <477264.c3712035702@nixpkgs.nixlore.dev>
In-Reply-To: <477264@nixpkgs.nixlore.dev>
References: <477264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477264#issuecomment-3712035702
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477264`
Commit: `a55a53d9a124299c1fd3d6e56a5f71b379af2cb9`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python314Packages.nicegui
- python314Packages.nicegui-highcharts
- python314Packages.nicegui-highcharts.dist
- python314Packages.nicegui.dist
- python314Packages.timetagger
- python314Packages.timetagger.dist
- python314Packages.vbuild
- python314Packages.vbuild.dist

  :white_check_mark: 13 packages built:

- python313Packages.nicegui
- python313Packages.nicegui-highcharts
- python313Packages.nicegui-highcharts.dist
- python313Packages.nicegui.dist
- python313Packages.pscript
- python313Packages.pscript.dist
- python313Packages.timetagger
- python313Packages.timetagger.dist
- python313Packages.vbuild
- python313Packages.vbuild.dist
- python314Packages.pscript
- python314Packages.pscript.dist
- timetagger

---

Error logs: `x86_64-linux`

python314Packages.timetagger
<pre>    for name, val in zip(names, args):
  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_server_apiserver.py::test_auth - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
FAILED tests/test_server_apiserver.py::test_fails - assert 401 == 404
FAILED tests/test_server_apiserver.py::test_settings - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
FAILED tests/test_server_apiserver.py::test_records - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
FAILED tests/test_server_apiserver.py::test_records_get - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
FAILED tests/test_server_apiserver.py::test_records_get_running_filter - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
FAILED tests/test_server_apiserver.py::test_records_get_hidden_filter - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
FAILED tests/test_server_apiserver.py::test_records_get_tag_filter - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
FAILED tests/test_server_apiserver.py::test_records_get_combined_filters - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
FAILED tests/test_server_apiserver.py::test_updates - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
FAILED tests/test_server_apiserver.py::test_webtoken - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
FAILED tests/test_server_apiserver.py::test_apitoken - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
FAILED tests/test_server_apiserver.py::test_version - RuntimeError: There is no current event loop in thread &#x27;MainThread&#x27;.
================== 13 failed, 30 passed, 4 warnings in 6.05s ===================</pre>

python314Packages.vbuild
<pre>Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/pmb8clh66mryha2ijzz3dg969drrkgj7-python3-3.14.2/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1398, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/fkhshdpxvq5mar4smqznl5v5pgrv5nli-python3.14-vbuild-0.8.2/lib/python3.14/site-packages/vbuild/__init__.py&quot;, line 33, in &lt;module&gt;
    hasLess = bool(pkgutil.find_loader(&quot;lesscpy&quot;))
                   ^^^^^^^^^^^^^^^^^^^
AttributeError: module &#x27;pkgutil&#x27; has no attribute &#x27;find_loader&#x27;</pre>
