From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.ddgs: 9.10.0 -> 9.11.4; primp: re-init at 1.1.3
Date: Tue, 17 Mar 2026 16:27:52 +0000
Message-ID: <496738.c4076293935@nixpkgs.nixlore.dev>
In-Reply-To: <496738@nixpkgs.nixlore.dev>
References: <496738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496738#issuecomment-4076293935
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496738`
Commit: [`09bb8c95c6527bca45e86769320624a0ab71768a`](https://github.com/NixOS/nixpkgs/commit/09bb8c95c6527bca45e86769320624a0ab71768a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/09bb8c95c6527bca45e86769320624a0ab71768a..pull/496738/head))
Merge: [`b7e16a1c8da96bea57e706a9106a05e07ddc280a`](https://github.com/NixOS/nixpkgs/commit/b7e16a1c8da96bea57e706a9106a05e07ddc280a)

Logs: https://github.com/drawbu/nixpkgs-review-gha/actions/runs/23201893627

---
### `x86_64-linux`

  :white_check_mark: 18 packages built:

- open-webui
- open-webui.dist
- python313Packages.ddgs
- python313Packages.ddgs.dist
- python313Packages.primp
- python313Packages.primp.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python314Packages.ddgs
- python314Packages.ddgs.dist
- python314Packages.primp
- python314Packages.primp.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist
- python314Packages.txtai
- python314Packages.txtai.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 12 packages failed to build:

- python313Packages.ddgs
- python313Packages.ddgs.dist
- python313Packages.primp
- python313Packages.primp.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python314Packages.ddgs
- python314Packages.ddgs.dist
- python314Packages.primp
- python314Packages.primp.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist

---

Error logs: `x86_64-darwin`

python313Packages.primp
<pre>  File &quot;/nix/store/2yhb0545mi7qcq70c77pynp6wafhzxjv-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/runner.py&quot;, line 118 in pytest_runtest_protocol
  File &quot;/nix/store/0w8jsinbfvr2p6bxsj2r2l8r6vj1fxsj-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/0w8jsinbfvr2p6bxsj2r2l8r6vj1fxsj-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/0w8jsinbfvr2p6bxsj2r2l8r6vj1fxsj-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/2yhb0545mi7qcq70c77pynp6wafhzxjv-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 396 in pytest_runtestloop
  File &quot;/nix/store/0w8jsinbfvr2p6bxsj2r2l8r6vj1fxsj-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/0w8jsinbfvr2p6bxsj2r2l8r6vj1fxsj-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/0w8jsinbfvr2p6bxsj2r2l8r6vj1fxsj-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/2yhb0545mi7qcq70c77pynp6wafhzxjv-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 372 in _main
  File &quot;/nix/store/2yhb0545mi7qcq70c77pynp6wafhzxjv-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 318 in wrap_session
  File &quot;/nix/store/2yhb0545mi7qcq70c77pynp6wafhzxjv-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 365 in pytest_cmdline_main
  File &quot;/nix/store/0w8jsinbfvr2p6bxsj2r2l8r6vj1fxsj-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/0w8jsinbfvr2p6bxsj2r2l8r6vj1fxsj-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/0w8jsinbfvr2p6bxsj2r2l8r6vj1fxsj-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/2yhb0545mi7qcq70c77pynp6wafhzxjv-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 199 in main
  File &quot;/nix/store/2yhb0545mi7qcq70c77pynp6wafhzxjv-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 223 in console_main
  File &quot;/nix/store/2yhb0545mi7qcq70c77pynp6wafhzxjv-python3.13-pytest-9.0.2/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main
/nix/store/q1kl3wd24392nbhk65ppkycasci4xq2s-pytest-check-hook/nix-support/setup-hook: line 23: 55513 Abort trap: 6              /nix/store/6lx7vd1lf0dsx5prsc915h0ibr1i7mci-python3-3.13.12/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python314Packages.primp
<pre>  Binary file &quot;/nix/store/bwmz0jbvsrjqpq5wc5m23b5xkgy5m45q-python3.14-primp-1.1.3/lib/python3.14/site-packages/primp/primp.abi3.so&quot;, at PyInit_pyo3_async_runtimes+0x3a24f9 [0x10f81f259]
  Binary file &quot;/nix/store/bwmz0jbvsrjqpq5wc5m23b5xkgy5m45q-python3.14-primp-1.1.3/lib/python3.14/site-packages/primp/primp.abi3.so&quot;, at PyInit_pyo3_async_runtimes+0x3a22f2 [0x10f81f052]
  Binary file &quot;/nix/store/bwmz0jbvsrjqpq5wc5m23b5xkgy5m45q-python3.14-primp-1.1.3/lib/python3.14/site-packages/primp/primp.abi3.so&quot;, at PyInit_pyo3_async_runtimes+0x3a2277 [0x10f81efd7]
  Binary file &quot;/nix/store/bwmz0jbvsrjqpq5wc5m23b5xkgy5m45q-python3.14-primp-1.1.3/lib/python3.14/site-packages/primp/primp.abi3.so&quot;, at PyInit_pyo3_async_runtimes+0x3a21ca [0x10f81ef2a]
  Binary file &quot;/nix/store/bwmz0jbvsrjqpq5wc5m23b5xkgy5m45q-python3.14-primp-1.1.3/lib/python3.14/site-packages/primp/primp.abi3.so&quot;, at PyInit_primp+0x2669b7 [0x10f44e577]
  Binary file &quot;/nix/store/bwmz0jbvsrjqpq5wc5m23b5xkgy5m45q-python3.14-primp-1.1.3/lib/python3.14/site-packages/primp/primp.abi3.so&quot;, at PyInit_primp+0xa46c8 [0x10f28c288]
  Binary file &quot;/nix/store/bwmz0jbvsrjqpq5wc5m23b5xkgy5m45q-python3.14-primp-1.1.3/lib/python3.14/site-packages/primp/primp.abi3.so&quot;, at PyInit_primp+0x76718 [0x10f25e2d8]
  Binary file &quot;/nix/store/axbfzmxga1ka88m9fvn960nybc48i9h5-python3-3.14.3/lib/libpython3.14.dylib&quot;, at type_call+0x44 [0x10b7032c4]
  Binary file &quot;/nix/store/axbfzmxga1ka88m9fvn960nybc48i9h5-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyObject_MakeTpCall+0x138 [0x10b656508]
  Binary file &quot;/nix/store/axbfzmxga1ka88m9fvn960nybc48i9h5-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_EvalFrameDefault+0x2635 [0x10b7df5e5]
  Binary file &quot;/nix/store/axbfzmxga1ka88m9fvn960nybc48i9h5-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_Vector+0x335 [0x10b7dcda5]
  Binary file &quot;/nix/store/axbfzmxga1ka88m9fvn960nybc48i9h5-python3-3.14.3/lib/libpython3.14.dylib&quot;, at method_vectorcall+0x184 [0x10b65a924]
  Binary file &quot;/nix/store/axbfzmxga1ka88m9fvn960nybc48i9h5-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_EvalFrameDefault+0x419d [0x10b7e114d]
  Binary file &quot;/nix/store/axbfzmxga1ka88m9fvn960nybc48i9h5-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_Vector+0x335 [0x10b7dcda5]
  Binary file &quot;/nix/store/axbfzmxga1ka88m9fvn960nybc48i9h5-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyObject_VectorcallDictTstate+0xab [0x10b65628b]
  Binary file &quot;/nix/store/axbfzmxga1ka88m9fvn960nybc48i9h5-python3-3.14.3/lib/libpython3.14.dylib&quot;, at slot_tp_call+0x105 [0x10b70b265]
  Binary file &quot;/nix/store/axbfzmxga1ka88m9fvn960nybc48i9h5-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyObject_MakeTpCall+0x138 [0x10b656508]
  Binary file &quot;/nix/store/axbfzmxga1ka88m9fvn960nybc48i9h5-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_EvalFrameDefault+0x4e62 [0x10b7e1e12]
  &lt;truncated rest of calls&gt;
/nix/store/cqa1q3yc3wwh4hx54y4q9aa35pni68jm-pytest-check-hook/nix-support/setup-hook: line 23: 55542 Abort trap: 6              /nix/store/axbfzmxga1ka88m9fvn960nybc48i9h5-python3-3.14.3/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 12 packages failed to build:

- python313Packages.ddgs
- python313Packages.ddgs.dist
- python313Packages.primp
- python313Packages.primp.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python314Packages.ddgs
- python314Packages.ddgs.dist
- python314Packages.primp
- python314Packages.primp.dist
- python314Packages.smolagents
- python314Packages.smolagents.dist

---

Error logs: `aarch64-darwin`

python313Packages.primp
<pre>  File &quot;/nix/store/pk1afl6iqf9mq8rf12rl2kg5jysxjbq1-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/runner.py&quot;, line 118 in pytest_runtest_protocol
  File &quot;/nix/store/wrapc9wiiik1bca8jgv7vi40bccfd65c-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/wrapc9wiiik1bca8jgv7vi40bccfd65c-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/wrapc9wiiik1bca8jgv7vi40bccfd65c-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/pk1afl6iqf9mq8rf12rl2kg5jysxjbq1-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 396 in pytest_runtestloop
  File &quot;/nix/store/wrapc9wiiik1bca8jgv7vi40bccfd65c-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/wrapc9wiiik1bca8jgv7vi40bccfd65c-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/wrapc9wiiik1bca8jgv7vi40bccfd65c-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/pk1afl6iqf9mq8rf12rl2kg5jysxjbq1-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 372 in _main
  File &quot;/nix/store/pk1afl6iqf9mq8rf12rl2kg5jysxjbq1-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 318 in wrap_session
  File &quot;/nix/store/pk1afl6iqf9mq8rf12rl2kg5jysxjbq1-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 365 in pytest_cmdline_main
  File &quot;/nix/store/wrapc9wiiik1bca8jgv7vi40bccfd65c-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/wrapc9wiiik1bca8jgv7vi40bccfd65c-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/wrapc9wiiik1bca8jgv7vi40bccfd65c-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/pk1afl6iqf9mq8rf12rl2kg5jysxjbq1-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 199 in main
  File &quot;/nix/store/pk1afl6iqf9mq8rf12rl2kg5jysxjbq1-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 223 in console_main
  File &quot;/nix/store/pk1afl6iqf9mq8rf12rl2kg5jysxjbq1-python3.13-pytest-9.0.2/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main
/nix/store/6796m32bwafjl2216vq871jfdh63yjdv-pytest-check-hook/nix-support/setup-hook: line 23: 20024 Abort trap: 6              /nix/store/h2y0a3x6hgznqq54rjszbi2x0rdnlgvb-python3-3.13.12/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python314Packages.primp
<pre>  Binary file &quot;/nix/store/rwpz4nd6y4mrfzg0iybzs7p8p200k328-python3.14-primp-1.1.3/lib/python3.14/site-packages/primp/primp.abi3.so&quot;, at PyInit_pyo3_async_runtimes+0x2538a0 [0x105f74048]
  Binary file &quot;/nix/store/rwpz4nd6y4mrfzg0iybzs7p8p200k328-python3.14-primp-1.1.3/lib/python3.14/site-packages/primp/primp.abi3.so&quot;, at PyInit_pyo3_async_runtimes+0x2536a0 [0x105f73e48]
  Binary file &quot;/nix/store/rwpz4nd6y4mrfzg0iybzs7p8p200k328-python3.14-primp-1.1.3/lib/python3.14/site-packages/primp/primp.abi3.so&quot;, at PyInit_pyo3_async_runtimes+0x25361c [0x105f73dc4]
  Binary file &quot;/nix/store/rwpz4nd6y4mrfzg0iybzs7p8p200k328-python3.14-primp-1.1.3/lib/python3.14/site-packages/primp/primp.abi3.so&quot;, at PyInit_pyo3_async_runtimes+0x253564 [0x105f73d0c]
  Binary file &quot;/nix/store/rwpz4nd6y4mrfzg0iybzs7p8p200k328-python3.14-primp-1.1.3/lib/python3.14/site-packages/primp/primp.abi3.so&quot;, at PyInit_primp+0x202188 [0x105cf9488]
  Binary file &quot;/nix/store/rwpz4nd6y4mrfzg0iybzs7p8p200k328-python3.14-primp-1.1.3/lib/python3.14/site-packages/primp/primp.abi3.so&quot;, at PyInit_primp+0x80c10 [0x105b77f10]
  Binary file &quot;/nix/store/rwpz4nd6y4mrfzg0iybzs7p8p200k328-python3.14-primp-1.1.3/lib/python3.14/site-packages/primp/primp.abi3.so&quot;, at PyInit_primp+0x5ce78 [0x105b54178]
  Binary file &quot;/nix/store/gzycj9hwfmvm8qvh41lf8afmcdxnriig-python3-3.14.3/lib/libpython3.14.dylib&quot;, at type_call+0x54 [0x103876ae8]
  Binary file &quot;/nix/store/gzycj9hwfmvm8qvh41lf8afmcdxnriig-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyObject_MakeTpCall+0x168 [0x1037bbd7c]
  Binary file &quot;/nix/store/gzycj9hwfmvm8qvh41lf8afmcdxnriig-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_EvalFrameDefault+0x213c [0x10394e6e0]
  Binary file &quot;/nix/store/gzycj9hwfmvm8qvh41lf8afmcdxnriig-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_Vector+0x2d4 [0x10394c328]
  Binary file &quot;/nix/store/gzycj9hwfmvm8qvh41lf8afmcdxnriig-python3-3.14.3/lib/libpython3.14.dylib&quot;, at method_vectorcall+0x158 [0x1037c0798]
  Binary file &quot;/nix/store/gzycj9hwfmvm8qvh41lf8afmcdxnriig-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_EvalFrameDefault+0x3740 [0x10394fce4]
  Binary file &quot;/nix/store/gzycj9hwfmvm8qvh41lf8afmcdxnriig-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_Vector+0x2d4 [0x10394c328]
  Binary file &quot;/nix/store/gzycj9hwfmvm8qvh41lf8afmcdxnriig-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyObject_VectorcallDictTstate+0xa0 [0x1037bba60]
  Binary file &quot;/nix/store/gzycj9hwfmvm8qvh41lf8afmcdxnriig-python3-3.14.3/lib/libpython3.14.dylib&quot;, at slot_tp_call+0xd8 [0x10387e9cc]
  Binary file &quot;/nix/store/gzycj9hwfmvm8qvh41lf8afmcdxnriig-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyObject_MakeTpCall+0x168 [0x1037bbd7c]
  Binary file &quot;/nix/store/gzycj9hwfmvm8qvh41lf8afmcdxnriig-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_EvalFrameDefault+0x41c0 [0x103950764]
  &lt;truncated rest of calls&gt;
/nix/store/sz47r0b5h0wyansr8nlhqb4l4spp6q9g-pytest-check-hook/nix-support/setup-hook: line 23: 20308 Abort trap: 6              /nix/store/gzycj9hwfmvm8qvh41lf8afmcdxnriig-python3-3.14.3/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>
