From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.amazon-ion: disable broken benchmark spec tests
Date: Tue, 12 May 2026 07:22:28 +0000
Message-ID: <519285.c4428232998@nixpkgs.nixlore.dev>
In-Reply-To: <519285@nixpkgs.nixlore.dev>
References: <519285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519285#issuecomment-4428232998
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 519285`
Commit: [`0e25019d277e6510b1dd2c2cb845fc0109e5df0b`](https://github.com/NixOS/nixpkgs/commit/0e25019d277e6510b1dd2c2cb845fc0109e5df0b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0e25019d277e6510b1dd2c2cb845fc0109e5df0b..pull/519285/head))
Merge: [`94ea735ce8c9990eb569c6f42c19e0b08984a0ff`](https://github.com/NixOS/nixpkgs/commit/94ea735ce8c9990eb569c6f42c19e0b08984a0ff)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/25719099957

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.amazon-ion
- python313Packages.amazon-ion.dist
- python313Packages.kestra
- python313Packages.kestra.dist
- python314Packages.amazon-ion
- python314Packages.amazon-ion.dist
- python314Packages.kestra
- python314Packages.kestra.dist

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.amazon-ion
- python313Packages.amazon-ion.dist
- python313Packages.kestra
- python313Packages.kestra.dist
- python314Packages.amazon-ion
- python314Packages.amazon-ion.dist
- python314Packages.kestra
- python314Packages.kestra.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python313Packages.amazon-ion
- python313Packages.amazon-ion.dist
- python313Packages.kestra
- python313Packages.kestra.dist
- python314Packages.amazon-ion
- python314Packages.amazon-ion.dist
- python314Packages.kestra
- python314Packages.kestra.dist

---

Error logs: `x86_64-darwin`

python313Packages.amazon-ion
<pre>Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/mgd8qy2z9xj5y7lkrfw1zw2l6adanc1d-python3-3.13.12/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 921, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 813, in module_from_spec
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1317, in create_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
ImportError: dlopen(/nix/store/1k9nnxvril1hp0ksmrch72gqh1v3n43c-python3.13-amazon-ion-0.13.0/lib/python3.13/site-packages/amazon/ion/ionc.cpython-313-darwin.so, 0x0002): Library not loaded: libionc.1.1.2.dylib
  Referenced from: &lt;D9C1AA36-1528-3DA8-9BE4-11968C996C68&gt; /nix/store/1k9nnxvril1hp0ksmrch72gqh1v3n43c-python3.13-amazon-ion-0.13.0/lib/python3.13/site-packages/amazon/ion/ionc.cpython-313-darwin.so
  Reason: tried: &#x27;libionc.1.1.2.dylib&#x27; (no such file), &#x27;/nix/store/1k9nnxvril1hp0ksmrch72gqh1v3n43c-python3.13-amazon-ion-0.13.0/libionc.1.1.2.dylib&#x27; (no such file)</pre>

python314Packages.amazon-ion
<pre>Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/9fbffrjs4wd3cy9ami06bdzvdh2fzkgk-python3-3.14.3/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1398, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 924, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 816, in module_from_spec
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1053, in create_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
ImportError: dlopen(/nix/store/5crawyglbmym63sm7zhzyvxs0wa37hgb-python3.14-amazon-ion-0.13.0/lib/python3.14/site-packages/amazon/ion/ionc.cpython-314-darwin.so, 0x0002): Library not loaded: libionc.1.1.2.dylib
  Referenced from: &lt;95042A0A-7EF5-3DA3-A56D-2DAA8B85655C&gt; /nix/store/5crawyglbmym63sm7zhzyvxs0wa37hgb-python3.14-amazon-ion-0.13.0/lib/python3.14/site-packages/amazon/ion/ionc.cpython-314-darwin.so
  Reason: tried: &#x27;libionc.1.1.2.dylib&#x27; (no such file), &#x27;/nix/store/5crawyglbmym63sm7zhzyvxs0wa37hgb-python3.14-amazon-ion-0.13.0/libionc.1.1.2.dylib&#x27; (no such file)</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python313Packages.amazon-ion
- python313Packages.amazon-ion.dist
- python313Packages.kestra
- python313Packages.kestra.dist
- python314Packages.amazon-ion
- python314Packages.amazon-ion.dist
- python314Packages.kestra
- python314Packages.kestra.dist

---

Error logs: `aarch64-darwin`

python313Packages.amazon-ion
<pre>Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/kwnbzccaiqi6iwdchcy6xc8br4x9hn0j-python3-3.13.12/lib/python3.13/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 921, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 813, in module_from_spec
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1317, in create_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
ImportError: dlopen(/nix/store/1x03iiykhzf7hcilfn4933giqday5j2g-python3.13-amazon-ion-0.13.0/lib/python3.13/site-packages/amazon/ion/ionc.cpython-313-darwin.so, 0x0002): Library not loaded: libionc.1.1.2.dylib
  Referenced from: &lt;651E8056-8505-3705-946B-9AF71C2A4D0A&gt; /nix/store/1x03iiykhzf7hcilfn4933giqday5j2g-python3.13-amazon-ion-0.13.0/lib/python3.13/site-packages/amazon/ion/ionc.cpython-313-darwin.so
  Reason: tried: &#x27;libionc.1.1.2.dylib&#x27; (no such file), &#x27;/nix/store/1x03iiykhzf7hcilfn4933giqday5j2g-python3.13-amazon-ion-0.13.0/libionc.1.1.2.dylib&#x27; (no such file)</pre>

python314Packages.amazon-ion
<pre>Traceback (most recent call last):
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;module&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                  ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;string&gt;&quot;, line 1, in &lt;lambda&gt;
    import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))
                                                       ~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;/nix/store/4bnf42zl2pw977ryf95g851iz7spd9zc-python3-3.14.3/lib/python3.14/importlib/__init__.py&quot;, line 88, in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1398, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1371, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1342, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 924, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 816, in module_from_spec
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1053, in create_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 491, in _call_with_frames_removed
ImportError: dlopen(/nix/store/hppskbqka2zcrgd9j1m9lzgjfljjmlrr-python3.14-amazon-ion-0.13.0/lib/python3.14/site-packages/amazon/ion/ionc.cpython-314-darwin.so, 0x0002): Library not loaded: libionc.1.1.2.dylib
  Referenced from: &lt;4ACEE256-C171-3292-A9D0-BF7F66469111&gt; /nix/store/hppskbqka2zcrgd9j1m9lzgjfljjmlrr-python3.14-amazon-ion-0.13.0/lib/python3.14/site-packages/amazon/ion/ionc.cpython-314-darwin.so
  Reason: tried: &#x27;libionc.1.1.2.dylib&#x27; (no such file), &#x27;/nix/store/hppskbqka2zcrgd9j1m9lzgjfljjmlrr-python3.14-amazon-ion-0.13.0/libionc.1.1.2.dylib&#x27; (no such file)</pre>
