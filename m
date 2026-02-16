From: "corngood-bot" <corngood-bot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clr-loader: 0.2.7 -> 0.2.10 + it and pythonnet to use .NET SDK 10
Date: Mon, 16 Feb 2026 17:06:43 +0000
Message-ID: <486605.c3909604858@nixpkgs.nixlore.dev>
In-Reply-To: <486605@nixpkgs.nixlore.dev>
References: <486605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486605#issuecomment-3909604858
X-GitHub-Login: corngood-bot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 486605`
Commit: [`a3caaa29e8bee029d592faa1abf598fdb3ddb06a`](https://github.com/NixOS/nixpkgs/commit/a3caaa29e8bee029d592faa1abf598fdb3ddb06a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a3caaa29e8bee029d592faa1abf598fdb3ddb06a..pull/486605/head))
Merge: [`102d44c3bd50ef5c231a665842318eafa19628fc`](https://github.com/NixOS/nixpkgs/commit/102d44c3bd50ef5c231a665842318eafa19628fc)

Logs: https://github.com/corngood/nixpkgs-review-gha/actions/runs/22071313758

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python314Packages.pythonnet
- python314Packages.pythonnet.dist

  :white_check_mark: 6 packages built:

- python313Packages.clr-loader
- python313Packages.clr-loader.dist
- python313Packages.pythonnet
- python313Packages.pythonnet.dist
- python314Packages.clr-loader
- python314Packages.clr-loader.dist

---

Error logs: `x86_64-linux`

python314Packages.pythonnet
<pre>INTERNALERROR&gt;   File &quot;/nix/store/f09fr39v4dzh7dl7q1jd6lxawkcqhb05-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/config/__init__.py&quot;, line 1119, in _do_configure
INTERNALERROR&gt;     self.hook.pytest_configure.call_historic(kwargs=dict(config=self))
INTERNALERROR&gt;     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_hooks.py&quot;, line 534, in call_historic
INTERNALERROR&gt;     res = self._hookexec(self.name, self._hookimpls.copy(), kwargs, False)
INTERNALERROR&gt;   File &quot;/nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_manager.py&quot;, line 120, in _hookexec
INTERNALERROR&gt;     return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
INTERNALERROR&gt;            ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py&quot;, line 167, in _multicall
INTERNALERROR&gt;     raise exception
INTERNALERROR&gt;   File &quot;/nix/store/561h2klwr8l1k67pfbafqi8by5a61dm5-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py&quot;, line 121, in _multicall
INTERNALERROR&gt;     res = hook_impl.function(*args)
INTERNALERROR&gt;   File &quot;/build/source/tests/conftest.py&quot;, line 87, in pytest_configure
INTERNALERROR&gt;     import clr
INTERNALERROR&gt;   File &quot;/build/source/clr.py&quot;, line 6, in &lt;module&gt;
INTERNALERROR&gt;     load()
INTERNALERROR&gt;     ~~~~^^
INTERNALERROR&gt;   File &quot;/build/source/pythonnet/__init__.py&quot;, line 146, in load
INTERNALERROR&gt;     raise RuntimeError(&quot;Failed to initialize Python.Runtime.dll&quot;)
INTERNALERROR&gt; RuntimeError: Failed to initialize Python.Runtime.dll</pre>

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python313Packages.clr-loader
- python313Packages.clr-loader.dist
- python314Packages.clr-loader
- python314Packages.clr-loader.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python314Packages.pythonnet
- python314Packages.pythonnet.dist

  :white_check_mark: 6 packages built:

- python313Packages.clr-loader
- python313Packages.clr-loader.dist
- python313Packages.pythonnet
- python313Packages.pythonnet.dist
- python314Packages.clr-loader
- python314Packages.clr-loader.dist

---

Error logs: `x86_64-darwin`

python314Packages.pythonnet
<pre>INTERNALERROR&gt;   File &quot;/nix/store/rkrlpipv4idy1ipgxr85d5mis42nyd04-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/config/__init__.py&quot;, line 1119, in _do_configure
INTERNALERROR&gt;     self.hook.pytest_configure.call_historic(kwargs=dict(config=self))
INTERNALERROR&gt;     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/2fyz60n7m336zg2j4avc0nd5qjrkl9xg-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_hooks.py&quot;, line 534, in call_historic
INTERNALERROR&gt;     res = self._hookexec(self.name, self._hookimpls.copy(), kwargs, False)
INTERNALERROR&gt;   File &quot;/nix/store/2fyz60n7m336zg2j4avc0nd5qjrkl9xg-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_manager.py&quot;, line 120, in _hookexec
INTERNALERROR&gt;     return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
INTERNALERROR&gt;            ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/2fyz60n7m336zg2j4avc0nd5qjrkl9xg-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py&quot;, line 167, in _multicall
INTERNALERROR&gt;     raise exception
INTERNALERROR&gt;   File &quot;/nix/store/2fyz60n7m336zg2j4avc0nd5qjrkl9xg-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py&quot;, line 121, in _multicall
INTERNALERROR&gt;     res = hook_impl.function(*args)
INTERNALERROR&gt;   File &quot;/nix/build/nix-3971-2178877743/source/tests/conftest.py&quot;, line 87, in pytest_configure
INTERNALERROR&gt;     import clr
INTERNALERROR&gt;   File &quot;/nix/build/nix-3971-2178877743/source/clr.py&quot;, line 6, in &lt;module&gt;
INTERNALERROR&gt;     load()
INTERNALERROR&gt;     ~~~~^^
INTERNALERROR&gt;   File &quot;/nix/build/nix-3971-2178877743/source/pythonnet/__init__.py&quot;, line 146, in load
INTERNALERROR&gt;     raise RuntimeError(&quot;Failed to initialize Python.Runtime.dll&quot;)
INTERNALERROR&gt; RuntimeError: Failed to initialize Python.Runtime.dll</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python314Packages.pythonnet
- python314Packages.pythonnet.dist

  :white_check_mark: 6 packages built:

- python313Packages.clr-loader
- python313Packages.clr-loader.dist
- python313Packages.pythonnet
- python313Packages.pythonnet.dist
- python314Packages.clr-loader
- python314Packages.clr-loader.dist

---

Error logs: `aarch64-darwin`

python314Packages.pythonnet
<pre>INTERNALERROR&gt;   File &quot;/nix/store/llvg51whcixrnj59i1by6dig8dgp3wnh-python3.14-pytest-8.4.2/lib/python3.14/site-packages/_pytest/config/__init__.py&quot;, line 1119, in _do_configure
INTERNALERROR&gt;     self.hook.pytest_configure.call_historic(kwargs=dict(config=self))
INTERNALERROR&gt;     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/94kkpgs0kfzj8lznc46r0914mmwividn-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_hooks.py&quot;, line 534, in call_historic
INTERNALERROR&gt;     res = self._hookexec(self.name, self._hookimpls.copy(), kwargs, False)
INTERNALERROR&gt;   File &quot;/nix/store/94kkpgs0kfzj8lznc46r0914mmwividn-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_manager.py&quot;, line 120, in _hookexec
INTERNALERROR&gt;     return self._inner_hookexec(hook_name, methods, kwargs, firstresult)
INTERNALERROR&gt;            ~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
INTERNALERROR&gt;   File &quot;/nix/store/94kkpgs0kfzj8lznc46r0914mmwividn-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py&quot;, line 167, in _multicall
INTERNALERROR&gt;     raise exception
INTERNALERROR&gt;   File &quot;/nix/store/94kkpgs0kfzj8lznc46r0914mmwividn-python3.14-pluggy-1.6.0/lib/python3.14/site-packages/pluggy/_callers.py&quot;, line 121, in _multicall
INTERNALERROR&gt;     res = hook_impl.function(*args)
INTERNALERROR&gt;   File &quot;/nix/build/nix-4335-3973892237/source/tests/conftest.py&quot;, line 87, in pytest_configure
INTERNALERROR&gt;     import clr
INTERNALERROR&gt;   File &quot;/nix/build/nix-4335-3973892237/source/clr.py&quot;, line 6, in &lt;module&gt;
INTERNALERROR&gt;     load()
INTERNALERROR&gt;     ~~~~^^
INTERNALERROR&gt;   File &quot;/nix/build/nix-4335-3973892237/source/pythonnet/__init__.py&quot;, line 146, in load
INTERNALERROR&gt;     raise RuntimeError(&quot;Failed to initialize Python.Runtime.dll&quot;)
INTERNALERROR&gt; RuntimeError: Failed to initialize Python.Runtime.dll</pre>
