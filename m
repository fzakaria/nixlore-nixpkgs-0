From: "alapshin" <alapshin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314Packages.fava: 1.30.7 -> 1.30.9
Date: Mon, 12 Jan 2026 20:16:40 +0000
Message-ID: <476644.c3740327167@nixpkgs.nixlore.dev>
In-Reply-To: <476644@nixpkgs.nixlore.dev>
References: <476644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476644#issuecomment-3740327167
X-GitHub-Login: alapshin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 476644`
Commit: `465a1f69ff0e99f1236996dffbc7ef86c8b85236`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.fava-dashboards
- python313Packages.fava-dashboards.dist
- python314Packages.fava-dashboards
- python314Packages.fava-dashboards.dist

  :white_check_mark: 12 packages built:

- fava (python313Packages.fava)
- fava-investor (python313Packages.fava-investor)
- fava-investor.dist (python313Packages.fava-investor.dist)
- fava.dist (python313Packages.fava.dist)
- python313Packages.fava-portfolio-returns
- python313Packages.fava-portfolio-returns.dist
- python314Packages.fava
- python314Packages.fava-investor
- python314Packages.fava-investor.dist
- python314Packages.fava-portfolio-returns
- python314Packages.fava-portfolio-returns.dist
- python314Packages.fava.dist

---

Error logs: `x86_64-linux`

python313Packages.fava-dashboards
<pre>Check whether the following modules can be imported: fava_dashboards
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/qzc04a3npl70cyyy6flnnrb2ig3kayxm-python3-3.13.11/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/dy810ykganliycqs9zl0040qdbki8p86-python3.13-fava-dashboards-1.2.0/lib/python3.13/site-packages/fava_dashboards/__init__.py&quot;, line 17, in &lt;module&gt;
    from fava.core.conversion import simple_units
ImportError: cannot import name &#x27;simple_units&#x27; from &#x27;fava.core.conversion&#x27; (/nix/store/zs4930kr9jg0hxcw2bspnx1dbn418m2a-python3.13-fava-1.30.9/lib/python3.13/site-packages/fava/core/conversion.py)</pre>

python314Packages.fava-dashboards
<pre>Check whether the following modules can be imported: fava_dashboards
Traceback (most recent call last):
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
  File &quot;/nix/store/nhwmwz6603n7my6xp3x7zhssxdhp70qk-python3.14-fava-dashboards-1.2.0/lib/python3.14/site-packages/fava_dashboards/__init__.py&quot;, line 17, in &lt;module&gt;
    from fava.core.conversion import simple_units
ImportError: cannot import name &#x27;simple_units&#x27; from &#x27;fava.core.conversion&#x27; (/nix/store/mdxp1nfjkxspb0k23nla1c7qm8py19nk-python3.14-fava-1.30.9/lib/python3.14/site-packages/fava/core/conversion.py)</pre>
