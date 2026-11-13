From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.scikit-rf: 1.9.0 -> 2.2.0
Date: Fri, 13 Nov 2026 20:37:24 +0000
Message-ID: <587817.c6864295723@nixpkgs.nixlore.dev>
In-Reply-To: <587817@nixpkgs.nixlore.dev>
References: <587817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587817#issuecomment-6864295723
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 587817 --checkout commit`
Commit: `fb3c035d306aff31c421799bd877903d15a277b5`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- python314Packages.dmt-core

  ✅ 3 packages built:

- python314Packages.scikit-rf
- python313Packages.scikit-rf
- python313Packages.dmt-core

---

python314Packages.dmt-core
<pre>    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/3j0hvszcqcb2vwm5dz0xxfb06cx49k86-python3-3.14.10/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 763, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/xfbwlw20pgghkdqjy52g0k493sz0kni6-python3.14-dmt-core-2.1.0/lib/python3.14/site-packages/DMT/core/__init__.py&quot;, line 50, in &lt;module&gt;
    from DMT.config import DATA_CONFIG
  File &quot;/nix/store/xfbwlw20pgghkdqjy52g0k493sz0kni6-python3.14-dmt-core-2.1.0/lib/python3.14/site-packages/DMT/config/__init__.py&quot;, line 132, in &lt;module&gt;
    package = pkgutil.get_loader(&quot;DMT.extraction&quot;)
              ^^^^^^^^^^^^^^^^^^
AttributeError: module &#x27;pkgutil&#x27; has no attribute &#x27;get_loader&#x27;</pre>
