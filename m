From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python313Packages.fastcore: 1.11.0 -> 1.12.2
Date: Tue, 20 Jan 2026 16:56:49 +0000
Message-ID: <481922.c3773948114@nixpkgs.nixlore.dev>
In-Reply-To: <481922@nixpkgs.nixlore.dev>
References: <481922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481922#issuecomment-3773948114
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481922`
Commit: `d458f3abc1a9b08dbe7e29f7f6404727aa7b25c9`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.nbdev
- python313Packages.nbdev.dist
- python314Packages.nbdev
- python314Packages.nbdev.dist

  :white_check_mark: 20 packages built:

- ghdorker
- ghdorker.dist
- python313Packages.execnb
- python313Packages.execnb.dist
- python313Packages.fastai
- python313Packages.fastai.dist
- python313Packages.fastcore
- python313Packages.fastcore.dist
- python313Packages.fastdownload
- python313Packages.fastdownload.dist
- python313Packages.ghapi
- python313Packages.ghapi.dist
- python314Packages.execnb
- python314Packages.execnb.dist
- python314Packages.fastcore
- python314Packages.fastcore.dist
- python314Packages.fastdownload
- python314Packages.fastdownload.dist
- python314Packages.ghapi
- python314Packages.ghapi.dist

---

Error logs: `x86_64-linux`

python313Packages.nbdev
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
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
  File &quot;/nix/store/c9qvl0dhaswdix1fyzy2ic669sv9593p-python3.13-nbdev-2.4.7/lib/python3.13/site-packages/nbdev/__init__.py&quot;, line 4, in &lt;module&gt;
    from .showdoc import show_doc
  File &quot;/nix/store/c9qvl0dhaswdix1fyzy2ic669sv9593p-python3.13-nbdev-2.4.7/lib/python3.13/site-packages/nbdev/showdoc.py&quot;, line 71, in &lt;module&gt;
    from fastcore.docments import _fmt_sig
ImportError: cannot import name &#x27;_fmt_sig&#x27; from &#x27;fastcore.docments&#x27; (/nix/store/zxzqxpiwgv7dg156sn2vi8r83xvmnm64-python3.13-fastcore-1.12.2/lib/python3.13/site-packages/fastcore/docments.py)</pre>

python314Packages.nbdev
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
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
  File &quot;/nix/store/xirrma8sn500wqvgwmlkzkly1jj3s94r-python3.14-nbdev-2.4.7/lib/python3.14/site-packages/nbdev/__init__.py&quot;, line 4, in &lt;module&gt;
    from .showdoc import show_doc
  File &quot;/nix/store/xirrma8sn500wqvgwmlkzkly1jj3s94r-python3.14-nbdev-2.4.7/lib/python3.14/site-packages/nbdev/showdoc.py&quot;, line 71, in &lt;module&gt;
    from fastcore.docments import _fmt_sig
ImportError: cannot import name &#x27;_fmt_sig&#x27; from &#x27;fastcore.docments&#x27; (/nix/store/18rpqfra6k0gqs6aj58rlhgg0ci93qpc-python3.14-fastcore-1.12.2/lib/python3.14/site-packages/fastcore/docments.py)</pre>
