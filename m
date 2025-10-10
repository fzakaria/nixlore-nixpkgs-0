From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] geoarrow-c: 0.1.3 -> 0.3.1
Date: Fri, 10 Oct 2025 09:24:22 +0000
Message-ID: <447186.c3389047651@nixpkgs.nixlore.dev>
In-Reply-To: <447186@nixpkgs.nixlore.dev>
References: <447186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447186#issuecomment-3389047651
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 447186`
Commit: `f36b9c2f465a5e92b0563c4cf94bffc2fe13ac8d`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.geoarrow-pandas
- python312Packages.geoarrow-pandas.dist
- python313Packages.geoarrow-pandas
- python313Packages.geoarrow-pandas.dist

  :white_check_mark: 12 packages built:

- python312Packages.geoarrow-c
- python312Packages.geoarrow-c.dist
- python312Packages.geoarrow-pyarrow
- python312Packages.geoarrow-pyarrow.dist
- python312Packages.geoarrow-types
- python312Packages.geoarrow-types.dist
- python313Packages.geoarrow-c
- python313Packages.geoarrow-c.dist
- python313Packages.geoarrow-pyarrow
- python313Packages.geoarrow-pyarrow.dist
- python313Packages.geoarrow-types
- python313Packages.geoarrow-types.dist

---

Error logs: `x86_64-linux`

python312Packages.geoarrow-pandas
<pre>Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
  File &quot;/nix/store/27fr7ynpilzb7rzmay73g905jbl8br4a-python3-3.12.11/lib/python3.12/importlib/__init__.py&quot;, line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 999, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/wirgkvik0q5r8rh2b5gsxv5qach9204s-python3.12-geoarrow-pandas-0.1.2/lib/python3.12/site-packages/geoarrow/pandas/__init__.py&quot;, line 12, in &lt;module&gt;
    from .lib import (
  File &quot;/nix/store/wirgkvik0q5r8rh2b5gsxv5qach9204s-python3.12-geoarrow-pandas-0.1.2/lib/python3.12/site-packages/geoarrow/pandas/lib.py&quot;, line 7, in &lt;module&gt;
    import geoarrow.pyarrow as _ga
  File &quot;/nix/store/ja7n5dnd2izd46kpz5a45khvwfmsrdga-python3.12-geoarrow-pyarrow-0.2.0/lib/python3.12/site-packages/geoarrow/pyarrow/__init__.py&quot;, line 10, in &lt;module&gt;
    from geoarrow.types._version import __version__, __version_tuple__  # NOQA: F401
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named &#x27;geoarrow.types&#x27;</pre>

python313Packages.geoarrow-pandas
<pre>                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/62fdlzq1x1ak2lsxp4ij7ip5k9nia3hc-python3-3.13.7/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1026, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/h2j3rqc9r7ym63qprhl1bn5jlxglvr4m-python3.13-geoarrow-pandas-0.1.2/lib/python3.13/site-packages/geoarrow/pandas/__init__.py&quot;, line 12, in &lt;module&gt;
    from .lib import (
    ...&lt;4 lines&gt;...
    )
  File &quot;/nix/store/h2j3rqc9r7ym63qprhl1bn5jlxglvr4m-python3.13-geoarrow-pandas-0.1.2/lib/python3.13/site-packages/geoarrow/pandas/lib.py&quot;, line 7, in &lt;module&gt;
    import geoarrow.pyarrow as _ga
  File &quot;/nix/store/lws5zhprqjn0jydxigygvd2qh84hyr13-python3.13-geoarrow-pyarrow-0.2.0/lib/python3.13/site-packages/geoarrow/pyarrow/__init__.py&quot;, line 10, in &lt;module&gt;
    from geoarrow.types._version import __version__, __version_tuple__  # NOQA: F401
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named &#x27;geoarrow.types&#x27;</pre>
