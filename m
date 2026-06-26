From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygraphviz: 1.14 -> 2.0
Date: Fri, 26 Jun 2026 09:43:41 +0000
Message-ID: <535435.c4808379391@nixpkgs.nixlore.dev>
In-Reply-To: <535435@nixpkgs.nixlore.dev>
References: <535435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535435#issuecomment-4808379391
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 535435`
Commit: `6b4ef533964e6f4e576df3ebaac298ea9342f48b`

---
### `x86_64-linux`

  :x: 31 packages failed to build:

- diffoscope
- napalm
- netboxPlugins.netbox-config-backup
- netboxPlugins.netbox-napalm-plugin (python313Packages.netbox-napalm-plugin)
- peering-manager
- python313Packages.amqtt
- python313Packages.consonance
- python313Packages.dissononce
- python313Packages.junos-eznc
- python313Packages.napalm
- python313Packages.napalm-hp-procurve
- python313Packages.napalm-ros
- python313Packages.pysnooz
- python313Packages.roombapy
- python313Packages.transitions
- python313Packages.volvooncall
- python313Packages.yowsup
- python314Packages.amqtt
- python314Packages.consonance
- python314Packages.dissononce
- python314Packages.junos-eznc
- python314Packages.napalm
- python314Packages.napalm-hp-procurve
- python314Packages.napalm-ros
- python314Packages.pysnooz
- python314Packages.roombapy
- python314Packages.transitions
- python314Packages.volvooncall
- python314Packages.yowsup
- tests.home-assistant-components.roomba
- tests.home-assistant-components.snooz

  :white_check_mark: 17 packages built:

- androguard
- apkleaks
- dnsviz
- fdroidserver
- jadx
- leanblueprint (python313Packages.leanblueprint)
- nix-visualize
- python313Packages.plastexdepgraph
- python313Packages.pygraphviz
- python313Packages.visions
- python313Packages.ydata-profiling
- python314Packages.leanblueprint
- python314Packages.plastexdepgraph
- python314Packages.pygraphviz
- python314Packages.visions
- quark-engine
- sbomnix

---

Error logs: `x86_64-linux`

diffoscope
<pre>tests/comparators/test_zip.py:102:
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _

difference = &lt;Difference zipdetails --redact --walk --utc {} -- zipdetails --redact --walk --utc {} []&gt;
filename = &#x27;zip2_zipdetails_expected_diff&#x27;

    def assert_diff(difference, filename):
        # Assign seen and expected values to local variables to improve contextual
        # information in failed tests.
        seen = difference.unified_diff
        expected = get_data(filename)
&gt;       assert seen == expected
               ^^^^^^^^^^^^^^^^
E       AssertionError

tests/utils/data.py:64: AssertionError
=========================== short test summary info ============================
FAILED tests/comparators/test_zip.py::test_metadata - AssertionError
FAILED tests/comparators/test_zip.py::test_extra_fields - AssertionError
= 2 failed, 745 passed, 33 skipped, 6 deselected, 1 xfailed, 2 xpassed in 75.77s (0:01:15) =</pre>

python313Packages.transitions
<pre>  File &quot;/nix/store/w5z53d4hhsma77740fphicamjbdh6l83-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/w5z53d4hhsma77740fphicamjbdh6l83-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/82l1g388gwxwbyw0b0y3j8mhvmkhmaxc-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 396 in pytest_runtestloop
  File &quot;/nix/store/w5z53d4hhsma77740fphicamjbdh6l83-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/w5z53d4hhsma77740fphicamjbdh6l83-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/w5z53d4hhsma77740fphicamjbdh6l83-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/82l1g388gwxwbyw0b0y3j8mhvmkhmaxc-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 372 in _main
  File &quot;/nix/store/82l1g388gwxwbyw0b0y3j8mhvmkhmaxc-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 318 in wrap_session
  File &quot;/nix/store/82l1g388gwxwbyw0b0y3j8mhvmkhmaxc-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/main.py&quot;, line 365 in pytest_cmdline_main
  File &quot;/nix/store/w5z53d4hhsma77740fphicamjbdh6l83-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/w5z53d4hhsma77740fphicamjbdh6l83-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/w5z53d4hhsma77740fphicamjbdh6l83-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/82l1g388gwxwbyw0b0y3j8mhvmkhmaxc-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 199 in main
  File &quot;/nix/store/82l1g388gwxwbyw0b0y3j8mhvmkhmaxc-python3.13-pytest-9.0.3/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 223 in console_main
  File &quot;/nix/store/82l1g388gwxwbyw0b0y3j8mhvmkhmaxc-python3.13-pytest-9.0.3/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: pygraphviz._graphviz (total: 1)
/nix/store/zl0ikw7byybvzczn24kqc5cryj2idbbc-pytest-check-hook/nix-support/setup-hook: line 23:   237 Segmentation fault         (core dumped) /nix/store/l9k0anq0z7zz81zcwy035jfwap9ga6rl-python3-3.13.13/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

python314Packages.transitions
<pre>  Binary file &quot;/nix/store/fk8c5cqd0npblqv1mcd8swhkcbng84qr-python3-3.14.4/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x61b5 [0x7ffff7b56375]
  Binary file &quot;/nix/store/fk8c5cqd0npblqv1mcd8swhkcbng84qr-python3-3.14.4/lib/libpython3.14.so.1.0&quot;, at +0x2bd327 [0x7ffff7b62327]
  Binary file &quot;/nix/store/fk8c5cqd0npblqv1mcd8swhkcbng84qr-python3-3.14.4/lib/libpython3.14.so.1.0&quot;, at +0x10e61e [0x7ffff79b361e]
  Binary file &quot;/nix/store/fk8c5cqd0npblqv1mcd8swhkcbng84qr-python3-3.14.4/lib/libpython3.14.so.1.0&quot;, at +0x1ef770 [0x7ffff7a94770]
  Binary file &quot;/nix/store/fk8c5cqd0npblqv1mcd8swhkcbng84qr-python3-3.14.4/lib/libpython3.14.so.1.0&quot;, at +0x10eb15 [0x7ffff79b3b15]
  Binary file &quot;/nix/store/fk8c5cqd0npblqv1mcd8swhkcbng84qr-python3-3.14.4/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x6661 [0x7ffff7b56821]
  Binary file &quot;/nix/store/fk8c5cqd0npblqv1mcd8swhkcbng84qr-python3-3.14.4/lib/libpython3.14.so.1.0&quot;, at +0x2bd327 [0x7ffff7b62327]
  Binary file &quot;/nix/store/fk8c5cqd0npblqv1mcd8swhkcbng84qr-python3-3.14.4/lib/libpython3.14.so.1.0&quot;, at +0x10e61e [0x7ffff79b361e]
  Binary file &quot;/nix/store/fk8c5cqd0npblqv1mcd8swhkcbng84qr-python3-3.14.4/lib/libpython3.14.so.1.0&quot;, at +0x1ef770 [0x7ffff7a94770]
  Binary file &quot;/nix/store/fk8c5cqd0npblqv1mcd8swhkcbng84qr-python3-3.14.4/lib/libpython3.14.so.1.0&quot;, at _PyObject_MakeTpCall+0xcb [0x7ffff79b0a3b]
  Binary file &quot;/nix/store/fk8c5cqd0npblqv1mcd8swhkcbng84qr-python3-3.14.4/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x61b5 [0x7ffff7b56375]
  Binary file &quot;/nix/store/fk8c5cqd0npblqv1mcd8swhkcbng84qr-python3-3.14.4/lib/libpython3.14.so.1.0&quot;, at +0x2bd327 [0x7ffff7b62327]
  Binary file &quot;/nix/store/fk8c5cqd0npblqv1mcd8swhkcbng84qr-python3-3.14.4/lib/libpython3.14.so.1.0&quot;, at +0x10e61e [0x7ffff79b361e]
  Binary file &quot;/nix/store/fk8c5cqd0npblqv1mcd8swhkcbng84qr-python3-3.14.4/lib/libpython3.14.so.1.0&quot;, at +0x1ef770 [0x7ffff7a94770]
  Binary file &quot;/nix/store/fk8c5cqd0npblqv1mcd8swhkcbng84qr-python3-3.14.4/lib/libpython3.14.so.1.0&quot;, at _PyObject_MakeTpCall+0xcb [0x7ffff79b0a3b]
  Binary file &quot;/nix/store/fk8c5cqd0npblqv1mcd8swhkcbng84qr-python3-3.14.4/lib/libpython3.14.so.1.0&quot;, at _PyEval_EvalFrameDefault+0x5cc7 [0x7ffff7b55e87]
  &lt;truncated rest of calls&gt;

Extension modules: pygraphviz._graphviz (total: 1)
/nix/store/f17bp3si4m4fzvl4rrxxqqvpg8l1vysf-pytest-check-hook/nix-support/setup-hook: line 23:   237 Segmentation fault         (core dumped) /nix/store/fk8c5cqd0npblqv1mcd8swhkcbng84qr-python3-3.14.4/bin/python3.14 &quot;${flagsArray[@]}&quot;</pre>
