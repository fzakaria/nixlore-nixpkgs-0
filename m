From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {gsoap,voms}: enable on darwin
Date: Wed, 17 Dec 2025 21:45:07 +0000
Message-ID: <471093.c3667330549@nixpkgs.nixlore.dev>
In-Reply-To: <471093@nixpkgs.nixlore.dev>
References: <471093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471093#issuecomment-3667330549
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 471093`
Commit: `f3a668ee61a803323d40c6b64a5d16eae1189152`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python312Packages.root
- python313Packages.root

  :white_check_mark: 46 packages built:

- apfelgrid
- applgrid
- davix
- davix-copy
- gfal2
- gfal2-util (python313Packages.gfal2-util)
- gfal2-util.dist (python313Packages.gfal2-util.dist)
- gsoap
- hepmc3
- python312Packages.fsspec-xrootd
- python312Packages.fsspec-xrootd.dist
- python312Packages.gfal2-python
- python312Packages.gfal2-python.dist
- python312Packages.gfal2-util
- python312Packages.gfal2-util.dist
- python312Packages.hepmc3
- python312Packages.rivet
- rucio (python312Packages.rucio)
- rucio.dist (python312Packages.rucio.dist)
- python312Packages.snakemake-storage-plugin-xrootd
- python312Packages.snakemake-storage-plugin-xrootd.dist
- python312Packages.xrootd
- python312Packages.xrootd.dist
- python313Packages.fsspec-xrootd
- python313Packages.fsspec-xrootd.dist
- python313Packages.gfal2-python
- python313Packages.gfal2-python.dist
- python313Packages.hepmc3
- rivet (python313Packages.rivet)
- python313Packages.snakemake-storage-plugin-xrootd
- python313Packages.snakemake-storage-plugin-xrootd.dist
- python313Packages.xrootd
- python313Packages.xrootd.dist
- root
- voms
- voms.bin
- voms.dev
- voms.etc
- voms.man
- xfitter
- xrootd
- xrootd.bin
- xrootd.dev
- xrootd.etc
- xrootd.man
- yoda-with-root

---

Error logs: `aarch64-darwin`

python312Packages.root
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
  File &quot;/nix/store/nrk1773m026hlgkk7vlpvc2s6zlwf1rh-python3-3.12.12/lib/python3.12/importlib/__init__.py&quot;, line 90, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 999, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/d9zdsj3ij1r17ca63yp3qc7nhlq37gww-python3.12-root-6.38.00/lib/python3.12/site-packages/ROOT/__init__.py&quot;, line 20, in &lt;module&gt;
    import cppyy
  File &quot;/nix/store/d9zdsj3ij1r17ca63yp3qc7nhlq37gww-python3.12-root-6.38.00/lib/python3.12/site-packages/cppyy/__init__.py&quot;, line 74, in &lt;module&gt;
    from ._cpython_cppyy import *
  File &quot;/nix/store/d9zdsj3ij1r17ca63yp3qc7nhlq37gww-python3.12-root-6.38.00/lib/python3.12/site-packages/cppyy/_cpython_cppyy.py&quot;, line 35, in &lt;module&gt;
    import cppyy.libcppyy as _backend
ImportError: dlopen(/nix/store/d9zdsj3ij1r17ca63yp3qc7nhlq37gww-python3.12-root-6.38.00/lib/python3.12/site-packages/cppyy/libcppyy.so, 0x0002): Library not loaded: @rpath/libCPyCppyy.so
  Referenced from: &lt;F8D8064C-39FA-3F1A-96BF-5AEFDA3735F8&gt; /nix/store/1lv8s6sby843lpja7gl74acpqh3p00ci-root-6.38.00/lib/cppyy/libcppyy.so
  Reason: tried: &#x27;/nix/var/nix/builds/nix-50980-73226333/root-6.38.00/build/lib/libCPyCppyy.so&#x27; (no such file), &#x27;/nix/var/nix/builds/nix-50980-73226333/root-6.38.00/build/lib/libCPyCppyy.so&#x27; (no such file)</pre>

python313Packages.root
<pre>    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/xcjk9ill54kjk8mzgq6yydnx9015lidg-python3-3.13.9/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1027, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/y47bjjvsnra3xqr6lq13nb3ls2sfxl9g-python3.13-root-6.38.00/lib/python3.13/site-packages/ROOT/__init__.py&quot;, line 20, in &lt;module&gt;
    import cppyy
  File &quot;/nix/store/y47bjjvsnra3xqr6lq13nb3ls2sfxl9g-python3.13-root-6.38.00/lib/python3.13/site-packages/cppyy/__init__.py&quot;, line 74, in &lt;module&gt;
    from ._cpython_cppyy import *
  File &quot;/nix/store/y47bjjvsnra3xqr6lq13nb3ls2sfxl9g-python3.13-root-6.38.00/lib/python3.13/site-packages/cppyy/_cpython_cppyy.py&quot;, line 35, in &lt;module&gt;
    import cppyy.libcppyy as _backend
ImportError: dlopen(/nix/store/y47bjjvsnra3xqr6lq13nb3ls2sfxl9g-python3.13-root-6.38.00/lib/python3.13/site-packages/cppyy/libcppyy.so, 0x0002): Library not loaded: @rpath/libCPyCppyy.so
  Referenced from: &lt;9F00001A-9F82-3BA9-9682-79757EB1DC57&gt; /nix/store/p2sljapypfpvp061fal1jcj50yz5iidp-root-6.38.00/lib/cppyy/libcppyy.so
  Reason: tried: &#x27;/nix/var/nix/builds/nix-50980-73226338/root-6.38.00/build/lib/libCPyCppyy.so&#x27; (no such file), &#x27;/nix/var/nix/builds/nix-50980-73226338/root-6.38.00/build/lib/libCPyCppyy.so&#x27; (no such file)</pre>
