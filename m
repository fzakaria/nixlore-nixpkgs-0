From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] borgbackup: fix build with __structuredAttrs
Date: Thu, 15 Oct 2026 20:00:41 +0000
Message-ID: <573482.c6201111810@nixpkgs.nixlore.dev>
In-Reply-To: <573482@nixpkgs.nixlore.dev>
References: <573482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573482#issuecomment-6201111810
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
- prometheus-borgmatic-exporter
- borgmatic
- pika-backup
- deja-dup

---

Error logs: `x86_64-linux`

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

weblate
<pre>  File &quot;/nix/store/1p2fja7y7dy76d7jbkrc51wrlssdz6zf-python3.14-pytest-9.1.1/lib/python3.14/site-packages/pytest/__main__.py&quot;, line 9, in &lt;module&gt;
  File &quot;/nix/store/1p2fja7y7dy76d7jbkrc51wrlssdz6zf-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py&quot;, line 253, in _console_main
  File &quot;/nix/store/1p2fja7y7dy76d7jbkrc51wrlssdz6zf-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/config/__init__.py&quot;, line 229, in _main
  File &quot;/nix/store/90b7vd0808jbf0jqfxwzqnzpgqsgknmy-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_hooks.py&quot;, line 512, in __call__
  File &quot;/nix/store/90b7vd0808jbf0jqfxwzqnzpgqsgknmy-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_manager.py&quot;, line 120, in _hookexec
  File &quot;/nix/store/90b7vd0808jbf0jqfxwzqnzpgqsgknmy-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py&quot;, line 167, in _multicall
  File &quot;/nix/store/90b7vd0808jbf0jqfxwzqnzpgqsgknmy-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py&quot;, line 121, in _multicall
  File &quot;/nix/store/1p2fja7y7dy76d7jbkrc51wrlssdz6zf-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/main.py&quot;, line 377, in pytest_cmdline_main
  File &quot;/nix/store/1p2fja7y7dy76d7jbkrc51wrlssdz6zf-python3.14-pytest-9.1.1/lib/python3.14/site-packages/_pytest/main.py&quot;, line 362, in wrap_session
FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/source&#x27;
/nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup: line 172: /dev/null: No such file or directory
/nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup: line 174: /dev/null: No such file or directory
/nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup: line 278: /dev/null: No such file or directory
/nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup: line 256: /dev/null: No such file or directory
/nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup: line 259: /dev/null: No such file or directory
/nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup: line 172: /dev/null: No such file or directory
/nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup: line 174: /dev/null: No such file or directory
/nix/store/an9g93vg5b02j74y38zfajswa0f10p2z-stdenv-linux/setup: line 278: /dev/null: No such file or directory
stopping postgresql
/nix/store/h879jifb3hzkwspalhy43ck8c6pfpjhh-postgresql-test-hook/nix-support/setup-hook: line 83: /nix/store/vq4kynp3jwqh97z58bqbz0hyamhqayyp-postgresql-18.6/bin/pg_ctl: No such file or directory</pre>
