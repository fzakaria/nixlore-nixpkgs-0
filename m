From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.securesystemslib: 1.4.0 -> 1.6.0
Date: Sun, 15 Nov 2026 11:37:34 +0000
Message-ID: <588557.c6893733006@nixpkgs.nixlore.dev>
In-Reply-To: <588557@nixpkgs.nixlore.dev>
References: <588557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588557#issuecomment-6893733006
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 588557`
Commit: `71baca4397cebe8b0bdc97152bab48db558768cf`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python313Packages.kagglehub
- python314Packages.kagglehub

  ✅ 16 packages built:

- python313Packages.securesystemslib
- python313Packages.tuf
- python313Packages.sigstore
- python313Packages.model-signing
- python314Packages.securesystemslib
- python314Packages.tuf
- python314Packages.sigstore
- python314Packages.kernels
- python314Packages.model-signing
- python313Packages.compliance-trestle
- python313Packages.kernels
- python314Packages.compliance-trestle
- heretic
- python313Packages.heretic-llm
- ggshield
- python314Packages.heretic-llm

---

python313Packages.kagglehub
<pre>  File &quot;/nix/store/vxx0p3vw3ahmk0k847zf1qk0y8da3adg-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/unittest.py&quot;, line 410 in runtest
  File &quot;/nix/store/vxx0p3vw3ahmk0k847zf1qk0y8da3adg-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/runner.py&quot;, line 184 in pytest_runtest_call
  File &quot;/nix/store/bvb11275lxv8izx2yxjvqgakqa2byydj-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_execution.py&quot;, line 147 in _multicall
  File &quot;/nix/store/bvb11275lxv8izx2yxjvqgakqa2byydj-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 183 in _hookexec
  File &quot;/nix/store/bvb11275lxv8izx2yxjvqgakqa2byydj-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_caller.py&quot;, line 197 in __call__
  File &quot;/nix/store/vxx0p3vw3ahmk0k847zf1qk0y8da3adg-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/runner.py&quot;, line 250 in &lt;lambda&gt;
  File &quot;/nix/store/vxx0p3vw3ahmk0k847zf1qk0y8da3adg-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/runner.py&quot;, line 361 in from_call
  File &quot;/nix/store/vxx0p3vw3ahmk0k847zf1qk0y8da3adg-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/runner.py&quot;, line 249 in call_and_report
  File &quot;/nix/store/vxx0p3vw3ahmk0k847zf1qk0y8da3adg-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/runner.py&quot;, line 139 in runtestprotocol
  File &quot;/nix/store/vxx0p3vw3ahmk0k847zf1qk0y8da3adg-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/runner.py&quot;, line 118 in pytest_runtest_protocol
  File &quot;/nix/store/bvb11275lxv8izx2yxjvqgakqa2byydj-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_execution.py&quot;, line 147 in _multicall
  File &quot;/nix/store/bvb11275lxv8izx2yxjvqgakqa2byydj-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 183 in _hookexec
  File &quot;/nix/store/bvb11275lxv8izx2yxjvqgakqa2byydj-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_caller.py&quot;, line 197 in __call__
  File &quot;/nix/store/vxx0p3vw3ahmk0k847zf1qk0y8da3adg-python3.13-pytest-9.1.1/lib/python3.13/site-packages/_pytest/main.py&quot;, line 408 in pytest_runtestloop
  File &quot;/nix/store/bvb11275lxv8izx2yxjvqgakqa2byydj-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_execution.py&quot;, line 147 in _multicall
  File &quot;/nix/store/bvb11275lxv8izx2yxjvqgakqa2byydj-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 183 in _hookexec
  File &quot;/nix/store/bvb11275lxv8izx2yxjvqgakqa2byydj-python3.13-pluggy-1.7.0/lib/python3.13/site-packages/pluggy/_caller.py&quot;, line 197 in __call__

Extension modules: markupsafe._speedups, google._upb._message, _brotli, backports.zstd._zstd, yaml._yaml, _cffi_backend (total: 6)
/nix/store/ji85y70rwi57jb2m0l3qpnvjp6l6m78m-pytest-check-hook/nix-support/setup-hook: line 23:   310 Segmentation fault         (core dumped) /nix/store/rm0rvb03awsc448vj2sifkynqjpz158x-python3-3.13.18/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python314Packages.kagglehub
<pre>  Binary file &quot;/nix/store/r3hvhzl5fxhrgn0rfy5g7rda17702pj4-glibc-2.44-57/lib/libc.so.6&quot;, at dlopen+0x6b [0x7ffff749b79b]
  Binary file &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0&quot;, at +0x33be07 [0x7ffff7b3be07]
  Binary file &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x746f [0x7ffff7acd1af]
  Binary file &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0&quot;, at +0x2d7cf4 [0x7ffff7ad7cf4]
  Binary file &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0&quot;, at +0x11328f [0x7ffff791328f]
  Binary file &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0&quot;, at PyObject_CallMethodObjArgs+0x117 [0x7ffff7916787]
  Binary file &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0&quot;, at +0x337dd3 [0x7ffff7b37dd3]
  Binary file &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0&quot;, at PyImport_ImportModuleLevelObject+0x12d [0x7ffff7b38abd]
  Binary file &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x746f [0x7ffff7acd1af]
  Binary file &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0&quot;, at +0x2d7cf4 [0x7ffff7ad7cf4]
  Binary file &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0&quot;, at +0x11328f [0x7ffff791328f]
  Binary file &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0&quot;, at PyObject_CallMethodObjArgs+0x117 [0x7ffff7916787]
  Binary file &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0&quot;, at PyImport_ImportModuleLevelObject+0x9b2 [0x7ffff7b39342]
  Binary file &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0&quot;, at _PyEval_ImportName+0x113 [0x7ffff7ad9873]
  Binary file &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x47ce [0x7ffff7aca50e]
  Binary file &quot;/nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/lib/libpython3.14.so.1.0&quot;, at +0x2d85cd [0x7ffff7ad85cd]
  &lt;truncated rest of calls&gt;

Extension modules: markupsafe._speedups, google._upb._message, _brotli, yaml._yaml, _cffi_backend (total: 5)
/nix/store/vhpf2r2sn6bpbvajqz1mqj464icvngga-pytest-check-hook/nix-support/setup-hook: line 23:   310 Segmentation fault         (core dumped) /nix/store/bya4ansy58az5133kryqp2cvrxbnz8qy-python3-3.14.10/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>
