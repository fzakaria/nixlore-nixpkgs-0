From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flint, ntl: Fix pkgsStatic builds, clean-up derivations
Date: Mon, 22 Sep 2025 08:44:29 +0000
Message-ID: <445050.c3317609369@nixpkgs.nixlore.dev>
In-Reply-To: <445050@nixpkgs.nixlore.dev>
References: <445050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445050#issuecomment-3317609369
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 445050`
Commit: [`344b33adfc57fc22714bc05cdff5d21fb87fc07c`](https://github.com/NixOS/nixpkgs/commit/344b33adfc57fc22714bc05cdff5d21fb87fc07c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/344b33adfc57fc22714bc05cdff5d21fb87fc07c..pull/445050/head))
Merge: [`8d579cbd30b2ca85d9b456c19ffac9ac68a12a88`](https://github.com/NixOS/nixpkgs/commit/8d579cbd30b2ca85d9b456c19ffac9ac68a12a88)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/17904109984

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python312Packages.firedrake
- python312Packages.firedrake.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist
- sage
- sageWithDoc

  :white_check_mark: 31 packages built:

- eclib
- flint
- framac
- giac
- giac-with-xcas
- giac.doc
- haskellPackages.symengine-hs
- haskellPackages.symengine-hs.doc
- jasmin-compiler
- jasmin-compiler.bin
- jasmin-compiler.lib
- latte-integrale
- mopsa (mopsa.bin)
- msolve
- normaliz
- normaliz.dev
- normaliz.lib
- ntl
- polymake
- pplite
- python312Packages.firedrake-fiat
- python312Packages.firedrake-fiat.dist
- python312Packages.symengine
- python312Packages.symengine.dist
- python313Packages.firedrake-fiat
- python313Packages.firedrake-fiat.dist
- python313Packages.symengine
- python313Packages.symengine.dist
- s7
- singular
- symengine

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- msolve
- python312Packages.firedrake
- python312Packages.firedrake.dist
- python313Packages.firedrake
- python313Packages.firedrake.dist

  :white_check_mark: 32 packages built:

- eclib
- flint
- framac
- giac
- giac-with-xcas
- giac.doc
- haskellPackages.symengine-hs
- haskellPackages.symengine-hs.doc
- jasmin-compiler
- jasmin-compiler.bin
- jasmin-compiler.lib
- latte-integrale
- mopsa (mopsa.bin)
- normaliz
- normaliz.dev
- normaliz.lib
- ntl
- polymake
- pplite
- python312Packages.firedrake-fiat
- python312Packages.firedrake-fiat.dist
- python312Packages.symengine
- python312Packages.symengine.dist
- python313Packages.firedrake-fiat
- python313Packages.firedrake-fiat.dist
- python313Packages.symengine
- python313Packages.symengine.dist
- s7
- sage
- sageWithDoc
- singular
- symengine

---

Error logs: `aarch64-linux`

msolve
<pre># TOTAL: 56
# PASS:  54
# SKIP:  0
# XFAIL: 0
# FAIL:  2
# XPASS: 0
# ERROR: 0
============================================================================
See ./test-suite.log for debugging.
Some test(s) failed.  Please report this to ederc@rptu.de,mohab.safey@lip6.fr,
together with the test-suite.log file (gzipped) and your system
information.  Thanks.
============================================================================
make[3]: *** [Makefile:1388: test-suite.log] Error 1
make[3]: Leaving directory &#x27;/build/source&#x27;
make[2]: *** [Makefile:1523: check-TESTS] Error 2
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [Makefile:2151: check-am] Error 2
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:1274: check-recursive] Error 1</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- python312Packages.firedrake-fiat
- python312Packages.firedrake-fiat.dist
- python312Packages.symengine
- python312Packages.symengine.dist
- python313Packages.firedrake-fiat
- python313Packages.firedrake-fiat.dist
- python313Packages.symengine
- python313Packages.symengine.dist

  :white_check_mark: 20 packages built:

- eclib
- flint
- framac
- giac
- giac.doc
- haskellPackages.symengine-hs
- haskellPackages.symengine-hs.doc
- jasmin-compiler
- jasmin-compiler.bin
- jasmin-compiler.lib
- latte-integrale
- mopsa (mopsa.bin)
- msolve
- normaliz
- normaliz.dev
- normaliz.lib
- ntl
- pplite
- singular
- symengine

---

Error logs: `x86_64-darwin`

python312Packages.symengine
<pre>E   PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
=============================== warnings summary ===============================
../../../../store/yh2k6aryay5pmacnk98044ikihkbas6m-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/cacheprovider.py:475
  /nix/store/yh2k6aryay5pmacnk98044ikihkbas6m-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/nodeids: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-xxidqmxb&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../store/yh2k6aryay5pmacnk98044ikihkbas6m-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/cacheprovider.py:429
  /nix/store/yh2k6aryay5pmacnk98044ikihkbas6m-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/lastfailed: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-wgyal3cu&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR ../../../.. - PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
========================= 2 warnings, 1 error in 0.28s =========================
ERROR: found no collectors for /nix/store/dyxlvqpllg097yg5h93drid1lcyvqbjq-python3.12-symengine-0.14.1/lib/python3.12/site-packages/symengine

Traceback (most recent call last):
  File &quot;/nix/build/nix-14692-2129841636/source/empty/../bin/test_python.py&quot;, line 6, in &lt;module&gt;
    raise Exception(&#x27;Tests failed&#x27;)
Exception: Tests failed</pre>

python313Packages.symengine
<pre>E   PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
=============================== warnings summary ===============================
../../../../store/blmjz22ir36m4c80nvdcg1k9c4mh11wa-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:475
  /nix/store/blmjz22ir36m4c80nvdcg1k9c4mh11wa-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/nodeids: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-vn1_8gqm&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../store/blmjz22ir36m4c80nvdcg1k9c4mh11wa-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:429
  /nix/store/blmjz22ir36m4c80nvdcg1k9c4mh11wa-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/lastfailed: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-6jg0xek1&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR ../../../.. - PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
========================= 2 warnings, 1 error in 0.53s =========================
ERROR: found no collectors for /nix/store/nw7qrx4amwmljq0b23yi5glhdd91lqy1-python3.13-symengine-0.14.1/lib/python3.13/site-packages/symengine

Traceback (most recent call last):
  File &quot;/nix/build/nix-14692-2129841637/source/empty/../bin/test_python.py&quot;, line 6, in &lt;module&gt;
    raise Exception(&#x27;Tests failed&#x27;)
Exception: Tests failed</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 15 packages failed to build:

- framac
- python312Packages.firedrake
- python312Packages.firedrake-fiat
- python312Packages.firedrake-fiat.dist
- python312Packages.firedrake.dist
- python312Packages.symengine
- python312Packages.symengine.dist
- python313Packages.firedrake
- python313Packages.firedrake-fiat
- python313Packages.firedrake-fiat.dist
- python313Packages.firedrake.dist
- python313Packages.symengine
- python313Packages.symengine.dist
- sageWithDoc
- singular

  :white_check_mark: 19 packages built:

- eclib
- flint
- giac
- giac.doc
- haskellPackages.symengine-hs
- haskellPackages.symengine-hs.doc
- jasmin-compiler
- jasmin-compiler.bin
- jasmin-compiler.lib
- latte-integrale
- mopsa (mopsa.bin)
- msolve
- normaliz
- normaliz.dev
- normaliz.lib
- ntl
- pplite
- sage
- symengine

---

Error logs: `aarch64-darwin`

framac
<pre>Done: 99% (15861/15889, 28 left) (jobs: 3)

Done: 99% (15865/15889, 24 left) (jobs: 3)

Done: 99% (15867/15889, 22 left) (jobs: 3)

Done: 99% (15874/15889, 15 left) (jobs: 3)

Done: 99% (15876/15889, 13 left) (jobs: 3)

Done: 99% (15878/15889, 11 left) (jobs: 2)

Done: 99% (15881/15889, 8 left) (jobs: 1)

Done: 99% (15883/15889, 6 left) (jobs: 1)

Done: 99% (15886/15889, 3 left) (jobs: 1)

Installing Frama-C to /nix/store/dya5jck82zfmhjwg6pbxv8vl9dds1jbz-frama-c-31.0
 Copying and relocating files...make: *** [share/Makefile.installation:82: install] Error 1</pre>

python312Packages.symengine
<pre>E   PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
=============================== warnings summary ===============================
../../../../store/3blbsz1zw5llvsgzk7n9ibjwyd4dqqwq-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/cacheprovider.py:475
  /nix/store/3blbsz1zw5llvsgzk7n9ibjwyd4dqqwq-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/nodeids: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-xhmp0l4q&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../store/3blbsz1zw5llvsgzk7n9ibjwyd4dqqwq-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/cacheprovider.py:429
  /nix/store/3blbsz1zw5llvsgzk7n9ibjwyd4dqqwq-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/lastfailed: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-szv7ditv&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR ../../../.. - PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
========================= 2 warnings, 1 error in 0.07s =========================
ERROR: found no collectors for /nix/store/jfh0smmxb18pkbw5whr1s6d2nnb2mdfz-python3.12-symengine-0.14.1/lib/python3.12/site-packages/symengine

Traceback (most recent call last):
  File &quot;/nix/build/nix-19883-735930095/source/empty/../bin/test_python.py&quot;, line 6, in &lt;module&gt;
    raise Exception(&#x27;Tests failed&#x27;)
Exception: Tests failed</pre>

python313Packages.symengine
<pre>E   PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
=============================== warnings summary ===============================
../../../../store/wi545s8n8fr6wylzs5r5asa168s1ndqq-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:475
  /nix/store/wi545s8n8fr6wylzs5r5asa168s1ndqq-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:475: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/nodeids: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-39rofmfd&#x27;
    config.cache.set(&quot;cache/nodeids&quot;, sorted(self.cached_nodeids))

../../../../store/wi545s8n8fr6wylzs5r5asa168s1ndqq-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:429
  /nix/store/wi545s8n8fr6wylzs5r5asa168s1ndqq-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/cacheprovider.py:429: PytestCacheWarning: could not create cache path /nix/.pytest_cache/v/cache/lastfailed: [Errno 1] Operation not permitted: &#x27;/nix/pytest-cache-files-hgh6xl6u&#x27;
    config.cache.set(&quot;cache/lastfailed&quot;, self.lastfailed)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR ../../../.. - PermissionError: [Errno 1] Operation not permitted: &#x27;/nix/.Trashes&#x27;
========================= 2 warnings, 1 error in 0.10s =========================
ERROR: found no collectors for /nix/store/kkykfwyswbmjawz5lqrbq1gzjpsb3061-python3.13-symengine-0.14.1/lib/python3.13/site-packages/symengine

Traceback (most recent call last):
  File &quot;/nix/build/nix-19883-735930096/source/empty/../bin/test_python.py&quot;, line 6, in &lt;module&gt;
    raise Exception(&#x27;Tests failed&#x27;)
Exception: Tests failed</pre>

singular
<pre>&gt;&lt;lib rootsmr (d2t d2t_singular/rootsmr_lib.doc==&gt;d2t_singular/rootsmr_lib.tex(nrRootsProbab)(nrRootsDeterm)(symsignature)(sturmquery)(matbil)(matmult)(tracemult)(coords)(randcharpoly)(verify)(randlinpoly)(powersums)(symmfunc)(univarpoly)(qbase)==&gt;d2t_singular/rootsmr_lib.tex)
&gt;&lt;lib rootsur (d2t d2t_singular/rootsur_lib.doc==&gt;d2t_singular/rootsur_lib.tex(isuni)(whichvariable)(varsigns)(boundBuFou)(boundposDes)(boundDes)(allrealst)(maxabs)(allreal)(sturm)(sturmseq)(sturmha)(sturmhaseq)(reverse)(nrroots)(isparam)==&gt;d2t_singular/rootsur_lib.tex)
&gt;&lt;lib cimonom (d2t d2t_singular/cimonom_lib.doc==&gt;d2t_singular/cimonom_lib.tex(BelongSemig)(MinMult)(CompInt)==&gt;d2t_singular/cimonom_lib.tex)
&gt;&lt;lib gfan (d2t d2t_singular/gfan_lib.doc==&gt;d2t_singular/gfan_lib.tex(fullSpace)(origin)(positiveOrthant)(ambientDimension)(canonicalizeCone)(codimension)(coneViaPoints)(coneViaInequalities)(coneLink)(containsAsFace)(containsInSupport)(containsPositiveVector)(containsRelatively)(convexHull)(convexIntersection)(dimension)(dualCone)(equations)(faceContaining)(facets)(generatorsOfLinealitySpace)(generatorsOfSpan)(getLinearForms)(getMultiplicity)(inequalities)(isFullSpace)(isOrigin)(isSimplicial)(linealityDimension)(linealitySpace)(negatedCone)(polytopeViaInequalities)(polytopeViaPoints)(quotientLatticeBasis)(randomPoint)(rays)(relativeInteriorPoint)(semigroupGenerator)(setLinearForms)(setMultiplicity)(span)(uniquePoint)(containsInCollection)(emptyFan)(fanViaCones)(fullFan)(fVector)(getCone)(insertCone)(isCompatible)(isPure)(nmaxcones)(ncones)(numberOfConesOfDimension)(removeCone)(dualPolytope)(newtonPolytope)(vertices)(onesVector)==&gt;d2t_singular/gfan_lib.tex)
&gt;&lt;lib gitfan (d2t d2t_singular/gitfan_lib.doc==&gt;d2t_singular/gitfan_lib.tex(isAface)(afaces)(fullDimImages)(minimalAfaces)(orbitCones)(GITcone)(GITfan)(GITfanFromOrbitCones)(GITfanParallel)(movingCone)(computeAfaceOrbits)(minimalAfaceOrbits)(orbitConeOrbits)(minimalOrbitConeOrbits)(intersectOrbitsWithMovingCone)(groupActionOnQImage)(groupActionOnHashes)(permutationToIntvec)(evaluateProduct)(GITfanSymmetric)(GITfanParallelSymmetric)(bigintToBinary)(applyPermutationToIntvec)(hashToCone)(hashesToFan)(gitCone)==&gt;d2t_singular/gitfan_lib.tex)
&gt;&lt;lib polymake (d2t d2t_singular/polymake_lib.doc==&gt;d2t_singular/polymake_lib.tex{triangulations}{secondaryPolytope}{cycleLength}{splitPolygon}{eta}{findOrientedBoundary}{cyclePoints}{latticeArea}{picksFormula}{ellipticNF}==&gt;d2t_singular/polymake_lib.tex)
&gt;&lt;lib realizationMatroids (d2t d2t_singular/realizationMatroids_lib.doc==&gt;d2t_singular/realizationMatroids_lib.tex(realizationDim)(irrRealizationDim)(realizationDimPoly)==&gt;d2t_singular/realizationMatroids_lib.tex)
&gt;&lt;lib tropical (d2t d2t_singular/tropical_lib.doc==&gt;d2t_singular/tropical_lib.tex(tropicalLifting)(displayTropicalLifting)(puiseuxExpansion)(displayPuiseuxExpansion)(tropicalCurve)(drawTropicalCurve)
**** Error: while running example drawTropicalCurve from d2t_singular/tropical_lib.doc:610.
Call: &#x27;../Singular/Singular  -teqr12345678 --no-rc ./examples/drawTropicalCurve.sing &gt; ./examples/drawTropicalCurve.res&#x27;
make[4]: *** [Makefile-docbuild:180: d2t_singular/tropical_lib.tex] Error 1

**** Error: non-zero exit status of system call: &#x27;make -f Makefile-docbuild  --no-print-directory -s TAG=&#x27;-tag gfan&#x27; VERBOSE=1 ./d2t_singular/tropical_lib.tex&#x27;: Inappropriate ioctl for device
make[3]: *** [Makefile-docbuild:173: singular.tex] Error 1
make[3]: Leaving directory &#x27;/nix/build/nix-19883-735930090/source/doc&#x27;
make[2]: *** [Makefile:633: all-local] Error 2
make[2]: Leaving directory &#x27;/nix/build/nix-19883-735930090/source/doc&#x27;
make[1]: *** [Makefile:629: all-recursive] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-19883-735930090/source&#x27;
make: *** [Makefile:480: all] Error 2</pre>
