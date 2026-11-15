From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.levenshtein: 0.27.4 -> 0.27.5
Date: Sun, 15 Nov 2026 00:38:46 +0000
Message-ID: <577601.c6886730439@nixpkgs.nixlore.dev>
In-Reply-To: <577601@nixpkgs.nixlore.dev>
References: <577601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577601#issuecomment-6886730439
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 577601`
Commit: `ebaa18e04722d7afbb942e627af5cc1df7866ff8`

---
### `x86_64-linux`

  ⏩ 2 packages marked as broken and skipped:

- babeldoc
- python313Packages.paddleocr

  ❌ 11 packages failed to build:

- python313Packages.epitran
- python313Packages.panphon
- python313Packages.unsloth-zoo
- python313Packages.executorch
- python313Packages.unsloth
- python314Packages.unsloth-zoo
- python314Packages.panphon
- python314Packages.epitran
- python314Packages.executorch
- python314Packages.unsloth
- tandoor-recipes

  ✅ 64 packages built:

- gnome-pass-search-provider
- osc-cli
- creds
- minimax-mcp
- atomic-operator
- inventree-part-import
- python313Packages.autofaiss
- puddletag
- carburetor
- python313Packages.fire
- python313Packages.fuzzywuzzy
- python313Packages.levenshtein
- knowsmore
- python313Packages.nkdfu
- changedetection-io
- ibus-engines.uniemoji
- python313Packages.llama-stack-client
- python313Packages.pydeprecate
- python313Packages.ssg
- python313Packages.pdf2docx
- python313Packages.manga-ocr
- python313Packages.torchao
- python313Packages.attacut
- python313Packages.pynitrokey
- python313Packages.thefuzz
- pynitrokey
- python313Packages.supervision
- python313Packages.trackers
- python313Packages.trytond
- python314Packages.autofaiss
- python313Packages.videocr
- python314Packages.fire
- python314Packages.fuzzywuzzy
- python314Packages.levenshtein
- python313Packages.wiktextract
- python314Packages.manga-ocr
- python314Packages.llama-stack-client
- python314Packages.nkdfu
- mokuro
- python314Packages.pynitrokey
- python314Packages.pydeprecate
- python314Packages.thefuzz
- python314Packages.supervision
- python313Packages.deepface
- owocr
- python314Packages.torchao
- python314Packages.trytond
- python314Packages.wiktextract
- tractor
- python314Packages.videocr
- trytond
- python314Packages.pdf2docx
- python314Packages.trackers
- xsstrike
- python314Packages.ssg
- mov-cli
- typ2docx
- whichllm
- ulauncher
- python314Packages.attacut
- eyewitness
- angr-management
- streamcontroller
- apostrophe

---

Error logs: `x86_64-linux`

python313Packages.panphon
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/rm0rvb03awsc448vj2sifkynqjpz158x-python3-3.13.18/lib/python3.13/test/test_support.py&quot;, line 874, in test_subprocess_traceback_is_cause
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

======================================================================
FAIL: test_subtests_reported_individually (test.test_support.TestIsolated.test_subtests_reported_individually)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/rm0rvb03awsc448vj2sifkynqjpz158x-python3-3.13.18/lib/python3.13/test/test_support.py&quot;, line 862, in test_subtests_reported_individually
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

----------------------------------------------------------------------
Ran 70 tests in 1.816s

FAILED (failures=14, errors=4, skipped=2)</pre>

python313Packages.unsloth-zoo
<pre>                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/rm0rvb03awsc448vj2sifkynqjpz158x-python3-3.13.18/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1404, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1369, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1340, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 935, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1027, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/store/k6kc1q9zz9j5hfn9qxprkd6b1q30pxi1-python3.13-unsloth-zoo-2026.11.2/lib/python3.13/site-packages/unsloth_zoo/__init__.py&quot;, line 402, in &lt;module&gt;
    from .device_type import (
    ...&lt;6 lines&gt;...
    )
  File &quot;/nix/store/k6kc1q9zz9j5hfn9qxprkd6b1q30pxi1-python3.13-unsloth-zoo-2026.11.2/lib/python3.13/site-packages/unsloth_zoo/device_type.py&quot;, line 595, in &lt;module&gt;
    DEVICE_TYPE : str = get_device_type()
                        ~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/k6kc1q9zz9j5hfn9qxprkd6b1q30pxi1-python3.13-unsloth-zoo-2026.11.2/lib/python3.13/site-packages/unsloth_zoo/device_type.py&quot;, line 572, in get_device_type
    raise NotImplementedError(&quot;Unsloth cannot find any torch accelerator? You need a GPU.&quot;)
NotImplementedError: Unsloth cannot find any torch accelerator? You need a GPU.</pre>

python313Packages.executorch
<pre>[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/xx-transposev/xx-transposev-1x1-scalar-memcpy.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2-k-over-64.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2-k-over-2048.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-4.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-8.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-16.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-32.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-64.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-2048.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/vlog.c.o
[ 98%] Linking C static library libxnnpack-microkernels-prod.a
[ 98%] Built target xnnpack-microkernels-prod
[ 98%] Linking CXX static library liboptimized_portable_kernels.a
[ 98%] Built target optimized_portable_kernels
make[1]: *** [CMakeFiles/Makefile2:2614: CMakeFiles/portable_lib.dir/rule] Error 2
make: *** [Makefile:254: portable_lib] Error 2
error: command &#x27;/nix/store/nhjvbxsnlfm0q3z1ydgbfdfj5y7bgad0-python3.13-cmake-4.4.4/bin/cmake&#x27; failed with exit code 2

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.unsloth-zoo
<pre>                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1406, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 938, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 763, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
  File &quot;/nix/store/1mmhfks3grymvlj72a930ihygrbafmf4-python3.14-unsloth-zoo-2026.11.2/lib/python3.14/site-packages/unsloth_zoo/__init__.py&quot;, line 402, in &lt;module&gt;
    from .device_type import (
    ...&lt;6 lines&gt;...
    )
  File &quot;/nix/store/1mmhfks3grymvlj72a930ihygrbafmf4-python3.14-unsloth-zoo-2026.11.2/lib/python3.14/site-packages/unsloth_zoo/device_type.py&quot;, line 595, in &lt;module&gt;
    DEVICE_TYPE : str = get_device_type()
                        ~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/1mmhfks3grymvlj72a930ihygrbafmf4-python3.14-unsloth-zoo-2026.11.2/lib/python3.14/site-packages/unsloth_zoo/device_type.py&quot;, line 572, in get_device_type
    raise NotImplementedError(&quot;Unsloth cannot find any torch accelerator? You need a GPU.&quot;)
NotImplementedError: Unsloth cannot find any torch accelerator? You need a GPU.</pre>

python314Packages.panphon
<pre>----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/python3.14/test/test_support.py&quot;, line 901, in test_subprocess_traceback_is_cause
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

======================================================================
FAIL: test_subtests_reported_individually (test.test_support.TestIsolated.test_subtests_reported_individually)
----------------------------------------------------------------------
Traceback (most recent call last):
  File &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/python3.14/test/test_support.py&quot;, line 889, in test_subtests_reported_individually
    self.assertEqual(len(result.failures), 1)
    ~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^
AssertionError: 0 != 1

----------------------------------------------------------------------
Ran 72 tests in 2.369s

FAILED (failures=14, errors=4, skipped=2)</pre>

python314Packages.executorch
<pre>[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/xx-transposev/xx-transposev-1x1-scalar-memcpy.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2-k-over-64.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2-k-over-2048.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-8.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-4.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-16.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-32.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-64.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/exp2minus-k-over-2048.c.o
[ 98%] Building C object backends/xnnpack/third-party/XNNPACK/CMakeFiles/xnnpack-microkernels-prod.dir/src/tables/vlog.c.o
[ 98%] Linking C static library libxnnpack-microkernels-prod.a
[ 98%] Built target xnnpack-microkernels-prod
[ 98%] Linking CXX static library liboptimized_portable_kernels.a
[ 98%] Built target optimized_portable_kernels
make[1]: *** [CMakeFiles/Makefile2:2614: CMakeFiles/portable_lib.dir/rule] Error 2
make: *** [Makefile:254: portable_lib] Error 2
error: command &#x27;/nix/store/7lw53vjfg1film4cpnik5ajmmabbdx0r-python3.14-cmake-4.4.4/bin/cmake&#x27; failed with exit code 2

TIP pass --env-dir and --sdist-extract-dir to keep the build environment and sources, then see https://build.pypa.io/en/stable/how-to/troubleshooting.html#debug-a-failed-build for help debugging a failed build
ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

tandoor-recipes
<pre>cookbook/tests/other/test_recipe_search_filters.py::TestFoodFilters::test_food_and_both
cookbook/tests/other/test_recipe_search_filters.py::TestFoodFilters::test_food_and_both
cookbook/tests/other/test_recipe_search_filters.py::TestFoodFilters::test_food_and_not
cookbook/tests/other/test_recipe_search_filters.py::TestFoodFilters::test_food_and_not
  /build/source/cookbook/managers.py:239: RemovedInTreebeard8Warning: Using Food.get_tree() is deprecated. Use Food.objects.get_tree() instead.
    return Q(steps__ingredients__food__in=food.get_descendants_and_self()) if include_children else Q(steps__ingredients__food=food)

cookbook/tests/other/test_open_data_importer.py::TestIssue3030_UniqueConstraintOnExistingSpace::test_import_fails_when_translated_name_collides_with_existing_food
  /build/source/cookbook/models.py:827: RemovedInTreebeard8Warning: Using Food.get_tree() is deprecated. Use Food.objects.get_tree() instead.
    if target in self.get_descendants_and_self():

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
------- generated xml file: /build/source/docs/reports/tests/pytest.xml --------
-- Generated html report: file:///build/source/docs/reports/tests/tests.html ---
=========================== short test summary info ============================
FAILED cookbook/tests/api/test_api_meal_plan.py::test_ical[arg1] - AssertionError: assert 2 == 1
FAILED cookbook/tests/api/test_api_meal_plan.py::test_ical[arg2] - assert 0 == 1
FAILED cookbook/tests/api/test_api_meal_plan.py::test_ical[arg3] - AssertionError: assert 1 == 0
==== 3 failed, 1161 passed, 18 skipped, 14412 warnings in 389.47s (0:06:29) ====
Running django-vite in production mode (no HMR)</pre>
