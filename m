From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pygtkspellcheck: 5.0.3 -> 5.0.4
Date: Sun, 05 Jul 2026 19:00:47 +0000
Message-ID: <495144.c4887238780@nixpkgs.nixlore.dev>
In-Reply-To: <495144@nixpkgs.nixlore.dev>
References: <495144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495144#issuecomment-4887238780
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 495144`
Commit: `c646b0783c6aaf7b246b48303c145299f738a2a8`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- iotas
- python313Packages.pygtkspellcheck
- python313Packages.skytemple-ssb-debugger
- python314Packages.pygtkspellcheck
- python314Packages.skytemple-ssb-debugger
- skytemple

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- iotas
- python313Packages.pygtkspellcheck
- python313Packages.skytemple-ssb-debugger
- python314Packages.pygtkspellcheck
- python314Packages.skytemple-ssb-debugger
- skytemple

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.pygtkspellcheck
- python314Packages.pygtkspellcheck

---

python313Packages.pygtkspellcheck
<pre>	64  libpython3.13.dylib                 0x000000010580e650 PyEval_EvalCode + 308
	65  libpython3.13.dylib                 0x0000000105809070 builtin_exec + 1888
	66  libpython3.13.dylib                 0x00000001056e24f0 cfunction_vectorcall_FASTCALL_KEYWORDS + 148
	67  libpython3.13.dylib                 0x00000001058121c0 _PyEval_EvalFrameDefault + 13924
	68  libpython3.13.dylib                 0x0000000105804600 map_next + 260
	69  libpython3.13.dylib                 0x00000001056a6aa4 list_extend_iter_lock_held + 280
	70  libpython3.13.dylib                 0x00000001056a522c list_vectorcall + 488
	71  libpython3.13.dylib                 0x000000010565c9bc PyObject_Vectorcall + 92
	72  libpython3.13.dylib                 0x0000000105811240 _PyEval_EvalFrameDefault + 9956
	73  libpython3.13.dylib                 0x000000010580e650 PyEval_EvalCode + 308
	74  libpython3.13.dylib                 0x00000001058b5e80 run_eval_code_obj + 268
	75  libpython3.13.dylib                 0x00000001058b5758 run_mod + 384
	76  libpython3.13.dylib                 0x00000001058b1c48 _PyRun_SimpleStringFlagsWithName + 544
	77  libpython3.13.dylib                 0x00000001058e9d28 Py_RunMain + 2184
	78  libpython3.13.dylib                 0x00000001058ea41c pymain_main + 756
	79  libpython3.13.dylib                 0x00000001058ea528 Py_BytesMain + 60
	80  dyld                                0x0000000184752b98 start + 6076
)
libc++abi: terminating due to uncaught exception of type NSException
/nix/store/1k46sysmams4iqadb0hcq6iisf53n7fj-python-imports-check-hook.sh/nix-support/setup-hook: line 6: 98806 Abort trap: 6              ( cd &quot;$pythonImportsCheckOutput&quot; &amp;&amp; /nix/store/mfkdmplffnbc0av8r6pknl796a6b1r2n-python3-3.13.13/bin/python3.13 -c &#x27;import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))&#x27; ${pythonImportsCheck[*]} )</pre>

python314Packages.pygtkspellcheck
<pre>	64  libpython3.14.dylib                 0x000000010193f468 _PyEval_EvalFrameDefault + 31688
	65  libpython3.14.dylib                 0x0000000101937278 PyEval_EvalCode + 416
	66  libpython3.14.dylib                 0x0000000101931f7c builtin_exec + 1664
	67  libpython3.14.dylib                 0x000000010193afa8 _PyEval_EvalFrameDefault + 14088
	68  libpython3.14.dylib                 0x00000001019375a8 _PyEval_Vector + 724
	69  libpython3.14.dylib                 0x000000010192daec map_next + 260
	70  libpython3.14.dylib                 0x00000001017ef1a4 list_extend_iter_lock_held + 280
	71  libpython3.14.dylib                 0x00000001017eda24 list_vectorcall + 348
	72  libpython3.14.dylib                 0x00000001017a6bec PyObject_Vectorcall + 88
	73  libpython3.14.dylib                 0x00000001019399d0 _PyEval_EvalFrameDefault + 8496
	74  libpython3.14.dylib                 0x0000000101937278 PyEval_EvalCode + 416
	75  libpython3.14.dylib                 0x00000001019e3c58 run_mod + 1180
	76  libpython3.14.dylib                 0x00000001019e058c _PyRun_SimpleStringFlagsWithName + 532
	77  libpython3.14.dylib                 0x0000000101a1a218 Py_RunMain + 1924
	78  libpython3.14.dylib                 0x0000000101a1a970 pymain_main + 952
	79  libpython3.14.dylib                 0x0000000101a1aa7c Py_BytesMain + 60
	80  dyld                                0x0000000184752b98 start + 6076
)
libc++abi: terminating due to uncaught exception of type NSException
/nix/store/7z2dyc4nvlpnsfqi16rzdvr89wcq0wcc-python-imports-check-hook.sh/nix-support/setup-hook: line 6: 99071 Abort trap: 6              ( cd &quot;$pythonImportsCheckOutput&quot; &amp;&amp; /nix/store/bz7r3a1x3xby7ilac2ngzwr0szf3yzxc-python3-3.14.4/bin/python3.14 -c &#x27;import sys; import importlib; list(map(lambda mod: importlib.import_module(mod), sys.argv[1:]))&#x27; ${pythonImportsCheck[*]} )</pre>
