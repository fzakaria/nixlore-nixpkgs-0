From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.markdown2: 2.5.4 -> 2.5.5
Date: Sat, 28 Mar 2026 15:23:31 +0000
Message-ID: <496764.c4148256547@nixpkgs.nixlore.dev>
In-Reply-To: <496764@nixpkgs.nixlore.dev>
References: <496764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496764#issuecomment-4148256547
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 496764`
Commit: `5dad4a8d6babd6f7bb66ee7fcb0ea67ad9ad2572`

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- fava-investor (python313Packages.fava-investor)
- fava-investor.dist (python313Packages.fava-investor.dist)
- hydra
- hydra.doc
- python313Packages.osxphotos
- python313Packages.osxphotos.dist
- python314Packages.fava-investor
- python314Packages.fava-investor.dist
- python314Packages.osxphotos
- python314Packages.osxphotos.dist

  :white_check_mark: 72 packages built:

- calibre-web
- calibre-web.dist
- devtoolbox
- fava (python313Packages.fava)
- fava.dist (python313Packages.fava.dist)
- json-schema-for-humans (python313Packages.json-schema-for-humans)
- json-schema-for-humans.dist (python313Packages.json-schema-for-humans.dist)
- kicadAddons.kikit
- kicadAddons.kikit-library
- kikit
- kikit.dist
- maestral-gui
- maestral-gui.dist
- nixVersions.git
- nixVersions.git.dev
- nixVersions.git.doc
- nixVersions.git.man
- nixVersions.latest
- nixVersions.latest.dev
- nixVersions.latest.doc
- nixVersions.latest.man
- nixVersions.nix_2_33
- nixVersions.nix_2_33.dev
- nixVersions.nix_2_33.doc
- nixVersions.nix_2_33.man
- pyfa
- pyspread
- pyspread.dist
- python313Packages.bx-py-utils
- python313Packages.bx-py-utils.dist
- python313Packages.fava-dashboards
- python313Packages.fava-dashboards.dist
- python313Packages.fava-portfolio-returns
- python313Packages.fava-portfolio-returns.dist
- python313Packages.fschat
- python313Packages.fschat.dist
- python313Packages.jaraco-abode
- python313Packages.jaraco-abode.dist
- python313Packages.markdown2
- python313Packages.markdown2.dist
- python313Packages.nicegui
- python313Packages.nicegui-highcharts
- python313Packages.nicegui-highcharts.dist
- python313Packages.nicegui.dist
- python313Packages.pdoc
- python313Packages.pdoc.dist
- python314Packages.bx-py-utils
- python314Packages.bx-py-utils.dist
- python314Packages.fava
- python314Packages.fava-dashboards
- python314Packages.fava-dashboards.dist
- python314Packages.fava-portfolio-returns
- python314Packages.fava-portfolio-returns.dist
- python314Packages.fava.dist
- python314Packages.fschat
- python314Packages.fschat.dist
- python314Packages.jaraco-abode
- python314Packages.jaraco-abode.dist
- python314Packages.json-schema-for-humans
- python314Packages.json-schema-for-humans.dist
- python314Packages.markdown2
- python314Packages.markdown2.dist
- python314Packages.nicegui
- python314Packages.nicegui-highcharts
- python314Packages.nicegui-highcharts.dist
- python314Packages.nicegui.dist
- python314Packages.pdoc
- python314Packages.pdoc.dist
- tests.home-assistant-component-tests.abode
- tests.lib-tests
- urlwatch
- urlwatch.dist

---

Error logs: `x86_64-linux`

fava-investor
<pre>/nix/store/h3m3qzn2bbk54mkqy8fns0d51xiyib72-python3.13-beancount-3.2.0/lib/python3.13/site-packages/beancount/utils/test_utils.py:329: in assertLines
    self.assertEqual(lines1, lines2, message)
E   AssertionError: Lists differ: [&#x27;ass[43 chars]---------  --------  ------------&#x27;, &#x27;Total    [82 chars].0%&#x27;] != [&#x27;ass[43 chars]-----  --------  ------------&#x27;, &#x27;Total    140,[78 chars].0%&#x27;]
E
E   First differing element 1:
E   &#x27;-----------------  --------  ------------&#x27;
E   &#x27;-------------  --------  ------------&#x27;
E
E     [&#x27;asset_type    amount    percentage&#x27;,
E   -  &#x27;-----------------  --------  ------------&#x27;,
E   ?                ----
E
E   +  &#x27;-------------  --------  ------------&#x27;,
E      &#x27;Total    140,000    100.0%&#x27;,
E      &#x27;equity    140,000    100.0%&#x27;,
E      &#x27;international   140,000    100.0%&#x27;]
=========================== short test summary info ============================
FAILED fava_investor/modules/assetalloc_class/test_asset_allocation.py::TestScriptCheck::test_multicurrency - AssertionError: Lists differ: [&#x27;ass[43 chars]---------  --------  ---------...
FAILED fava_investor/modules/assetalloc_class/test_asset_allocation.py::TestScriptCheck::test_tree_empty_parent - AssertionError: Lists differ: [&#x27;ass[43 chars]---------  --------  ---------...
========================= 2 failed, 16 passed in 2.08s =========================</pre>

hydra
<pre>       CPU Time: 585.21 seconds (usr: 0.93s | sys: 0.13s | cusr: 469.76s | csys: 114.39s)
      CPU Usage: 475%
    --&gt;  Result: FAILED  &lt;--

1..1
not ok 1 - Passed tests when run by yath
stderr:
test.pl: Defaulting $YATH_JOB_COUNT to $NIX_BUILD_CORES (8)
yath exited with 256

Summary of Failures:

2/2 hydra:testsuite  FAIL           124.65s   (exit status 255 or 0xff)

Ok:                1
Fail:              1

Full log written to /build/source/build/meson-logs/testlog.txt</pre>

python313Packages.osxphotos
<pre>adding &#x27;tests/plugins/__init__.py&#x27;
adding &#x27;tests/plugins/env_vars.py&#x27;
adding &#x27;osxphotos-0.75.1.dist-info/METADATA&#x27;
adding &#x27;osxphotos-0.75.1.dist-info/WHEEL&#x27;
adding &#x27;osxphotos-0.75.1.dist-info/entry_points.txt&#x27;
adding &#x27;osxphotos-0.75.1.dist-info/top_level.txt&#x27;
adding &#x27;osxphotos-0.75.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built osxphotos-0.75.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/osxphotos-0.75.1...OK
Repacking wheel as ./osxphotos-0.75.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for osxphotos-0.75.1-py3-none-any.whl
  - psutil not installed
  - whenever&lt;0.9.0,&gt;=0.8.3 not satisfied by version 0.10.0b2</pre>

python314Packages.fava-investor
<pre>/nix/store/g2xjfnck8jhmax9i722m54kng1flb4pk-python3.14-beancount-3.2.0/lib/python3.14/site-packages/beancount/utils/test_utils.py:329: in assertLines
    self.assertEqual(lines1, lines2, message)
E   AssertionError: Lists differ: [&#x27;ass[43 chars]---------  --------  ------------&#x27;, &#x27;Total    [82 chars].0%&#x27;] != [&#x27;ass[43 chars]-----  --------  ------------&#x27;, &#x27;Total    140,[78 chars].0%&#x27;]
E
E   First differing element 1:
E   &#x27;-----------------  --------  ------------&#x27;
E   &#x27;-------------  --------  ------------&#x27;
E
E     [&#x27;asset_type    amount    percentage&#x27;,
E   -  &#x27;-----------------  --------  ------------&#x27;,
E   ?                ----
E
E   +  &#x27;-------------  --------  ------------&#x27;,
E      &#x27;Total    140,000    100.0%&#x27;,
E      &#x27;equity    140,000    100.0%&#x27;,
E      &#x27;international   140,000    100.0%&#x27;]
=========================== short test summary info ============================
FAILED fava_investor/modules/assetalloc_class/test_asset_allocation.py::TestScriptCheck::test_multicurrency - AssertionError: Lists differ: [&#x27;ass[43 chars]---------  --------  ---------...
FAILED fava_investor/modules/assetalloc_class/test_asset_allocation.py::TestScriptCheck::test_tree_empty_parent - AssertionError: Lists differ: [&#x27;ass[43 chars]---------  --------  ---------...
========================= 2 failed, 16 passed in 2.26s =========================</pre>
