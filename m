From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyvips: 3.0.0 -> 3.1.1
Date: Sat, 03 Jan 2026 22:28:32 +0000
Message-ID: <474875.c3707412487@nixpkgs.nixlore.dev>
In-Reply-To: <474875@nixpkgs.nixlore.dev>
References: <474875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474875#issuecomment-3707412487
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 474875`
Commit: `82c359e4900c7719241545c9bcce0b091b4befe8`

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- python314Packages.fast-simplification
- python314Packages.fast-simplification.dist
- python314Packages.gstools
- python314Packages.gstools.dist
- python314Packages.pykrige
- python314Packages.pykrige.dist
- python314Packages.pyvista
- python314Packages.pyvista.dist

  :white_check_mark: 20 packages built:

- copyparty-full-buggy
- copyparty-full-buggy.dist
- copyparty-most
- copyparty-most.dist
- python313Packages.fast-simplification
- python313Packages.fast-simplification.dist
- python313Packages.gstools
- python313Packages.gstools.dist
- python313Packages.pykrige
- python313Packages.pykrige.dist
- python313Packages.pyvips
- python313Packages.pyvips.dist
- python313Packages.pyvista
- python313Packages.pyvista.dist
- python313Packages.scooby
- python313Packages.scooby.dist
- python314Packages.pyvips
- python314Packages.pyvips.dist
- python314Packages.scooby
- python314Packages.scooby.dist

---

Error logs: `aarch64-darwin`

python314Packages.pyvista
<pre>                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1398, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/8lmvhi64ixjnmnd8wv52z47xn7997rp6-python3.14-pyvista-0.46.4/lib/python3.14/site-packages/pyvista/__init__.py&quot;, line 14, in &lt;module&gt;
    from pyvista.core import *
  File &quot;/nix/store/8lmvhi64ixjnmnd8wv52z47xn7997rp6-python3.14-pyvista-0.46.4/lib/python3.14/site-packages/pyvista/core/__init__.py&quot;, line 6, in &lt;module&gt;
    from ._typing_core import *
  File &quot;/nix/store/8lmvhi64ixjnmnd8wv52z47xn7997rp6-python3.14-pyvista-0.46.4/lib/python3.14/site-packages/pyvista/core/_typing_core/__init__.py&quot;, line 5, in &lt;module&gt;
    from ._aliases import ArrayLike as ArrayLike
  File &quot;/nix/store/8lmvhi64ixjnmnd8wv52z47xn7997rp6-python3.14-pyvista-0.46.4/lib/python3.14/site-packages/pyvista/core/_typing_core/_aliases.py&quot;, line 40, in &lt;module&gt;
    VectorLike.__doc__ = &quot;&quot;&quot;One-dimensional array-like object with numerical values.
    ^^^^^^^^^^^^^^^^^^
AttributeError: &#x27;typing.Union&#x27; object attribute &#x27;__doc__&#x27; is read-only</pre>
