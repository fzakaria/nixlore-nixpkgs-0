From: "lesbiannix" <lesbiannix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.beancount: 3.1.0 -> 3.2.0
Date: Fri, 19 Sep 2025 00:57:14 +0000
Message-ID: <444175.c3310127810@nixpkgs.nixlore.dev>
In-Reply-To: <444175@nixpkgs.nixlore.dev>
References: <444175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444175#issuecomment-3310127810
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444175`
Commit: `ee63660e0e9a4954ead9f38559cd97c0221053ac`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- beanquery (python313Packages.beanquery)
- beanquery.dist (python313Packages.beanquery.dist)
- fava
- fava.dist
- python312Packages.beanquery
- python312Packages.beanquery.dist

  :white_check_mark: 23 packages built:

- beancount (python313Packages.beancount)
- beancount-ing-diba
- beancount-ing-diba.dist
- beancount-share
- beancount-share.dist
- beancount.dist (python313Packages.beancount.dist)
- beanprice
- beanprice.dist
- ledger2beancount
- python312Packages.beancount
- python312Packages.beancount-docverif
- python312Packages.beancount-docverif.dist
- python312Packages.beancount-plugin-utils
- python312Packages.beancount-plugin-utils.dist
- python312Packages.beancount.dist
- python312Packages.beangulp
- python312Packages.beangulp.dist
- python313Packages.beancount-docverif
- python313Packages.beancount-docverif.dist
- python313Packages.beancount-plugin-utils
- python313Packages.beancount-plugin-utils.dist
- python313Packages.beangulp
- python313Packages.beangulp.dist

---

Error logs: `x86_64-linux`

beanquery
<pre>E       ?  -
E       + ,42    TESTS,

beanquery/query_render_test.py:530: AssertionError
=========================== short test summary info ============================
FAILED beanquery/query_render_test.py::TestAmountRenderer::test_amount - AssertionError: Lists differ: [&#x27; 100.00 USD&#x27;] != [&#x27;100.00 USD&#x27;]
FAILED beanquery/query_render_test.py::TestAmountRenderer::test_currency_padding - AssertionError: Lists differ: [&#x27; 1.00 XY  &#x27;, &#x27; 1.00 XYZ &#x27;, &#x27; 1.00 XYZK&#x27;] !=...
FAILED beanquery/query_render_test.py::TestAmountRenderer::test_decimal_alignment - AssertionError: Lists differ: [&#x27; 1.0   AA&#x27;, &#x27; 1.00  BB&#x27;, &#x27; 1.000 CC&#x27;] != [&#x27;...
FAILED beanquery/query_render_test.py::TestAmountRenderer::test_many - AssertionError: Lists differ: [&#x27;    0.0001 USD &#x27;, &#x27;   20.002  HOOL&#x27;, &#x27;   33...
FAILED beanquery/query_render_test.py::TestAmountRenderer::test_quantization_many - AssertionError: Lists differ: [&#x27; 1.0000 ETH&#x27;] != [&#x27;1.0000 ETH&#x27;]
FAILED beanquery/query_render_test.py::TestAmountRenderer::test_quantization_one - AssertionError: Lists differ: [&#x27; 1.0000 ETH&#x27;] != [&#x27;1.0000 ETH&#x27;]
FAILED beanquery/query_render_test.py::TestPositionRenderer::test_positions_with_price - AssertionError: Lists differ: [&#x27;   5.000 HOOL { 500.23  USD }&#x27;, &#x27; 123     C...
FAILED beanquery/query_render_test.py::TestPositionRenderer::test_simple_poitions - AssertionError: Lists differ: [&#x27; 3.00  USD &#x27;, &#x27; 3.00  CAD &#x27;, &#x27; 3.000 HOOL[4...
FAILED beanquery/query_render_test.py::TestInventoryRenderer::test_inventory - AssertionError: Lists differ: [&#x27; 100.00 USD&#x27;] != [&#x27;100.00 USD&#x27;]
FAILED beanquery/query_render_test.py::TestInventoryRenderer::test_inventory_tabular - AssertionError: Lists differ: [&#x27; 100.00 USD&#x27;] != [&#x27;100.00 USD&#x27;]
FAILED beanquery/query_render_test.py::TestInventoryRenderer::test_inventory_too_many - AssertionError: Lists differ: [&#x27; 10 AA &amp;  2 BB &amp;  3 CC &amp;  4 DD           [5...
FAILED beanquery/query_render_test.py::TestCostRenderer::test_cost - AssertionError: Lists differ: [&#x27; 1.0000 ETH                     &#x27;, &#x27; 1.00[6...
FAILED beanquery/query_render_test.py::TestQueryRenderText::test_render_expand - AssertionError: &#x27;+----+--------------+---+\n| x  |     inv      | q |\n+---...
FAILED beanquery/query_render_test.py::TestQueryRenderCSV::test_render_expand - AssertionError: &#x27;x,inv,q\n11,  1.00 EUR  ,2\n,  1    TESTS,\n,  1.00 US[37 ...
================== 14 failed, 279 passed in 77.00s (0:01:17) ===================</pre>

python312Packages.beanquery
<pre>E       ?  -
E       + ,42    TESTS,

beanquery/query_render_test.py:530: AssertionError
=========================== short test summary info ============================
FAILED beanquery/query_render_test.py::TestAmountRenderer::test_amount - AssertionError: Lists differ: [&#x27; 100.00 USD&#x27;] != [&#x27;100.00 USD&#x27;]
FAILED beanquery/query_render_test.py::TestAmountRenderer::test_currency_padding - AssertionError: Lists differ: [&#x27; 1.00 XY  &#x27;, &#x27; 1.00 XYZ &#x27;, &#x27; 1.00 XYZK&#x27;] !=...
FAILED beanquery/query_render_test.py::TestAmountRenderer::test_decimal_alignment - AssertionError: Lists differ: [&#x27; 1.0   AA&#x27;, &#x27; 1.00  BB&#x27;, &#x27; 1.000 CC&#x27;] != [&#x27;...
FAILED beanquery/query_render_test.py::TestAmountRenderer::test_many - AssertionError: Lists differ: [&#x27;    0.0001 USD &#x27;, &#x27;   20.002  HOOL&#x27;, &#x27;   33...
FAILED beanquery/query_render_test.py::TestAmountRenderer::test_quantization_many - AssertionError: Lists differ: [&#x27; 1.0000 ETH&#x27;] != [&#x27;1.0000 ETH&#x27;]
FAILED beanquery/query_render_test.py::TestAmountRenderer::test_quantization_one - AssertionError: Lists differ: [&#x27; 1.0000 ETH&#x27;] != [&#x27;1.0000 ETH&#x27;]
FAILED beanquery/query_render_test.py::TestPositionRenderer::test_positions_with_price - AssertionError: Lists differ: [&#x27;   5.000 HOOL { 500.23  USD }&#x27;, &#x27; 123     C...
FAILED beanquery/query_render_test.py::TestPositionRenderer::test_simple_poitions - AssertionError: Lists differ: [&#x27; 3.00  USD &#x27;, &#x27; 3.00  CAD &#x27;, &#x27; 3.000 HOOL[4...
FAILED beanquery/query_render_test.py::TestInventoryRenderer::test_inventory - AssertionError: Lists differ: [&#x27; 100.00 USD&#x27;] != [&#x27;100.00 USD&#x27;]
FAILED beanquery/query_render_test.py::TestInventoryRenderer::test_inventory_tabular - AssertionError: Lists differ: [&#x27; 100.00 USD&#x27;] != [&#x27;100.00 USD&#x27;]
FAILED beanquery/query_render_test.py::TestInventoryRenderer::test_inventory_too_many - AssertionError: Lists differ: [&#x27; 10 AA &amp;  2 BB &amp;  3 CC &amp;  4 DD           [5...
FAILED beanquery/query_render_test.py::TestCostRenderer::test_cost - AssertionError: Lists differ: [&#x27; 1.0000 ETH                     &#x27;, &#x27; 1.00[6...
FAILED beanquery/query_render_test.py::TestQueryRenderText::test_render_expand - AssertionError: &#x27;+----+--------------+---+\n| x  |     inv      | q |\n+---...
FAILED beanquery/query_render_test.py::TestQueryRenderCSV::test_render_expand - AssertionError: &#x27;x,inv,q\n11,  1.00 EUR  ,2\n,  1    TESTS,\n,  1.00 US[37 ...
================== 14 failed, 279 passed in 80.15s (0:01:20) ===================</pre>
