From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.yfinance: 1.5.1 -> 1.8.0
Date: Wed, 11 Nov 2026 00:51:10 +0000
Message-ID: <586500.c6783614928@nixpkgs.nixlore.dev>
In-Reply-To: <586500@nixpkgs.nixlore.dev>
References: <586500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586500#issuecomment-6783614928
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586500`
Commit: `4966a55c681289b2ec4bd4078f073f1134dcdc14`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- python313Packages.fava-investor
- python314Packages.fava-investor
- fava-investor

  ✅ 5 packages built:

- python314Packages.yfinance
- python313Packages.yfinance
- cgt-calc
- python314Packages.qiskit-finance
- python313Packages.qiskit-finance

---

python313Packages.fava-investor
<pre>E   ? ^
E
E   + [&#x27;asset_type    amount    percentage&#x27;,
E   ? ^
E
E      &#x27;------------  --------  ------------&#x27;,
E      &#x27;Total    200    100.0%&#x27;,
E   -  &#x27;unknown    200    100.0%&#x27;]
E   ?                            ^
E
E   +  &#x27;unknown    200    100.0%&#x27;,
E   ?                            ^
E
E   +  &#x27;Warning: skipping negative balance: -200 USD&#x27;,
E   +  &#x27;Warning: BNCT asset_allocation_* metadata does not add up to 100%. Padding &#x27;
E   +  &quot;with &#x27;unknown&#x27;.&quot;]
=========================== short test summary info ============================
FAILED fava_investor/modules/assetalloc_class/test_asset_allocation.py::TestScriptCheck::test_basic_specified - AssertionError: Lists differ: [&#x27;Warning: skipping negative balance: -200 [1...
FAILED fava_investor/modules/assetalloc_class/test_asset_allocation.py::TestScriptCheck::test_basic_unspecified - AssertionError: Lists differ: [&#x27;Warning: skipping negative balance: -200 [2...
================== 2 failed, 14 passed, 2 deselected in 0.82s ==================</pre>

fava-investor
<pre>E   ? ^
E
E   + [&#x27;asset_type    amount    percentage&#x27;,
E   ? ^
E
E      &#x27;------------  --------  ------------&#x27;,
E      &#x27;Total    200    100.0%&#x27;,
E   -  &#x27;unknown    200    100.0%&#x27;]
E   ?                            ^
E
E   +  &#x27;unknown    200    100.0%&#x27;,
E   ?                            ^
E
E   +  &#x27;Warning: skipping negative balance: -200 USD&#x27;,
E   +  &#x27;Warning: BNCT asset_allocation_* metadata does not add up to 100%. Padding &#x27;
E   +  &quot;with &#x27;unknown&#x27;.&quot;]
=========================== short test summary info ============================
FAILED fava_investor/modules/assetalloc_class/test_asset_allocation.py::TestScriptCheck::test_basic_specified - AssertionError: Lists differ: [&#x27;Warning: skipping negative balance: -200 [1...
FAILED fava_investor/modules/assetalloc_class/test_asset_allocation.py::TestScriptCheck::test_basic_unspecified - AssertionError: Lists differ: [&#x27;Warning: skipping negative balance: -200 [2...
================== 2 failed, 14 passed, 2 deselected in 0.84s ==================</pre>
