From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rerun: 0.27.0 -> 0.27.2
Date: Sat, 15 Nov 2025 13:41:52 +0000
Message-ID: <461527.c3536500952@nixpkgs.nixlore.dev>
In-Reply-To: <461527@nixpkgs.nixlore.dev>
References: <461527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461527#issuecomment-3536500952
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 461527`
Commit: `418b860c037e2aae81ce84ab8dbae7ca235b9ee4`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python312Packages.lerobot
- python312Packages.lerobot.dist
- python312Packages.rerun-sdk
- python312Packages.rerun-sdk.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.rerun-sdk
- python313Packages.rerun-sdk.dist

  :white_check_mark: 2 packages built:

- rerun
- rerun.dev

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- python312Packages.lerobot
- python312Packages.lerobot.dist
- python312Packages.rerun-sdk
- python312Packages.rerun-sdk.dist
- python313Packages.lerobot
- python313Packages.lerobot.dist
- python313Packages.rerun-sdk
- python313Packages.rerun-sdk.dist

  :white_check_mark: 2 packages built:

- rerun
- rerun.dev

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- python312Packages.rerun-sdk
- python312Packages.rerun-sdk.dist
- python313Packages.rerun-sdk
- python313Packages.rerun-sdk.dist

  :white_check_mark: 2 packages built:

- rerun
- rerun.dev

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python312Packages.rerun-sdk
- python312Packages.rerun-sdk.dist
- python313Packages.rerun-sdk
- python313Packages.rerun-sdk.dist

  :white_check_mark: 2 packages built:

- rerun
- rerun.dev

---

Error logs: `x86_64-linux`

python312Packages.rerun-sdk
<pre>  File &quot;/nix/store/iydanza9mlp4z28w27zsk71gixb0c2l6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 979 in genitems
  File &quot;/nix/store/iydanza9mlp4z28w27zsk71gixb0c2l6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 813 in perform_collect
  File &quot;/nix/store/iydanza9mlp4z28w27zsk71gixb0c2l6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 353 in pytest_collection
  File &quot;/nix/store/mab8bnvb72jik9nx1fdlvpclrwqhyrig-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/mab8bnvb72jik9nx1fdlvpclrwqhyrig-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/mab8bnvb72jik9nx1fdlvpclrwqhyrig-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/iydanza9mlp4z28w27zsk71gixb0c2l6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 342 in _main
  File &quot;/nix/store/iydanza9mlp4z28w27zsk71gixb0c2l6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/iydanza9mlp4z28w27zsk71gixb0c2l6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/mab8bnvb72jik9nx1fdlvpclrwqhyrig-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/mab8bnvb72jik9nx1fdlvpclrwqhyrig-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/mab8bnvb72jik9nx1fdlvpclrwqhyrig-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/iydanza9mlp4z28w27zsk71gixb0c2l6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/iydanza9mlp4z28w27zsk71gixb0c2l6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/iydanza9mlp4z28w27zsk71gixb0c2l6-python3.12-pytest-8.4.2/lib/python3.12/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, pyarrow.lib, PIL._imaging, torch._C, torch._C._dynamo.autograd_compiler, torch._C._dynamo.eval_frame, torch._C._dynamo.guards, torch._C._dynamo.utils, torch._C._fft, torch._C._linalg, torch._C._nested, torch._C._nn, torch._C._sparse, torch._C._special, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand (total: 24)
/nix/store/3c17amb5ssq1zcpb0lmkr8n2h50i2km9-pytest-check-hook/nix-support/setup-hook: line 23: 11977 Aborted                    (core dumped) /nix/store/mivp9xhnigjrjb0rfvlzhv80abnmp5jm-python3-3.12.12/bin/python3.12 &quot;${flagsArray[@]}&quot;</pre>

python313Packages.rerun-sdk
<pre>  File &quot;/nix/store/gx29m36wxs6vz4qk45m7n5pylpgj690y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 979 in genitems
  File &quot;/nix/store/gx29m36wxs6vz4qk45m7n5pylpgj690y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 813 in perform_collect
  File &quot;/nix/store/gx29m36wxs6vz4qk45m7n5pylpgj690y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 353 in pytest_collection
  File &quot;/nix/store/5bhzpq0n9rfpnxh4ni91cn4rw1wwprvd-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/5bhzpq0n9rfpnxh4ni91cn4rw1wwprvd-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/5bhzpq0n9rfpnxh4ni91cn4rw1wwprvd-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/gx29m36wxs6vz4qk45m7n5pylpgj690y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 342 in _main
  File &quot;/nix/store/gx29m36wxs6vz4qk45m7n5pylpgj690y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/gx29m36wxs6vz4qk45m7n5pylpgj690y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/5bhzpq0n9rfpnxh4ni91cn4rw1wwprvd-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/5bhzpq0n9rfpnxh4ni91cn4rw1wwprvd-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/5bhzpq0n9rfpnxh4ni91cn4rw1wwprvd-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/gx29m36wxs6vz4qk45m7n5pylpgj690y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/gx29m36wxs6vz4qk45m7n5pylpgj690y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/gx29m36wxs6vz4qk45m7n5pylpgj690y-python3.13-pytest-8.4.2/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, pyarrow.lib, PIL._imaging, torch._C, torch._C._dynamo.autograd_compiler, torch._C._dynamo.eval_frame, torch._C._dynamo.guards, torch._C._dynamo.utils, torch._C._fft, torch._C._linalg, torch._C._nested, torch._C._nn, torch._C._sparse, torch._C._special, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand (total: 24)
/nix/store/ab4v2qp7q426zrizz38d4jfx025xifdf-pytest-check-hook/nix-support/setup-hook: line 23: 11977 Aborted                    (core dumped) /nix/store/7gl4khq26h625mpqzkiiqsify3hclar1-python3-3.13.9/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

---

Error logs: `aarch64-linux`

python312Packages.rerun-sdk
<pre>  File &quot;/nix/store/8iwhk9g27sc72n7v2mrhhs1ggrm3dia1-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 979 in genitems
  File &quot;/nix/store/8iwhk9g27sc72n7v2mrhhs1ggrm3dia1-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 813 in perform_collect
  File &quot;/nix/store/8iwhk9g27sc72n7v2mrhhs1ggrm3dia1-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 353 in pytest_collection
  File &quot;/nix/store/ij2fa11impqx17f7d87930ag8q46f5cp-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/ij2fa11impqx17f7d87930ag8q46f5cp-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/ij2fa11impqx17f7d87930ag8q46f5cp-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/8iwhk9g27sc72n7v2mrhhs1ggrm3dia1-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 342 in _main
  File &quot;/nix/store/8iwhk9g27sc72n7v2mrhhs1ggrm3dia1-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/8iwhk9g27sc72n7v2mrhhs1ggrm3dia1-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/ij2fa11impqx17f7d87930ag8q46f5cp-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/ij2fa11impqx17f7d87930ag8q46f5cp-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/ij2fa11impqx17f7d87930ag8q46f5cp-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/8iwhk9g27sc72n7v2mrhhs1ggrm3dia1-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/8iwhk9g27sc72n7v2mrhhs1ggrm3dia1-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/8iwhk9g27sc72n7v2mrhhs1ggrm3dia1-python3.12-pytest-8.4.2/lib/python3.12/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, pyarrow.lib, PIL._imaging, torch._C, torch._C._dynamo.autograd_compiler, torch._C._dynamo.eval_frame, torch._C._dynamo.guards, torch._C._dynamo.utils, torch._C._fft, torch._C._linalg, torch._C._nested, torch._C._nn, torch._C._sparse, torch._C._special, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand (total: 24)
/nix/store/ja0q28ijb6yxnx028xd38ksr5ga4ggly-pytest-check-hook/nix-support/setup-hook: line 23: 11882 Aborted                    (core dumped) /nix/store/fmbmncr09gqzsch95nd97i6lpan4yz2r-python3-3.12.12/bin/python3.12 &quot;${flagsArray[@]}&quot;</pre>

python313Packages.rerun-sdk
<pre>  File &quot;/nix/store/fnrlkhnbr9rh5sbyjnzh5qfs9ysv1wcg-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 979 in genitems
  File &quot;/nix/store/fnrlkhnbr9rh5sbyjnzh5qfs9ysv1wcg-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 813 in perform_collect
  File &quot;/nix/store/fnrlkhnbr9rh5sbyjnzh5qfs9ysv1wcg-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 353 in pytest_collection
  File &quot;/nix/store/8b8ifbz5qb1sjif1xmzlan77km68c4ii-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/8b8ifbz5qb1sjif1xmzlan77km68c4ii-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/8b8ifbz5qb1sjif1xmzlan77km68c4ii-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/fnrlkhnbr9rh5sbyjnzh5qfs9ysv1wcg-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 342 in _main
  File &quot;/nix/store/fnrlkhnbr9rh5sbyjnzh5qfs9ysv1wcg-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/fnrlkhnbr9rh5sbyjnzh5qfs9ysv1wcg-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/8b8ifbz5qb1sjif1xmzlan77km68c4ii-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/8b8ifbz5qb1sjif1xmzlan77km68c4ii-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/8b8ifbz5qb1sjif1xmzlan77km68c4ii-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/fnrlkhnbr9rh5sbyjnzh5qfs9ysv1wcg-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/fnrlkhnbr9rh5sbyjnzh5qfs9ysv1wcg-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/fnrlkhnbr9rh5sbyjnzh5qfs9ysv1wcg-python3.13-pytest-8.4.2/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, pyarrow.lib, PIL._imaging, torch._C, torch._C._dynamo.autograd_compiler, torch._C._dynamo.eval_frame, torch._C._dynamo.guards, torch._C._dynamo.utils, torch._C._fft, torch._C._linalg, torch._C._nested, torch._C._nn, torch._C._sparse, torch._C._special, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand (total: 24)
/nix/store/h6ka4kfxa3z9vdwjwj0ncjfihygghl67-pytest-check-hook/nix-support/setup-hook: line 23: 11882 Aborted                    (core dumped) /nix/store/0g7r3dpgv4ad902bbmv9c4bxxnch6qlk-python3-3.13.9/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>
