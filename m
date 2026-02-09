From: "mana-byte" <mana-byte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.ultralytics: 8.4.9 -> 8.4.13
Date: Mon, 09 Feb 2026 11:02:19 +0000
Message-ID: <488684.c3871044395@nixpkgs.nixlore.dev>
In-Reply-To: <488684@nixpkgs.nixlore.dev>
References: <488684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488684#issuecomment-3871044395
X-GitHub-Login: mana-byte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#488684](https://github.com/NixOS/nixpkgs/pull/488684)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488684`
Commit: [`433b7b1ad280c60e429ccc67206208e3eafc12d6`](https://github.com/NixOS/nixpkgs/commit/433b7b1ad280c60e429ccc67206208e3eafc12d6) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/433b7b1ad280c60e429ccc67206208e3eafc12d6..pull/488684/head))
Merge: [`100c0e5f39738dcfad2d87308b63bbd80f728b76`](https://github.com/NixOS/nixpkgs/commit/100c0e5f39738dcfad2d87308b63bbd80f728b76)

Logs: https://github.com/mana-byte/nixpkgs-review-gha/actions/runs/21821595222

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.ultralytics
- python313Packages.ultralytics.dist
- python314Packages.ultralytics
- python314Packages.ultralytics.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.ultralytics
- python313Packages.ultralytics.dist
- python314Packages.ultralytics
- python314Packages.ultralytics.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.ultralytics
- python313Packages.ultralytics.dist
- python314Packages.ultralytics
- python314Packages.ultralytics.dist

---

Error logs: `x86_64-darwin`

python313Packages.ultralytics
<pre>  File &quot;/nix/store/wvasmzpn5yq042zjmh03wkk5r8kq64pj-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/wvasmzpn5yq042zjmh03wkk5r8kq64pj-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/63j8z0bd3in70x9j533l2i7mmyi10ff9-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 367 in pytest_runtestloop
  File &quot;/nix/store/wvasmzpn5yq042zjmh03wkk5r8kq64pj-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/wvasmzpn5yq042zjmh03wkk5r8kq64pj-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/wvasmzpn5yq042zjmh03wkk5r8kq64pj-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/63j8z0bd3in70x9j533l2i7mmyi10ff9-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 343 in _main
  File &quot;/nix/store/63j8z0bd3in70x9j533l2i7mmyi10ff9-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/63j8z0bd3in70x9j533l2i7mmyi10ff9-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/wvasmzpn5yq042zjmh03wkk5r8kq64pj-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/wvasmzpn5yq042zjmh03wkk5r8kq64pj-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/wvasmzpn5yq042zjmh03wkk5r8kq64pj-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/63j8z0bd3in70x9j533l2i7mmyi10ff9-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/63j8z0bd3in70x9j533l2i7mmyi10ff9-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/63j8z0bd3in70x9j533l2i7mmyi10ff9-python3.13-pytest-8.4.2/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, torch._C, torch._C._dynamo.autograd_compiler, torch._C._dynamo.eval_frame, torch._C._dynamo.guards, torch._C._dynamo.utils, torch._C._fft, torch._C._linalg, torch._C._nested, torch._C._nn, torch._C._sparse, torch._C._special, yaml._yaml, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, PIL._imaging, PIL._imagingft (total: 25)
/nix/store/ial0ri1xc2ycv0bifmj9abxrvhwifzlz-pytest-check-hook/nix-support/setup-hook: line 23: 12101 Segmentation fault: 11     /nix/store/5wy2gaa1kaskq3j63zwl1jw6a0ffllx5-python3-3.13.11/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python314Packages.ultralytics
<pre>  File &quot;/nix/store/rkrlpipv4idy1ipgxr85d5mis42nyd04-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/rkrlpipv4idy1ipgxr85d5mis42nyd04-python3.14-pytest-8.4.2/lib/python3.14/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Current thread&#x27;s C stack trace (most recent call first):
  Binary file &quot;/nix/store/0mnhsagxg8cp6cr9g0fz2dihw469ih8s-python3-3.14.2/lib/libpython3.14.dylib&quot;, at _Py_DumpStack+0x7e [0x10b1c890e]
  Binary file &quot;/nix/store/0mnhsagxg8cp6cr9g0fz2dihw469ih8s-python3-3.14.2/lib/libpython3.14.dylib&quot;, at faulthandler_fatal_error+0x453 [0x10b1e2aa3]
  Binary file &quot;/usr/lib/system/libsystem_platform.dylib&quot;, at _sigtramp+0x1d [0x7ff802e6731d]
  Binary file &#x27;&lt;unknown&gt;&#x27; [0x0]
  Binary file &quot;/nix/store/ypdnnj1ryb57prfl9ssvcxvyrkzjvr3p-python3.14-torch-2.9.1-lib/lib/libomp.dylib&quot;, at _ZN11kmp_flag_64ILb0ELb1EE4waitEP8kmp_infoiPv+0x5f7 [0x12d41e677]
  Binary file &quot;/nix/store/ypdnnj1ryb57prfl9ssvcxvyrkzjvr3p-python3.14-torch-2.9.1-lib/lib/libomp.dylib&quot;, at _ZL27__kmp_hyper_barrier_release12barrier_typeP8kmp_infoiiiPv+0xcd [0x12d418ffd]
  Binary file &quot;/nix/store/ypdnnj1ryb57prfl9ssvcxvyrkzjvr3p-python3.14-torch-2.9.1-lib/lib/libomp.dylib&quot;, at _Z18__kmp_fork_barrierii+0x280 [0x12d41d480]
  Binary file &quot;/nix/store/ypdnnj1ryb57prfl9ssvcxvyrkzjvr3p-python3.14-torch-2.9.1-lib/lib/libomp.dylib&quot;, at __kmp_launch_thread+0x14c [0x12d3f161c]
  Binary file &quot;/nix/store/ypdnnj1ryb57prfl9ssvcxvyrkzjvr3p-python3.14-torch-2.9.1-lib/lib/libomp.dylib&quot;, at _ZL19__kmp_launch_workerPv+0x14d [0x12d4419cd]
  Binary file &quot;/usr/lib/system/libsystem_pthread.dylib&quot;, at _pthread_start+0x73 [0x7ff802e2ee05]
  Binary file &quot;/usr/lib/system/libsystem_pthread.dylib&quot;, at thread_start+0xf [0x7ff802e2a857]

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, torch._C, torch._C._dynamo.autograd_compiler, torch._C._dynamo.eval_frame, torch._C._dynamo.guards, torch._C._dynamo.utils, torch._C._fft, torch._C._linalg, torch._C._nested, torch._C._nn, torch._C._sparse, torch._C._special, yaml._yaml, numpy.random._common, numpy.random.bit_generator, numpy.random._bounded_integers, numpy.random._pcg64, numpy.random._mt19937, numpy.random._generator, numpy.random._philox, numpy.random._sfc64, numpy.random.mtrand, PIL._imaging, PIL._imagingft (total: 25)
/nix/store/lmznla43cfj0dg4h7yzqaih1x7z585zr-pytest-check-hook/nix-support/setup-hook: line 23: 12103 Segmentation fault: 11     /nix/store/0mnhsagxg8cp6cr9g0fz2dihw469ih8s-python3-3.14.2/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.ultralytics
- python313Packages.ultralytics.dist
- python314Packages.ultralytics
- python314Packages.ultralytics.dist
