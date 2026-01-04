From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python314Packages.fava: 1.30.7 -> 1.30.9
Date: Sun, 04 Jan 2026 15:10:14 +0000
Message-ID: <476644.c3708167528@nixpkgs.nixlore.dev>
In-Reply-To: <476644@nixpkgs.nixlore.dev>
References: <476644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476644#issuecomment-3708167528
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476644`
Commit: [`f0d70d894708bc81247d6fe6e216f354e37eb211`](https://github.com/NixOS/nixpkgs/commit/f0d70d894708bc81247d6fe6e216f354e37eb211) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/f0d70d894708bc81247d6fe6e216f354e37eb211..pull/476644/head))
Merge: [`39c575cf9ded9a6c7933741f615555570ce12279`](https://github.com/NixOS/nixpkgs/commit/39c575cf9ded9a6c7933741f615555570ce12279)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/20694684298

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
  File &quot;/nix/store/2iq2d1mb3gcbvb7raga4m17f4fkbc5xx-python3.13-fava-dashboards-1.2.0/lib/python3.13/site-packages/fava_dashboards/__init__.py&quot;, line 17, in &lt;module&gt;
    from fava.core.conversion import simple_units
ImportError: cannot import name &#x27;simple_units&#x27; from &#x27;fava.core.conversion&#x27; (/nix/store/g5kf5s04abprj5sb2h1bb5qsffxbjji7-python3.13-fava-1.30.9/lib/python3.13/site-packages/fava/core/conversion.py)</pre>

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
  File &quot;/nix/store/wcnqh32qask2lpddjj7mh46zfgq60807-python3.14-fava-dashboards-1.2.0/lib/python3.14/site-packages/fava_dashboards/__init__.py&quot;, line 17, in &lt;module&gt;
    from fava.core.conversion import simple_units
ImportError: cannot import name &#x27;simple_units&#x27; from &#x27;fava.core.conversion&#x27; (/nix/store/17vbrgp8ynahn3rwjf91fhfrmh00iq0x-python3.14-fava-1.30.9/lib/python3.14/site-packages/fava/core/conversion.py)</pre>

---
### `aarch64-linux`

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

Error logs: `aarch64-linux`

python313Packages.fava-dashboards
<pre>Check whether the following modules can be imported: fava_dashboards
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/y88crn50yx35fiiwcjx6xqwi6ahk7mlq-python3-3.13.11/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/pnwajwps5yvk70dw1kljv0vv012kmwk6-python3.13-fava-dashboards-1.2.0/lib/python3.13/site-packages/fava_dashboards/__init__.py&quot;, line 17, in &lt;module&gt;
    from fava.core.conversion import simple_units
ImportError: cannot import name &#x27;simple_units&#x27; from &#x27;fava.core.conversion&#x27; (/nix/store/hfsxbyz3i067fgr568h3a6r800mc9i5y-python3.13-fava-1.30.9/lib/python3.13/site-packages/fava/core/conversion.py)</pre>

python314Packages.fava-dashboards
<pre>Check whether the following modules can be imported: fava_dashboards
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/0ngn8d6wz6nsy68ck3vvv17v14nbnpmr-python3-3.14.2/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1398, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/brngnv38az25sflhfzbzglrzza7mlq42-python3.14-fava-dashboards-1.2.0/lib/python3.14/site-packages/fava_dashboards/__init__.py&quot;, line 17, in &lt;module&gt;
    from fava.core.conversion import simple_units
ImportError: cannot import name &#x27;simple_units&#x27; from &#x27;fava.core.conversion&#x27; (/nix/store/cdyprsmg6jpnvzjdyyyqxhw5r5xw7605-python3.14-fava-1.30.9/lib/python3.14/site-packages/fava/core/conversion.py)</pre>

---
### `x86_64-darwin` (sandbox = true)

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

Error logs: `x86_64-darwin`

python313Packages.fava-dashboards
<pre>Check whether the following modules can be imported: fava_dashboards
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/s0z3ix6qf9gz6b8wz909lwnlnykr1nlj-python3-3.13.11/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/lps6445av8jilpy3knm3cb0xw8rf5pb0-python3.13-fava-dashboards-1.2.0/lib/python3.13/site-packages/fava_dashboards/__init__.py&quot;, line 17, in &lt;module&gt;
    from fava.core.conversion import simple_units
ImportError: cannot import name &#x27;simple_units&#x27; from &#x27;fava.core.conversion&#x27; (/nix/store/knhldsp28xggipfs5mn383a0pw7rmq5z-python3.13-fava-1.30.9/lib/python3.13/site-packages/fava/core/conversion.py)</pre>

python314Packages.fava-dashboards
<pre>Check whether the following modules can be imported: fava_dashboards
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/370kbw2s80x3i45jnmvxqc262ba9svib-python3-3.14.2/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1398, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/9wzr4saaznpw565dslahybdza433vw38-python3.14-fava-dashboards-1.2.0/lib/python3.14/site-packages/fava_dashboards/__init__.py&quot;, line 17, in &lt;module&gt;
    from fava.core.conversion import simple_units
ImportError: cannot import name &#x27;simple_units&#x27; from &#x27;fava.core.conversion&#x27; (/nix/store/a3ijydmzbg4z610n5vjqwqy0adcrfkfy-python3.14-fava-1.30.9/lib/python3.14/site-packages/fava/core/conversion.py)</pre>

---
### `aarch64-darwin` (sandbox = true)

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

Error logs: `aarch64-darwin`

python313Packages.fava-dashboards
<pre>Check whether the following modules can be imported: fava_dashboards
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/48ak878425b9wyrkwd826d2043m3ii36-python3-3.13.11/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/gcrgz3bj0kg8xxfmfppynqhw1layv2wb-python3.13-fava-dashboards-1.2.0/lib/python3.13/site-packages/fava_dashboards/__init__.py&quot;, line 17, in &lt;module&gt;
    from fava.core.conversion import simple_units
ImportError: cannot import name &#x27;simple_units&#x27; from &#x27;fava.core.conversion&#x27; (/nix/store/4c7i5gm4mcx96zngajxxzas5afmw4n00-python3.13-fava-1.30.9/lib/python3.13/site-packages/fava/core/conversion.py)</pre>

python314Packages.fava-dashboards
<pre>Check whether the following modules can be imported: fava_dashboards
Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/0iw3akzx6ygiqzpxi9s422sc2fl6190g-python3-3.14.2/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1398, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 759, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/rkh57bd75rj17s5a3057k3wjqjpgglm8-python3.14-fava-dashboards-1.2.0/lib/python3.14/site-packages/fava_dashboards/__init__.py&quot;, line 17, in &lt;module&gt;
    from fava.core.conversion import simple_units
ImportError: cannot import name &#x27;simple_units&#x27; from &#x27;fava.core.conversion&#x27; (/nix/store/axabygmpv1hnd8y21jkffqr8vj6cgr0a-python3.14-fava-1.30.9/lib/python3.14/site-packages/fava/core/conversion.py)</pre>
