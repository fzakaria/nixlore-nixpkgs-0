From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python314Packages.pscript: fix build, python314Packages.timetagger: 25.12.1 -> 26.1.1
Date: Mon, 05 Jan 2026 22:48:32 +0000
Message-ID: <477264.c3712351063@nixpkgs.nixlore.dev>
In-Reply-To: <477264@nixpkgs.nixlore.dev>
References: <477264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477264#issuecomment-3712351063
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 477264`
Commit: `9dc472491ae87759af80b5b5238cc870525717b4`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python314Packages.nicegui
- python314Packages.nicegui-highcharts
- python314Packages.nicegui-highcharts.dist
- python314Packages.nicegui.dist
- python314Packages.vbuild
- python314Packages.vbuild.dist

  :white_check_mark: 15 packages built:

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
- python314Packages.timetagger
- python314Packages.timetagger.dist
- timetagger

---

Error logs: `x86_64-linux`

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
