From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: fix build failure
Date: Wed, 29 Jul 2026 03:30:13 +0000
Message-ID: <546780.c5112469963@nixpkgs.nixlore.dev>
In-Reply-To: <546780@nixpkgs.nixlore.dev>
References: <546780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546780#issuecomment-5112469963
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 546780 --additional-package borgbackup.tests`
Commit: `998e7b434a615cda69609b10bdb1be13f1cd2321`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- emborg (python314Packages.emborg)
- python313Packages.emborg

  :white_check_mark: 8 packages built:

- borgbackup
- borgbackup.tests.borgbackup
- borgmatic
- deja-dup
- pika-backup
- prometheus-borgmatic-exporter
- vorta
- weblate

---

emborg
<pre>                            &#x27;⟪EMBORG⟫/tests/configs/test6patterns&#x27;,
                            &#x27;⟪EMBORG⟫/tests/configs/test7&#x27;,
                            &#x27;⟪EMBORG⟫/tests/configs/test7patterns&#x27;,
                            &#x27;⟪EMBORG⟫/tests/configs/test8&#x27;,
                        ]:
                            each = each.replace(&quot;⟪EMBORG⟫&quot;, emborg_dir_wo_slash)
&gt;                           assert each in paths
E                           AssertionError: assert &#x27;build/source/tests/configs/subdir&#x27; in [&#x27;build/source/tests/configs&#x27;, &#x27;build/source/tests/configs/README&#x27;, &#x27;build/source/tests/configs/overdue.conf&#x27;, &#x27;build/source/tests/configs/settings&#x27;, &#x27;build/source/tests/configs/test0&#x27;, &#x27;build/source/tests/configs/test1&#x27;, ...]

tests/test_emborg.py:348: AssertionError
----------------------------- Captured stdout call -----------------------------
run_before_borg on test0
run_after_borg on test0
=========================== short test summary info ============================
FAILED tests/test_emborg.py::test_emborg_with_configs[93] - AssertionError: Test ‘bathmat’ fails.
FAILED tests/test_emborg.py::test_emborg_with_configs[94] - AssertionError: Test ‘allot’ fails.
FAILED tests/test_emborg.py::test_emborg_with_configs[95] - AssertionError: Test ‘clutter’ fails.
FAILED tests/test_emborg.py::test_emborg_with_configs[96] - AssertionError: Test ‘interior’ fails.
FAILED tests/test_emborg.py::test_emborg_api - AssertionError: assert &#x27;build/source/tests/configs/subdir&#x27; in [&#x27;build/sourc...
============= 5 failed, 86 passed, 21 skipped in 183.72s (0:03:03) =============</pre>

python313Packages.emborg
<pre>                            &#x27;⟪EMBORG⟫/tests/configs/test6patterns&#x27;,
                            &#x27;⟪EMBORG⟫/tests/configs/test7&#x27;,
                            &#x27;⟪EMBORG⟫/tests/configs/test7patterns&#x27;,
                            &#x27;⟪EMBORG⟫/tests/configs/test8&#x27;,
                        ]:
                            each = each.replace(&quot;⟪EMBORG⟫&quot;, emborg_dir_wo_slash)
&gt;                           assert each in paths
E                           AssertionError: assert &#x27;build/source/tests/configs/subdir&#x27; in [&#x27;build/source/tests/configs&#x27;, &#x27;build/source/tests/configs/README&#x27;, &#x27;build/source/tests/configs/overdue.conf&#x27;, &#x27;build/source/tests/configs/settings&#x27;, &#x27;build/source/tests/configs/test0&#x27;, &#x27;build/source/tests/configs/test1&#x27;, ...]

tests/test_emborg.py:348: AssertionError
----------------------------- Captured stdout call -----------------------------
run_before_borg on test0
run_after_borg on test0
=========================== short test summary info ============================
FAILED tests/test_emborg.py::test_emborg_with_configs[93] - AssertionError: Test ‘bathmat’ fails.
FAILED tests/test_emborg.py::test_emborg_with_configs[94] - AssertionError: Test ‘allot’ fails.
FAILED tests/test_emborg.py::test_emborg_with_configs[95] - AssertionError: Test ‘clutter’ fails.
FAILED tests/test_emborg.py::test_emborg_with_configs[96] - AssertionError: Test ‘interior’ fails.
FAILED tests/test_emborg.py::test_emborg_api - AssertionError: assert &#x27;build/source/tests/configs/subdir&#x27; in [&#x27;build/sourc...
============= 5 failed, 86 passed, 21 skipped in 258.10s (0:04:18) =============</pre>
