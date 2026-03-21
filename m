From: "azban" <azban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stratisd: fix build with rust 1.92+
Date: Sat, 21 Mar 2026 02:10:56 +0000
Message-ID: <501814.c4101839436@nixpkgs.nixlore.dev>
In-Reply-To: <501814@nixpkgs.nixlore.dev>
References: <501814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501814#issuecomment-4101839436
X-GitHub-Login: azban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 501814`
Commit: `519358cad91f83b95af74636432081af98b2f84e`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- blivet-gui
- blivet-gui.dist
- python313Packages.blivet
- python313Packages.blivet.dist
- python314Packages.blivet
- python314Packages.blivet.dist

  :white_check_mark: 2 packages built:

- stratisd
- stratisd.initrd

---

Error logs: `x86_64-linux`

python313Packages.blivet
<pre>                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/5ff30jfx6h73w5gsmnd47k2dc16dhnrj-python3.13-blivet-3.13.1/lib/python3.13/site-packages/blivet/__init__.py&quot;, line 30, in &lt;module&gt;
    from . import arch
  File &quot;/nix/store/5ff30jfx6h73w5gsmnd47k2dc16dhnrj-python3.13-blivet-3.13.1/lib/python3.13/site-packages/blivet/arch.py&quot;, line 37, in &lt;module&gt;
    from .util import read_file
  File &quot;/nix/store/5ff30jfx6h73w5gsmnd47k2dc16dhnrj-python3.13-blivet-3.13.1/lib/python3.13/site-packages/blivet/util.py&quot;, line 43, in &lt;module&gt;
    from dasbus.connection import SystemMessageBus
ModuleNotFoundError: No module named &#x27;dasbus&#x27;</pre>

python314Packages.blivet
<pre>                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1398, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/4j3b5ad2pgz3n954z3dk2z6mpbcxr149-python3.14-blivet-3.13.1/lib/python3.14/site-packages/blivet/__init__.py&quot;, line 30, in &lt;module&gt;
    from . import arch
  File &quot;/nix/store/4j3b5ad2pgz3n954z3dk2z6mpbcxr149-python3.14-blivet-3.13.1/lib/python3.14/site-packages/blivet/arch.py&quot;, line 37, in &lt;module&gt;
    from .util import read_file
  File &quot;/nix/store/4j3b5ad2pgz3n954z3dk2z6mpbcxr149-python3.14-blivet-3.13.1/lib/python3.14/site-packages/blivet/util.py&quot;, line 43, in &lt;module&gt;
    from dasbus.connection import SystemMessageBus
ModuleNotFoundError: No module named &#x27;dasbus&#x27;</pre>
