From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lexbor: 2.6.0-unstable-2025-11-24 -> 2.7.0; python3Packages.selectolax: 0.4.6 -> 0.4.7
Date: Sun, 29 Mar 2026 18:22:04 +0000
Message-ID: <504769.c4150781423@nixpkgs.nixlore.dev>
In-Reply-To: <504769@nixpkgs.nixlore.dev>
References: <504769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504769#issuecomment-4150781423
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 504769`
Commit: [`3c10e04ada8edca34a2da13f49dc96ffbf05aa90`](https://github.com/NixOS/nixpkgs/commit/3c10e04ada8edca34a2da13f49dc96ffbf05aa90) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3c10e04ada8edca34a2da13f49dc96ffbf05aa90..pull/504769/head))
Merge: [`6f216383a569d16a497f7b595059c07bb4983f29`](https://github.com/NixOS/nixpkgs/commit/6f216383a569d16a497f7b595059c07bb4983f29)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/23715714780

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python313Packages.mkdocs-glightbox
- python313Packages.mkdocs-glightbox.dist
- python313Packages.selectolax
- python313Packages.selectolax.dist
- python314Packages.mkdocs-glightbox
- python314Packages.mkdocs-glightbox.dist
- python314Packages.selectolax
- python314Packages.selectolax.dist

  :white_check_mark: 1 package built:

- lexbor

---

Error logs: `x86_64-linux`

python313Packages.selectolax
<pre>  File &quot;/nix/store/w67fc884skb60km8dqvh7pvlggs9vbg4-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/w67fc884skb60km8dqvh7pvlggs9vbg4-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 396 in pytest_runtestloop
  File &quot;/nix/store/w67fc884skb60km8dqvh7pvlggs9vbg4-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/w67fc884skb60km8dqvh7pvlggs9vbg4-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/w67fc884skb60km8dqvh7pvlggs9vbg4-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 372 in _main
  File &quot;/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 318 in wrap_session
  File &quot;/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 365 in pytest_cmdline_main
  File &quot;/nix/store/w67fc884skb60km8dqvh7pvlggs9vbg4-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/w67fc884skb60km8dqvh7pvlggs9vbg4-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/w67fc884skb60km8dqvh7pvlggs9vbg4-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 199 in main
  File &quot;/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 223 in console_main
  File &quot;/nix/store/0wnscii4625qqnngfh93mw44lxq5w5b2-python3.13-pytest-9.0.2/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: selectolax.lexbor, selectolax.parser (total: 2)
/nix/store/qr4qy0spvcbhlry2l0yh6d4b4492amrx-pytest-check-hook/nix-support/setup-hook: line 23:   309 Segmentation fault         (core dumped) /nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python314Packages.selectolax
<pre>  Binary file &quot;/nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x5af1 [0x7ffff7aab8b1]
  Binary file &quot;/nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at +0x2b7ea7 [0x7ffff7ab7ea7]
  Binary file &quot;/nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at +0x10b0de [0x7ffff790b0de]
  Binary file &quot;/nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at +0x1ea747 [0x7ffff79ea747]
  Binary file &quot;/nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at _PyObject_MakeTpCall+0xcb [0x7ffff7908afb]
  Binary file &quot;/nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x7163 [0x7ffff7aacf23]
  Binary file &quot;/nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at +0x2b7ea7 [0x7ffff7ab7ea7]
  Binary file &quot;/nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at +0x10b0de [0x7ffff790b0de]
  Binary file &quot;/nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at +0x1ea747 [0x7ffff79ea747]
  Binary file &quot;/nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at +0x10b5d5 [0x7ffff790b5d5]
  Binary file &quot;/nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x7881 [0x7ffff7aad641]
  Binary file &quot;/nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at +0x2b7ea7 [0x7ffff7ab7ea7]
  Binary file &quot;/nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at +0x10b0de [0x7ffff790b0de]
  Binary file &quot;/nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at +0x1ea747 [0x7ffff79ea747]
  Binary file &quot;/nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at _PyObject_MakeTpCall+0xcb [0x7ffff7908afb]
  Binary file &quot;/nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x7163 [0x7ffff7aacf23]
  &lt;truncated rest of calls&gt;

Extension modules: selectolax.lexbor, selectolax.parser (total: 2)
/nix/store/c07ils6pi5i7sq018adzwsz1jfl6ipky-pytest-check-hook/nix-support/setup-hook: line 23:   313 Segmentation fault         (core dumped) /nix/store/qr0wqh2damb6asnyz4jkx61id5yg3qh2-python3-3.14.3/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- python313Packages.mkdocs-glightbox
- python313Packages.mkdocs-glightbox.dist
- python313Packages.selectolax
- python313Packages.selectolax.dist
- python314Packages.mkdocs-glightbox
- python314Packages.mkdocs-glightbox.dist
- python314Packages.selectolax
- python314Packages.selectolax.dist

  :white_check_mark: 1 package built:

- lexbor

---

Error logs: `aarch64-linux`

python313Packages.selectolax
<pre>  File &quot;/nix/store/bb7n2qz8dv5dyx7z7b1djg4s845iz154-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/bb7n2qz8dv5dyx7z7b1djg4s845iz154-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/wfqvyiddshyd4776imk2qa3yfaswbx1y-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 396 in pytest_runtestloop
  File &quot;/nix/store/bb7n2qz8dv5dyx7z7b1djg4s845iz154-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/bb7n2qz8dv5dyx7z7b1djg4s845iz154-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/bb7n2qz8dv5dyx7z7b1djg4s845iz154-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/wfqvyiddshyd4776imk2qa3yfaswbx1y-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 372 in _main
  File &quot;/nix/store/wfqvyiddshyd4776imk2qa3yfaswbx1y-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 318 in wrap_session
  File &quot;/nix/store/wfqvyiddshyd4776imk2qa3yfaswbx1y-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 365 in pytest_cmdline_main
  File &quot;/nix/store/bb7n2qz8dv5dyx7z7b1djg4s845iz154-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/bb7n2qz8dv5dyx7z7b1djg4s845iz154-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/bb7n2qz8dv5dyx7z7b1djg4s845iz154-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/wfqvyiddshyd4776imk2qa3yfaswbx1y-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 199 in main
  File &quot;/nix/store/wfqvyiddshyd4776imk2qa3yfaswbx1y-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 223 in console_main
  File &quot;/nix/store/wfqvyiddshyd4776imk2qa3yfaswbx1y-python3.13-pytest-9.0.2/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: selectolax.lexbor, selectolax.parser (total: 2)
/nix/store/8xcj52b6w93mlfnq6yd27yiqar0kmqhx-pytest-check-hook/nix-support/setup-hook: line 23:   309 Segmentation fault         (core dumped) /nix/store/nnz5k19wbai97d7y2x11qaq6dgxzhq4w-python3-3.13.12/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python314Packages.selectolax
<pre>  Binary file &quot;/nix/store/s33vdxkahhrdbyrqyw8yn71kzr44l6a0-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x53c8 [0xfffff7b145a8]
  Binary file &quot;/nix/store/s33vdxkahhrdbyrqyw8yn71kzr44l6a0-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at +0x2e04ec [0xfffff7b204ec]
  Binary file &quot;/nix/store/s33vdxkahhrdbyrqyw8yn71kzr44l6a0-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at +0x10df08 [0xfffff794df08]
  Binary file &quot;/nix/store/s33vdxkahhrdbyrqyw8yn71kzr44l6a0-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at +0x2025c0 [0xfffff7a425c0]
  Binary file &quot;/nix/store/s33vdxkahhrdbyrqyw8yn71kzr44l6a0-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at _PyObject_MakeTpCall+0xb8 [0xfffff794b6b8]
  Binary file &quot;/nix/store/s33vdxkahhrdbyrqyw8yn71kzr44l6a0-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x630c [0xfffff7b154ec]
  Binary file &quot;/nix/store/s33vdxkahhrdbyrqyw8yn71kzr44l6a0-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at +0x2e04ec [0xfffff7b204ec]
  Binary file &quot;/nix/store/s33vdxkahhrdbyrqyw8yn71kzr44l6a0-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at +0x10df08 [0xfffff794df08]
  Binary file &quot;/nix/store/s33vdxkahhrdbyrqyw8yn71kzr44l6a0-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at +0x2025c0 [0xfffff7a425c0]
  Binary file &quot;/nix/store/s33vdxkahhrdbyrqyw8yn71kzr44l6a0-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at +0x10e4e8 [0xfffff794e4e8]
  Binary file &quot;/nix/store/s33vdxkahhrdbyrqyw8yn71kzr44l6a0-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x6820 [0xfffff7b15a00]
  Binary file &quot;/nix/store/s33vdxkahhrdbyrqyw8yn71kzr44l6a0-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at +0x2e04ec [0xfffff7b204ec]
  Binary file &quot;/nix/store/s33vdxkahhrdbyrqyw8yn71kzr44l6a0-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at +0x10df08 [0xfffff794df08]
  Binary file &quot;/nix/store/s33vdxkahhrdbyrqyw8yn71kzr44l6a0-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at +0x2025c0 [0xfffff7a425c0]
  Binary file &quot;/nix/store/s33vdxkahhrdbyrqyw8yn71kzr44l6a0-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at _PyObject_MakeTpCall+0xb8 [0xfffff794b6b8]
  Binary file &quot;/nix/store/s33vdxkahhrdbyrqyw8yn71kzr44l6a0-python3-3.14.3/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x630c [0xfffff7b154ec]
  &lt;truncated rest of calls&gt;

Extension modules: selectolax.lexbor, selectolax.parser (total: 2)
/nix/store/qd90xr4b46iz8gvg99vssly0ij6fq72y-pytest-check-hook/nix-support/setup-hook: line 23:   313 Segmentation fault         (core dumped) /nix/store/s33vdxkahhrdbyrqyw8yn71kzr44l6a0-python3-3.14.3/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python313Packages.mkdocs-glightbox
- python313Packages.mkdocs-glightbox.dist
- python313Packages.selectolax
- python313Packages.selectolax.dist
- python314Packages.mkdocs-glightbox
- python314Packages.mkdocs-glightbox.dist
- python314Packages.selectolax
- python314Packages.selectolax.dist

  :white_check_mark: 1 package built:

- lexbor

---

Error logs: `x86_64-darwin`

python313Packages.selectolax
<pre>  File &quot;/nix/store/pgivrqq17vp7psinzvd37mn3c3xpsn4p-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/pgivrqq17vp7psinzvd37mn3c3xpsn4p-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/zgssf2rq8g0dbqj1lfyfs87l6ipfjyl4-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 396 in pytest_runtestloop
  File &quot;/nix/store/pgivrqq17vp7psinzvd37mn3c3xpsn4p-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/pgivrqq17vp7psinzvd37mn3c3xpsn4p-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/pgivrqq17vp7psinzvd37mn3c3xpsn4p-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/zgssf2rq8g0dbqj1lfyfs87l6ipfjyl4-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 372 in _main
  File &quot;/nix/store/zgssf2rq8g0dbqj1lfyfs87l6ipfjyl4-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 318 in wrap_session
  File &quot;/nix/store/zgssf2rq8g0dbqj1lfyfs87l6ipfjyl4-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 365 in pytest_cmdline_main
  File &quot;/nix/store/pgivrqq17vp7psinzvd37mn3c3xpsn4p-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/pgivrqq17vp7psinzvd37mn3c3xpsn4p-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/pgivrqq17vp7psinzvd37mn3c3xpsn4p-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/zgssf2rq8g0dbqj1lfyfs87l6ipfjyl4-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 199 in main
  File &quot;/nix/store/zgssf2rq8g0dbqj1lfyfs87l6ipfjyl4-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 223 in console_main
  File &quot;/nix/store/zgssf2rq8g0dbqj1lfyfs87l6ipfjyl4-python3.13-pytest-9.0.2/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: selectolax.lexbor, selectolax.parser (total: 2)
/nix/store/wg80an66vcfxn1lqi98lpaywnawdci9c-pytest-check-hook/nix-support/setup-hook: line 23: 14122 Segmentation fault: 11     /nix/store/qcpx0pjlgkigibqijdy1wsy2kmc8shd2-python3-3.13.12/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python314Packages.selectolax
<pre>  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_Vector+0x335 [0x10958bda5]
  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyObject_VectorcallDictTstate+0xab [0x10940528b]
  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at slot_tp_call+0x105 [0x1094ba265]
  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyObject_MakeTpCall+0x138 [0x109405508]
  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_EvalFrameDefault+0x55c8 [0x109591578]
  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_Vector+0x335 [0x10958bda5]
  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyObject_VectorcallDictTstate+0xab [0x10940528b]
  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at slot_tp_call+0x105 [0x1094ba265]
  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyObject_Call+0xb5 [0x109406025]
  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_EvalFrameDefault+0x419d [0x10959014d]
  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_Vector+0x335 [0x10958bda5]
  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyObject_VectorcallDictTstate+0xab [0x10940528b]
  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at slot_tp_call+0x105 [0x1094ba265]
  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyObject_MakeTpCall+0x138 [0x109405508]
  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_EvalFrameDefault+0x55c8 [0x109591578]
  Binary file &quot;/nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_Vector+0x335 [0x10958bda5]
  &lt;truncated rest of calls&gt;

Extension modules: selectolax.lexbor, selectolax.parser (total: 2)
/nix/store/nwa69h1df7bxm2wd3c5zdxgsr6b2n7sq-pytest-check-hook/nix-support/setup-hook: line 23: 14121 Segmentation fault: 11     /nix/store/vinh1kffaxdk2x5s2fqx3x56x4hgcpwr-python3-3.14.3/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python313Packages.mkdocs-glightbox
- python313Packages.mkdocs-glightbox.dist
- python313Packages.selectolax
- python313Packages.selectolax.dist
- python314Packages.mkdocs-glightbox
- python314Packages.mkdocs-glightbox.dist
- python314Packages.selectolax
- python314Packages.selectolax.dist

  :white_check_mark: 1 package built:

- lexbor

---

Error logs: `aarch64-darwin`

python313Packages.selectolax
<pre>  File &quot;/nix/store/xsd4b4zz9cqp44s0xzh0410wd20b388h-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/xsd4b4zz9cqp44s0xzh0410wd20b388h-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 396 in pytest_runtestloop
  File &quot;/nix/store/xsd4b4zz9cqp44s0xzh0410wd20b388h-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/xsd4b4zz9cqp44s0xzh0410wd20b388h-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/xsd4b4zz9cqp44s0xzh0410wd20b388h-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 372 in _main
  File &quot;/nix/store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 318 in wrap_session
  File &quot;/nix/store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 365 in pytest_cmdline_main
  File &quot;/nix/store/xsd4b4zz9cqp44s0xzh0410wd20b388h-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/xsd4b4zz9cqp44s0xzh0410wd20b388h-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/xsd4b4zz9cqp44s0xzh0410wd20b388h-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 199 in main
  File &quot;/nix/store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 223 in console_main
  File &quot;/nix/store/0xm2ndxjgabk4h0j78xix5grswigdk0q-python3.13-pytest-9.0.2/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: selectolax.lexbor, selectolax.parser (total: 2)
/nix/store/hq4mfaanf62gjmsxys44jcsd79v8905a-pytest-check-hook/nix-support/setup-hook: line 23:  8569 Segmentation fault: 11     /nix/store/qabiwfbf61gaky68k0klvyjvd8zavmxb-python3-3.13.12/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python314Packages.selectolax
<pre>  Binary file &quot;/nix/store/dfkim8vahgdqhk1lrxz1j4mcighlrk99-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_Vector+0x2d4 [0x1034a8328]
  Binary file &quot;/nix/store/dfkim8vahgdqhk1lrxz1j4mcighlrk99-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyObject_VectorcallDictTstate+0xa0 [0x103317a60]
  Binary file &quot;/nix/store/dfkim8vahgdqhk1lrxz1j4mcighlrk99-python3-3.14.3/lib/libpython3.14.dylib&quot;, at slot_tp_call+0xd8 [0x1033da9cc]
  Binary file &quot;/nix/store/dfkim8vahgdqhk1lrxz1j4mcighlrk99-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyObject_MakeTpCall+0x168 [0x103317d7c]
  Binary file &quot;/nix/store/dfkim8vahgdqhk1lrxz1j4mcighlrk99-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_EvalFrameDefault+0x4814 [0x1034acdb8]
  Binary file &quot;/nix/store/dfkim8vahgdqhk1lrxz1j4mcighlrk99-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_Vector+0x2d4 [0x1034a8328]
  Binary file &quot;/nix/store/dfkim8vahgdqhk1lrxz1j4mcighlrk99-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyObject_VectorcallDictTstate+0xa0 [0x103317a60]
  Binary file &quot;/nix/store/dfkim8vahgdqhk1lrxz1j4mcighlrk99-python3-3.14.3/lib/libpython3.14.dylib&quot;, at slot_tp_call+0xd8 [0x1033da9cc]
  Binary file &quot;/nix/store/dfkim8vahgdqhk1lrxz1j4mcighlrk99-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyObject_Call+0xc0 [0x103318b18]
  Binary file &quot;/nix/store/dfkim8vahgdqhk1lrxz1j4mcighlrk99-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_EvalFrameDefault+0x3740 [0x1034abce4]
  Binary file &quot;/nix/store/dfkim8vahgdqhk1lrxz1j4mcighlrk99-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_Vector+0x2d4 [0x1034a8328]
  Binary file &quot;/nix/store/dfkim8vahgdqhk1lrxz1j4mcighlrk99-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyObject_VectorcallDictTstate+0xa0 [0x103317a60]
  Binary file &quot;/nix/store/dfkim8vahgdqhk1lrxz1j4mcighlrk99-python3-3.14.3/lib/libpython3.14.dylib&quot;, at slot_tp_call+0xd8 [0x1033da9cc]
  Binary file &quot;/nix/store/dfkim8vahgdqhk1lrxz1j4mcighlrk99-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyObject_MakeTpCall+0x168 [0x103317d7c]
  Binary file &quot;/nix/store/dfkim8vahgdqhk1lrxz1j4mcighlrk99-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_EvalFrameDefault+0x4814 [0x1034acdb8]
  Binary file &quot;/nix/store/dfkim8vahgdqhk1lrxz1j4mcighlrk99-python3-3.14.3/lib/libpython3.14.dylib&quot;, at _PyEval_Vector+0x2d4 [0x1034a8328]
  &lt;truncated rest of calls&gt;

Extension modules: selectolax.lexbor, selectolax.parser (total: 2)
/nix/store/2076k85sq2lszg035hpsiaxvfl6rwdj4-pytest-check-hook/nix-support/setup-hook: line 23:  8577 Segmentation fault: 11     /nix/store/dfkim8vahgdqhk1lrxz1j4mcighlrk99-python3-3.14.3/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>
