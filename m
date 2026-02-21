From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] python3Packages.flask-limiter: fix build
Date: Sat, 21 Feb 2026 19:36:41 +0000
Message-ID: <492828.c3939303101@nixpkgs.nixlore.dev>
In-Reply-To: <492828@nixpkgs.nixlore.dev>
References: <492828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492828#issuecomment-3939303101
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 492828`
Commit: `93ecb454fb4588dd4fecf569600654c0c433e49c`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- calibre-web
- calibre-web.dist
- fittrackee
- fittrackee.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)

  :white_check_mark: 6 packages built:

- octoprint
- octoprint.dist
- python313Packages.flask-limiter
- python313Packages.flask-limiter.dist
- python314Packages.flask-limiter
- python314Packages.flask-limiter.dist

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- calibre-web
- calibre-web.dist
- fittrackee
- fittrackee.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)

  :white_check_mark: 6 packages built:

- octoprint
- octoprint.dist
- python313Packages.flask-limiter
- python313Packages.flask-limiter.dist
- python314Packages.flask-limiter
- python314Packages.flask-limiter.dist

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- calibre-web
- calibre-web.dist
- libretranslate (python313Packages.libretranslate)
- libretranslate.dist (python313Packages.libretranslate.dist)
- octoprint
- octoprint.dist

  :white_check_mark: 4 packages built:

- python313Packages.flask-limiter
- python313Packages.flask-limiter.dist
- python314Packages.flask-limiter
- python314Packages.flask-limiter.dist

---

Error logs: `x86_64-linux`

calibre-web
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/syaj0di3n6m8wkzbw52rk9i5gh5a3s3j-calibre-web-0.6.25/lib/python3.13/site-packages/calibreweb/__init__.py&quot;, line 28, in &lt;module&gt;
    from cps.main import main
  File &quot;/nix/store/syaj0di3n6m8wkzbw52rk9i5gh5a3s3j-calibre-web-0.6.25/lib/python3.13/site-packages/calibreweb/cps/__init__.py&quot;, line 113, in &lt;module&gt;
    limiter = Limiter(key_func=True, headers_enabled=True, auto_check=False, swallow_errors=False)
TypeError: Limiter.__init__() got an unexpected keyword argument &#x27;auto_check&#x27;</pre>

---

Error logs: `aarch64-linux`

calibre-web
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/jbxc3f1gbnnx5wwhby9z56w95k44n0sw-python3-3.13.12/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/y2lczkhx0f7plgbr4g2yajibs02nhsli-calibre-web-0.6.25/lib/python3.13/site-packages/calibreweb/__init__.py&quot;, line 28, in &lt;module&gt;
    from cps.main import main
  File &quot;/nix/store/y2lczkhx0f7plgbr4g2yajibs02nhsli-calibre-web-0.6.25/lib/python3.13/site-packages/calibreweb/cps/__init__.py&quot;, line 113, in &lt;module&gt;
    limiter = Limiter(key_func=True, headers_enabled=True, auto_check=False, swallow_errors=False)
TypeError: Limiter.__init__() got an unexpected keyword argument &#x27;auto_check&#x27;</pre>

---

Error logs: `aarch64-darwin`

calibre-web
<pre>  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1023, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/wnp4d5w50qgbx2f88fbz1cqf5xqcd7bp-calibre-web-0.6.25/lib/python3.13/site-packages/calibreweb/__init__.py&quot;, line 28, in &lt;module&gt;
    from cps.main import main
  File &quot;/nix/store/wnp4d5w50qgbx2f88fbz1cqf5xqcd7bp-calibre-web-0.6.25/lib/python3.13/site-packages/calibreweb/cps/__init__.py&quot;, line 113, in &lt;module&gt;
    limiter = Limiter(key_func=True, headers_enabled=True, auto_check=False, swallow_errors=False)
TypeError: Limiter.__init__() got an unexpected keyword argument &#x27;auto_check&#x27;</pre>

octoprint
<pre>    with octoprint.util.bom_aware_open(

tests/util/test_file_helpers.py::BomAwareOpenTest::test_bom_aware_open_with_bom
  /nix/var/nix/builds/nix-32586-882534974/source/tests/util/test_file_helpers.py:31: DeprecationWarning: Please use open with &#x27;-sig&#x27; encoding instead
    with octoprint.util.bom_aware_open(

tests/util/test_file_helpers.py::BomAwareOpenTest::test_bom_aware_open_without_bom
  /nix/var/nix/builds/nix-32586-882534974/source/tests/util/test_file_helpers.py:44: DeprecationWarning: Please use open with &#x27;-sig&#x27; encoding instead
    with octoprint.util.bom_aware_open(

tests/util/test_resettable_timer.py::ResettableTimerTest::test_canceled_callback
tests/util/test_resettable_timer.py::ResettableTimerTest::test_function
tests/util/test_resettable_timer.py::ResettableTimerTest::test_reset_callback
  /nix/store/fmjrk0pbwqynxzbg1vgd3xqli634895h-python3.13-OctoPrint-1.11.6/lib/python3.13/site-packages/octoprint/util/__init__.py:1394: DeprecationWarning: isSet() is deprecated, use is_set() instead
    if not self._event.isSet():

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/util/test_repeated_timer.py::RepeatedTimerTest::test_adjusted_interval - AssertionError: 15.989845991134644 not less than 7
===== 1 failed, 1012 passed, 2 deselected, 35 warnings in 62.29s (0:01:02) =====</pre>
