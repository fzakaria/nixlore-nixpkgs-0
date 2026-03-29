From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fava: 1.30.11 -> 1.30.12
Date: Sun, 29 Mar 2026 04:03:48 +0000
Message-ID: <504501.c4149375678@nixpkgs.nixlore.dev>
In-Reply-To: <504501@nixpkgs.nixlore.dev>
References: <504501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504501#issuecomment-4149375678
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504501`
Commit: [`e6357eaaf16bcd0490260752b0919bf136ce9398`](https://github.com/NixOS/nixpkgs/commit/e6357eaaf16bcd0490260752b0919bf136ce9398) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e6357eaaf16bcd0490260752b0919bf136ce9398..pull/504501/head))
Merge: [`49dd41c7bc1a1e36e54fce33bb8d42e29c947c86`](https://github.com/NixOS/nixpkgs/commit/49dd41c7bc1a1e36e54fce33bb8d42e29c947c86)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/23700836802

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- fava-investor (python313Packages.fava-investor)
- fava-investor.dist (python313Packages.fava-investor.dist)
- python314Packages.fava-investor
- python314Packages.fava-investor.dist

  :white_check_mark: 12 packages built:

- fava (python313Packages.fava)
- fava.dist (python313Packages.fava.dist)
- python313Packages.fava-dashboards
- python313Packages.fava-dashboards.dist
- python313Packages.fava-portfolio-returns
- python313Packages.fava-portfolio-returns.dist
- python314Packages.fava
- python314Packages.fava-dashboards
- python314Packages.fava-dashboards.dist
- python314Packages.fava-portfolio-returns
- python314Packages.fava-portfolio-returns.dist
- python314Packages.fava.dist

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
========================= 2 failed, 16 passed in 3.75s =========================</pre>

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
========================= 2 failed, 16 passed in 2.51s =========================</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- fava-investor (python313Packages.fava-investor)
- fava-investor.dist (python313Packages.fava-investor.dist)
- python314Packages.fava-investor
- python314Packages.fava-investor.dist

  :white_check_mark: 12 packages built:

- fava (python313Packages.fava)
- fava.dist (python313Packages.fava.dist)
- python313Packages.fava-dashboards
- python313Packages.fava-dashboards.dist
- python313Packages.fava-portfolio-returns
- python313Packages.fava-portfolio-returns.dist
- python314Packages.fava
- python314Packages.fava-dashboards
- python314Packages.fava-dashboards.dist
- python314Packages.fava-portfolio-returns
- python314Packages.fava-portfolio-returns.dist
- python314Packages.fava.dist

---

Error logs: `aarch64-linux`

fava-investor
<pre>/nix/store/5a51map2r1kysw3j8ldw2fwzrj86ip15-python3.13-beancount-3.2.0/lib/python3.13/site-packages/beancount/utils/test_utils.py:329: in assertLines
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
========================= 2 failed, 16 passed in 1.64s =========================</pre>

python314Packages.fava-investor
<pre>/nix/store/gwdavwpc131pc1gaixahnpiaz7wixcdy-python3.14-beancount-3.2.0/lib/python3.14/site-packages/beancount/utils/test_utils.py:329: in assertLines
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
========================= 2 failed, 16 passed in 1.53s =========================</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- fava-investor (python313Packages.fava-investor)
- fava-investor.dist (python313Packages.fava-investor.dist)
- python314Packages.fava-investor
- python314Packages.fava-investor.dist

  :white_check_mark: 12 packages built:

- fava (python313Packages.fava)
- fava.dist (python313Packages.fava.dist)
- python313Packages.fava-dashboards
- python313Packages.fava-dashboards.dist
- python313Packages.fava-portfolio-returns
- python313Packages.fava-portfolio-returns.dist
- python314Packages.fava
- python314Packages.fava-dashboards
- python314Packages.fava-dashboards.dist
- python314Packages.fava-portfolio-returns
- python314Packages.fava-portfolio-returns.dist
- python314Packages.fava.dist

---

Error logs: `x86_64-darwin`

fava-investor
<pre>/nix/store/4js94hm37j61hccdn6rdn5rjmx69npl2-python3.13-beancount-3.2.0/lib/python3.13/site-packages/beancount/utils/test_utils.py:329: in assertLines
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
========================= 2 failed, 16 passed in 9.24s =========================</pre>

python314Packages.fava-investor
<pre>/nix/store/jk2d1yhsc9sif0rafibdn9v28v3xy17i-python3.14-beancount-3.2.0/lib/python3.14/site-packages/beancount/utils/test_utils.py:329: in assertLines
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
========================= 2 failed, 16 passed in 7.75s =========================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- fava-investor (python313Packages.fava-investor)
- fava-investor.dist (python313Packages.fava-investor.dist)
- python314Packages.fava-investor
- python314Packages.fava-investor.dist

  :white_check_mark: 12 packages built:

- fava (python313Packages.fava)
- fava.dist (python313Packages.fava.dist)
- python313Packages.fava-dashboards
- python313Packages.fava-dashboards.dist
- python313Packages.fava-portfolio-returns
- python313Packages.fava-portfolio-returns.dist
- python314Packages.fava
- python314Packages.fava-dashboards
- python314Packages.fava-dashboards.dist
- python314Packages.fava-portfolio-returns
- python314Packages.fava-portfolio-returns.dist
- python314Packages.fava.dist

---

Error logs: `aarch64-darwin`

fava-investor
<pre>/nix/store/kkz4392gpn8j9v15lczna0h6vsjwgaa0-python3.13-beancount-3.2.0/lib/python3.13/site-packages/beancount/utils/test_utils.py:329: in assertLines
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
========================= 2 failed, 16 passed in 1.24s =========================</pre>

python314Packages.fava-investor
<pre>/nix/store/jjcfr1d8sfg3fv4g8jg17zgbfxyb7fk4-python3.14-beancount-3.2.0/lib/python3.14/site-packages/beancount/utils/test_utils.py:329: in assertLines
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
========================= 2 failed, 16 passed in 1.06s =========================</pre>
