From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-26.05] borgbackup: 1.4.4 -> 1.4.5
Date: Tue, 01 Sep 2026 19:50:41 +0000
Message-ID: <558692.c5499540041@nixpkgs.nixlore.dev>
In-Reply-To: <558692@nixpkgs.nixlore.dev>
References: <558692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558692#issuecomment-5499540041
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 558692`
Commit: `25f0fb2fa58e189a44f5f31a0d6c536397d1df7e`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- emborg (python313Packages.emborg)
- python314Packages.emborg

  :white_check_mark: 7 packages built:

- borgbackup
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
============= 5 failed, 86 passed, 21 skipped in 157.47s (0:02:37) =============</pre>

python314Packages.emborg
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
============= 5 failed, 86 passed, 21 skipped in 223.40s (0:03:43) =============</pre>
