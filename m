From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyopen-wakeword: 1.0.1 -> 1.1.0; wyoming-openwakeword: 2.0.0 -> 2.1.0
Date: Wed, 29 Oct 2025 14:08:33 +0000
Message-ID: <456484.c3461740710@nixpkgs.nixlore.dev>
In-Reply-To: <456484@nixpkgs.nixlore.dev>
References: <456484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456484#issuecomment-3461740710
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 456484`
Commit: [`4375efd2f523c190c82d6a3eaddbe43f1aed0833`](https://github.com/NixOS/nixpkgs/commit/4375efd2f523c190c82d6a3eaddbe43f1aed0833) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4375efd2f523c190c82d6a3eaddbe43f1aed0833..pull/456484/head))
Merge: [`a4b6e449e57cb619be62fb063f77c7842df67117`](https://github.com/NixOS/nixpkgs/commit/a4b6e449e57cb619be62fb063f77c7842df67117)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18908911044

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- python312Packages.pyopen-wakeword
- python312Packages.pyopen-wakeword.dist
- python313Packages.pyopen-wakeword
- python313Packages.pyopen-wakeword.dist
- wyoming-openwakeword
- wyoming-openwakeword.dist

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- python312Packages.pyopen-wakeword
- python312Packages.pyopen-wakeword.dist
- python313Packages.pyopen-wakeword
- python313Packages.pyopen-wakeword.dist
- wyoming-openwakeword
- wyoming-openwakeword.dist

---

Error logs: `aarch64-linux`

python312Packages.pyopen-wakeword
<pre>  File &quot;/nix/store/y1ap6ldf0i8cgcz8f505577zy5px682b-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/y1ap6ldf0i8cgcz8f505577zy5px682b-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/kf9fxs2ihjzkyh0y3cji5vixfl8gb4h4-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 367 in pytest_runtestloop
  File &quot;/nix/store/y1ap6ldf0i8cgcz8f505577zy5px682b-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/y1ap6ldf0i8cgcz8f505577zy5px682b-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/y1ap6ldf0i8cgcz8f505577zy5px682b-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/kf9fxs2ihjzkyh0y3cji5vixfl8gb4h4-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 343 in _main
  File &quot;/nix/store/kf9fxs2ihjzkyh0y3cji5vixfl8gb4h4-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/kf9fxs2ihjzkyh0y3cji5vixfl8gb4h4-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/y1ap6ldf0i8cgcz8f505577zy5px682b-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/y1ap6ldf0i8cgcz8f505577zy5px682b-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/y1ap6ldf0i8cgcz8f505577zy5px682b-python3.12-pluggy-1.6.0/lib/python3.12/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/kf9fxs2ihjzkyh0y3cji5vixfl8gb4h4-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/kf9fxs2ihjzkyh0y3cji5vixfl8gb4h4-python3.12-pytest-8.4.2/lib/python3.12/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/kf9fxs2ihjzkyh0y3cji5vixfl8gb4h4-python3.12-pytest-8.4.2/lib/python3.12/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg (total: 2)
/nix/store/r3ps2hlkyaxij745lnsidfb74710n66c-pytest-check-hook/nix-support/setup-hook: line 23:   204 Segmentation fault         (core dumped) /nix/store/01b2c1sr1f59iccr966p1y9672qrq32x-python3-3.12.11/bin/python3.12 &quot;${flagsArray[@]}&quot;</pre>

python313Packages.pyopen-wakeword
<pre>  File &quot;/nix/store/awl2zprdgijyc4f8alv283y6r7i1q4xw-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/awl2zprdgijyc4f8alv283y6r7i1q4xw-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/6sxn5rkqwcnq8dylfsnzizvfcwhqhslh-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 367 in pytest_runtestloop
  File &quot;/nix/store/awl2zprdgijyc4f8alv283y6r7i1q4xw-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/awl2zprdgijyc4f8alv283y6r7i1q4xw-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/awl2zprdgijyc4f8alv283y6r7i1q4xw-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/6sxn5rkqwcnq8dylfsnzizvfcwhqhslh-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 343 in _main
  File &quot;/nix/store/6sxn5rkqwcnq8dylfsnzizvfcwhqhslh-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 289 in wrap_session
  File &quot;/nix/store/6sxn5rkqwcnq8dylfsnzizvfcwhqhslh-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/main.py&quot;, line 336 in pytest_cmdline_main
  File &quot;/nix/store/awl2zprdgijyc4f8alv283y6r7i1q4xw-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_callers.py&quot;, line 121 in _multicall
  File &quot;/nix/store/awl2zprdgijyc4f8alv283y6r7i1q4xw-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_manager.py&quot;, line 120 in _hookexec
  File &quot;/nix/store/awl2zprdgijyc4f8alv283y6r7i1q4xw-python3.13-pluggy-1.6.0/lib/python3.13/site-packages/pluggy/_hooks.py&quot;, line 512 in __call__
  File &quot;/nix/store/6sxn5rkqwcnq8dylfsnzizvfcwhqhslh-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 175 in main
  File &quot;/nix/store/6sxn5rkqwcnq8dylfsnzizvfcwhqhslh-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py&quot;, line 201 in console_main
  File &quot;/nix/store/6sxn5rkqwcnq8dylfsnzizvfcwhqhslh-python3.13-pytest-8.4.2/lib/python3.13/site-packages/pytest/__main__.py&quot;, line 9 in &lt;module&gt;
  File &quot;&lt;frozen runpy&gt;&quot;, line 88 in _run_code
  File &quot;&lt;frozen runpy&gt;&quot;, line 198 in _run_module_as_main

Extension modules: numpy._core._multiarray_umath, numpy.linalg._umath_linalg (total: 2)
/nix/store/ypaywzh12y8x2w4v1vsqd3w13vfz260q-pytest-check-hook/nix-support/setup-hook: line 23:   204 Segmentation fault         (core dumped) /nix/store/m0b67b3lmjcxa8aplpl75qpb26gr5vsf-python3-3.13.8/bin/python3.13 &quot;${flagsArray[@]}&quot;</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- python312Packages.pyopen-wakeword
- python312Packages.pyopen-wakeword.dist
- python313Packages.pyopen-wakeword
- python313Packages.pyopen-wakeword.dist
- wyoming-openwakeword
- wyoming-openwakeword.dist

---

Error logs: `x86_64-darwin`

python312Packages.pyopen-wakeword
<pre>Sourcing pypa-build-hook
Using pypaBuildPhase
Sourcing python-runtime-deps-check-hook
Using pythonRuntimeDepsCheckHook
Sourcing pypa-install-hook
Using pypaInstallPhase
Sourcing python-imports-check-hook.sh
Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Sourcing pytest-check-hook
Using pytestCheckPhase
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/v9zlwwbd2izhynka5ipjsfss2w7qbdz1-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tests/test_openwakeword.py&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Unsupported platform</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 6 packages failed to build:

- python312Packages.pyopen-wakeword
- python312Packages.pyopen-wakeword.dist
- python313Packages.pyopen-wakeword
- python313Packages.pyopen-wakeword.dist
- wyoming-openwakeword
- wyoming-openwakeword.dist

---

Error logs: `aarch64-darwin`

python312Packages.pyopen-wakeword
<pre>  File &quot;/nix/store/pqbnz28dfvn2hyh3yzrxlyrknfj6k2pw-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 477, in &lt;module&gt;
    with open_elf(interpreter_path) as interpreter:
         ~~~~~~~~^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/s7ik6dazn4nd2jdg9l36qf5q0z18sjyk-python3-3.13.8/lib/python3.13/contextlib.py&quot;, line 141, in __enter__
    return next(self.gen)
  File &quot;/nix/store/pqbnz28dfvn2hyh3yzrxlyrknfj6k2pw-auto-patchelf-0-unstable-2024-08-14/bin/auto-patchelf&quot;, line 30, in open_elf
    yield ELFFile(stream)
          ~~~~~~~^^^^^^^^
  File &quot;/nix/store/w3445fbmi3ml8l1w9ajn02gmbsvxcabf-python3-3.13.8-env/lib/python3.13/site-packages/elftools/elf/elffile.py&quot;, line 73, in __init__
    self._identify_file()
    ~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/w3445fbmi3ml8l1w9ajn02gmbsvxcabf-python3-3.13.8-env/lib/python3.13/site-packages/elftools/elf/elffile.py&quot;, line 631, in _identify_file
    elf_assert(magic == b&#x27;\x7fELF&#x27;, &#x27;Magic number does not match&#x27;)
    ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/w3445fbmi3ml8l1w9ajn02gmbsvxcabf-python3-3.13.8-env/lib/python3.13/site-packages/elftools/common/utils.py&quot;, line 80, in elf_assert
    _assert_with_exception(cond, msg, ELFError)
    ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/w3445fbmi3ml8l1w9ajn02gmbsvxcabf-python3-3.13.8-env/lib/python3.13/site-packages/elftools/common/utils.py&quot;, line 143, in _assert_with_exception
    raise exception_type(msg)
elftools.common.exceptions.ELFError: Magic number does not match</pre>
