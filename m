From: "booxter" <booxter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llama-cpp-python: 0.3.15 -> 0.3.16
Date: Sat, 23 Aug 2025 01:30:25 +0000
Message-ID: <435856.c3216075811@nixpkgs.nixlore.dev>
In-Reply-To: <435856@nixpkgs.nixlore.dev>
References: <435856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435856#issuecomment-3216075811
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 435856`
Commit: `d42a66fa8a1f985f6e4026a6a8fa76ab019d580c`

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python312Packages.llama-cpp-python
- python312Packages.llama-cpp-python.dist
- python312Packages.llm-gguf
- python312Packages.llm-gguf.dist
- python313Packages.llama-cpp-python
- python313Packages.llama-cpp-python.dist
- python313Packages.llm-gguf
- python313Packages.llm-gguf.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python312Packages.llama-cpp-python
- python312Packages.llama-cpp-python.dist
- python312Packages.llm-gguf
- python312Packages.llm-gguf.dist
- python313Packages.llama-cpp-python
- python313Packages.llama-cpp-python.dist
- python313Packages.llm-gguf
- python313Packages.llm-gguf.dist

---
### `x86_64-darwin`

  :x: 8 packages failed to build:

- python312Packages.llama-cpp-python
- python312Packages.llama-cpp-python.dist
- python312Packages.llm-gguf
- python312Packages.llm-gguf.dist
- python313Packages.llama-cpp-python
- python313Packages.llama-cpp-python.dist
- python313Packages.llm-gguf
- python313Packages.llm-gguf.dist

---
### `aarch64-darwin`

  :white_check_mark: 8 packages built:

- python312Packages.llama-cpp-python
- python312Packages.llama-cpp-python.dist
- python312Packages.llm-gguf
- python312Packages.llm-gguf.dist
- python313Packages.llama-cpp-python
- python313Packages.llama-cpp-python.dist
- python313Packages.llm-gguf
- python313Packages.llm-gguf.dist

---

Error logs: `x86_64-darwin`

python312Packages.llama-cpp-python
<pre>  File "/nix/store/glvi12avzklbk92zj0mcf9hc5i58isw7-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/glvi12avzklbk92zj0mcf9hc5i58isw7-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/429kkx45qks6grk4rl8gqws4gsh7cnxm-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 362 in pytest_runtestloop
  File "/nix/store/glvi12avzklbk92zj0mcf9hc5i58isw7-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/glvi12avzklbk92zj0mcf9hc5i58isw7-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/glvi12avzklbk92zj0mcf9hc5i58isw7-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/429kkx45qks6grk4rl8gqws4gsh7cnxm-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 337 in _main
  File "/nix/store/429kkx45qks6grk4rl8gqws4gsh7cnxm-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 283 in wrap_session
  File "/nix/store/429kkx45qks6grk4rl8gqws4gsh7cnxm-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/main.py", line 330 in pytest_cmdline_main
  File "/nix/store/glvi12avzklbk92zj0mcf9hc5i58isw7-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/glvi12avzklbk92zj0mcf9hc5i58isw7-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/glvi12avzklbk92zj0mcf9hc5i58isw7-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/429kkx45qks6grk4rl8gqws4gsh7cnxm-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py", line 175 in main
  File "/nix/store/429kkx45qks6grk4rl8gqws4gsh7cnxm-python3.12-pytest-8.3.5/lib/python3.12/site-packages/_pytest/config/__init__.py", line 201 in console_main
  File "/nix/store/429kkx45qks6grk4rl8gqws4gsh7cnxm-python3.12-pytest-8.3.5/lib/python3.12/site-packages/pytest/__main__.py", line 9 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, scipy._lib._ccallback_c, scipy.special._ufuncs_cxx, scipy.special._ellip_harm_2, scipy.special._special_ufuncs, scipy.special._gufuncs, scipy.special._ufuncs, charset_normalizer.md, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, scipy.special._specfun, scipy.special._comb, scipy.linalg._fblas, scipy.linalg._flapack, scipy.linalg.cython_lapack, scipy.linalg._cythonized_array_utils, scipy.linalg._solve_toeplitz, scipy.linalg._decomp_lu_cython, scipy.linalg._matfuncs_schur_sqrtm, scipy.linalg._matfuncs_expm, scipy.linalg._linalg_pythran, scipy.linalg.cython_blas, scipy.linalg._decomp_update, scipy.sparse._sparsetools, _csparsetools, scipy.sparse._csparsetools, requests.packages.charset_normalizer.md, requests.packages.chardet.md, yaml._yaml, markupsafe._speedups (total: 38)
/nix/store/rafmc6acnni0jgn5y79dn62xjnm24sdx-pytest-check-hook/nix-support/setup-hook: line 23: 16021 Segmentation fault: 11     /nix/store/pfdb4894kx655ivy97y4qibncwd3spqx-python3-3.12.11/bin/python3.12 "${flagsArray[@]}"</pre>

python313Packages.llama-cpp-python
<pre>  File "/nix/store/0py7wgh3z6adyclysz9lrd0393srbkga-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/0py7wgh3z6adyclysz9lrd0393srbkga-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/yg255zhf3pfwrljqmy430804wri7a2b1-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 362 in pytest_runtestloop
  File "/nix/store/0py7wgh3z6adyclysz9lrd0393srbkga-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/0py7wgh3z6adyclysz9lrd0393srbkga-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/0py7wgh3z6adyclysz9lrd0393srbkga-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/yg255zhf3pfwrljqmy430804wri7a2b1-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 337 in _main
  File "/nix/store/yg255zhf3pfwrljqmy430804wri7a2b1-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 283 in wrap_session
  File "/nix/store/yg255zhf3pfwrljqmy430804wri7a2b1-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/main.py", line 330 in pytest_cmdline_main
  File "/nix/store/0py7wgh3z6adyclysz9lrd0393srbkga-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py", line 121 in _multicall
  File "/nix/store/0py7wgh3z6adyclysz9lrd0393srbkga-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py", line 120 in _hookexec
  File "/nix/store/0py7wgh3z6adyclysz9lrd0393srbkga-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py", line 512 in __call__
  File "/nix/store/yg255zhf3pfwrljqmy430804wri7a2b1-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/config/__init__.py", line 175 in main
  File "/nix/store/yg255zhf3pfwrljqmy430804wri7a2b1-python3.13-pytest-8.3.5/lib/python3.13/site-packages/_pytest/config/__init__.py", line 201 in console_main
  File "/nix/store/yg255zhf3pfwrljqmy430804wri7a2b1-python3.13-pytest-8.3.5/lib/python3.13/site-packages/pytest/__main__.py", line 9 in <module>
  File "<frozen runpy>", line 88 in _run_code
  File "<frozen runpy>", line 198 in _run_module_as_main

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, scipy._lib._ccallback_c, scipy.special._ufuncs_cxx, scipy.special._ellip_harm_2, scipy.special._special_ufuncs, scipy.special._gufuncs, scipy.special._ufuncs, charset_normalizer.md, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, scipy.special._specfun, scipy.special._comb, scipy.linalg._fblas, scipy.linalg._flapack, scipy.linalg.cython_lapack, scipy.linalg._cythonized_array_utils, scipy.linalg._solve_toeplitz, scipy.linalg._decomp_lu_cython, scipy.linalg._matfuncs_schur_sqrtm, scipy.linalg._matfuncs_expm, scipy.linalg._linalg_pythran, scipy.linalg.cython_blas, scipy.linalg._decomp_update, scipy.sparse._sparsetools, _csparsetools, scipy.sparse._csparsetools, requests.packages.charset_normalizer.md, requests.packages.chardet.md, yaml._yaml, markupsafe._speedups (total: 38)
/nix/store/0i7y5wjsnzpkqw6hfax69cc7087q7k8l-pytest-check-hook/nix-support/setup-hook: line 23: 16008 Segmentation fault: 11     /nix/store/9zzyv1p496m8b7j8v3y2dqq1xii9anx5-python3-3.13.5/bin/python3.13 "${flagsArray[@]}"</pre>
