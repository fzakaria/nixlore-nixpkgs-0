From: "genga898" <genga898@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mpl-typst: add typst to closure, unbreak
Date: Wed, 03 Sep 2025 20:47:13 +0000
Message-ID: <439897.c3250740973@nixpkgs.nixlore.dev>
In-Reply-To: <439897@nixpkgs.nixlore.dev>
References: <439897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439897#issuecomment-3250740973
X-GitHub-Login: genga898
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439897`
Commit: [`6edb81270431b3ca68583ea1ba39a66e246c0b8a`](https://github.com/NixOS/nixpkgs/commit/6edb81270431b3ca68583ea1ba39a66e246c0b8a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6edb81270431b3ca68583ea1ba39a66e246c0b8a..pull/439897/head))
Merge: [`44e49a5008cf5d32fedde9996a39a0788fb5ce18`](https://github.com/NixOS/nixpkgs/commit/44e49a5008cf5d32fedde9996a39a0788fb5ce18)

Logs: https://github.com/genga898/nixpkgs-review-gha/actions/runs/17445470544

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.mpl-typst
- python312Packages.mpl-typst.dist
- python313Packages.mpl-typst
- python313Packages.mpl-typst.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.mpl-typst
- python312Packages.mpl-typst.dist
- python313Packages.mpl-typst
- python313Packages.mpl-typst.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.mpl-typst
- python312Packages.mpl-typst.dist
- python313Packages.mpl-typst
- python313Packages.mpl-typst.dist

---

Error logs: `x86_64-darwin`

python312Packages.mpl-typst
<pre>  File &quot;/nix/store/jdcqay7d6q000mkk5x3hdhsmybhgz6g6-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/jdcqay7d6q000mkk5x3hdhsmybhgz6g6-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/nc05alv8nnydj0rc2pc7k6y7y03jcvxk-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py&quot;, line 367 in pytest_runtestloop
  File &quot;/nix/store/jdcqay7d6q000mkk5x3hdhsmybhgz6g6-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/jdcqay7d6q000mkk5x3hdhsmybhgz6g6-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/jdcqay7d6q000mkk5x3hdhsmybhgz6g6-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/nc05alv8nnydj0rc2pc7k6y7y03jcvxk-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py&quot;, line 343 in _main
  File &quot;/nix/store/nc05alv8nnydj0rc2pc7k6y7y03jcvxk-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/nc05alv8nnydj0rc2pc7k6y7y03jcvxk-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/jdcqay7d6q000mkk5x3hdhsmybhgz6g6-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/jdcqay7d6q000mkk5x3hdhsmybhgz6g6-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/jdcqay7d6q000mkk5x3hdhsmybhgz6g6-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/nc05alv8nnydj0rc2pc7k6y7y03jcvxk-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/nc05alv8nnydj0rc2pc7k6y7y03jcvxk-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/nc05alv8nnydj0rc2pc7k6y7y03jcvxk-python3.12-pytest-8.4.1/lib/python3.12/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, PIL._imaging, kiwisolver._cext, matplotlib.backends._macosx (total: 5)
/nix/store/2sqa254mjxm7i2lpb0c945vc6xlg0r2p-pytest-check-hook/nix-support/setup-hook: line 23:  8930 Segmentation fault: 11     /nix/store/xb3siyaqnb0icxdjrh6frh9r8xa0wr7g-python3-3.12.11/bin/python3.12 &quot;${flagsArray[@]}&quot;</pre>

python313Packages.mpl-typst
<pre>  File &quot;/nix/store/ynfdybznd8w0h5kvqilmj0fv821mq4sq-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/ynfdybznd8w0h5kvqilmj0fv821mq4sq-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/4li3hfhl4bk4005dmbfilvg4z9n84zzi-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py&quot;, line 367 in pytest_runtestloop
  File &quot;/nix/store/ynfdybznd8w0h5kvqilmj0fv821mq4sq-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/ynfdybznd8w0h5kvqilmj0fv821mq4sq-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/ynfdybznd8w0h5kvqilmj0fv821mq4sq-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/4li3hfhl4bk4005dmbfilvg4z9n84zzi-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py&quot;, line 343 in _main
  File &quot;/nix/store/4li3hfhl4bk4005dmbfilvg4z9n84zzi-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/4li3hfhl4bk4005dmbfilvg4z9n84zzi-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/ynfdybznd8w0h5kvqilmj0fv821mq4sq-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/ynfdybznd8w0h5kvqilmj0fv821mq4sq-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/ynfdybznd8w0h5kvqilmj0fv821mq4sq-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/4li3hfhl4bk4005dmbfilvg4z9n84zzi-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/4li3hfhl4bk4005dmbfilvg4z9n84zzi-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/4li3hfhl4bk4005dmbfilvg4z9n84zzi-python3.13-pytest-8.4.1/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, PIL._imaging, kiwisolver._cext, matplotlib.backends._macosx (total: 5)
/nix/store/p4bmhhd41hp01x5b4g8kv78c90lcpmf9-pytest-check-hook/nix-support/setup-hook: line 23:  8926 Segmentation fault: 11     /nix/store/gkspnzkgarw4qvbl4670p3jcbgg6psrg-python3-3.13.6/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.mpl-typst
- python312Packages.mpl-typst.dist
- python313Packages.mpl-typst
- python313Packages.mpl-typst.dist

---

Error logs: `aarch64-darwin`

python312Packages.mpl-typst
<pre>  File &quot;/nix/store/sbkiqvfmvq5h90mn2jpgql8g3zsiz2rb-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/sbkiqvfmvq5h90mn2jpgql8g3zsiz2rb-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/5imkz6mw3936s8wawn71i1iinq4zxh4l-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py&quot;, line 367 in pytest_runtestloop
  File &quot;/nix/store/sbkiqvfmvq5h90mn2jpgql8g3zsiz2rb-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/sbkiqvfmvq5h90mn2jpgql8g3zsiz2rb-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/sbkiqvfmvq5h90mn2jpgql8g3zsiz2rb-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/5imkz6mw3936s8wawn71i1iinq4zxh4l-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py&quot;, line 343 in _main
  File &quot;/nix/store/5imkz6mw3936s8wawn71i1iinq4zxh4l-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/5imkz6mw3936s8wawn71i1iinq4zxh4l-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/sbkiqvfmvq5h90mn2jpgql8g3zsiz2rb-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/sbkiqvfmvq5h90mn2jpgql8g3zsiz2rb-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/sbkiqvfmvq5h90mn2jpgql8g3zsiz2rb-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/5imkz6mw3936s8wawn71i1iinq4zxh4l-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/5imkz6mw3936s8wawn71i1iinq4zxh4l-python3.12-pytest-8.4.1/lib/python3.12/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/5imkz6mw3936s8wawn71i1iinq4zxh4l-python3.12-pytest-8.4.1/lib/python3.12/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, PIL._imaging, kiwisolver._cext, matplotlib.backends._macosx (total: 5)
/nix/store/pirbgc173l51ckzp6wn5nbhs55hrfnhd-pytest-check-hook/nix-support/setup-hook: line 23:  6614 Abort trap: 6              /nix/store/msrmjs47wva2hk6bvqzh4b40rd5n0sqx-python3-3.12.11/bin/python3.12 &quot;${flagsArray[@]}&quot;</pre>

python313Packages.mpl-typst
<pre>  File &quot;/nix/store/hfgjyn99ny71sqbag16lyiw1qn489fkz-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/hfgjyn99ny71sqbag16lyiw1qn489fkz-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/vps9w9l13yg2nab5d1mi5a819zbn15xn-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py&quot;, line 367 in pytest_runtestloop
  File &quot;/nix/store/hfgjyn99ny71sqbag16lyiw1qn489fkz-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/hfgjyn99ny71sqbag16lyiw1qn489fkz-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/hfgjyn99ny71sqbag16lyiw1qn489fkz-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/vps9w9l13yg2nab5d1mi5a819zbn15xn-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py&quot;, line 343 in _main
  File &quot;/nix/store/vps9w9l13yg2nab5d1mi5a819zbn15xn-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/vps9w9l13yg2nab5d1mi5a819zbn15xn-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/hfgjyn99ny71sqbag16lyiw1qn489fkz-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/hfgjyn99ny71sqbag16lyiw1qn489fkz-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/hfgjyn99ny71sqbag16lyiw1qn489fkz-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/vps9w9l13yg2nab5d1mi5a819zbn15xn-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/vps9w9l13yg2nab5d1mi5a819zbn15xn-python3.13-pytest-8.4.1/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/vps9w9l13yg2nab5d1mi5a819zbn15xn-python3.13-pytest-8.4.1/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg, PIL._imaging, kiwisolver._cext, matplotlib.backends._macosx (total: 5)
/nix/store/qdrglwjx34v2bi7dk5axc6rqa7qp65c6-pytest-check-hook/nix-support/setup-hook: line 23:  6613 Abort trap: 6              /nix/store/9px7zzsfnlmj61yy2fpl6z14w93j05is-python3-3.13.6/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>
