From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] borgbackup: fix build with __structuredAttrs
Date: Thu, 15 Oct 2026 20:00:34 +0000
Message-ID: <573482.c6201109808@nixpkgs.nixlore.dev>
In-Reply-To: <573482@nixpkgs.nixlore.dev>
References: <573482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573482#issuecomment-6201109808
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 573482 --additional-package borgbackup.tests --skip-package vorta`
Commit: `aab26b01ae22011bf7632b65e5d9baeb5af07a7a`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- emborg (python314Packages.emborg)
- python313Packages.emborg
- weblate

  ✅ 1 test built:

- borgbackup.tests.borgbackup

  ✅ 5 packages built:

- borgbackup
- borgmatic
- pika-backup
- prometheus-borgmatic-exporter
- deja-dup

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
============= 5 failed, 86 passed, 21 skipped in 484.46s (0:08:04) =============</pre>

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
============= 5 failed, 86 passed, 21 skipped in 634.27s (0:10:34) =============</pre>
