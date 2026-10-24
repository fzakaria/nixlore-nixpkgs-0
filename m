From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.capstone*: modernize
Date: Sat, 24 Oct 2026 09:40:29 +0000
Message-ID: <578227.c6382661434@nixpkgs.nixlore.dev>
In-Reply-To: <578227@nixpkgs.nixlore.dev>
References: <578227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578227#issuecomment-6382661434
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578227`
Commit: `45f58fddf8110b9a01188400b1be84695411b24b`

---
### `x86_64-linux`

  ❌ 10 packages failed to build:

- python313Packages.spsdk-pyocd
- ghost
- python314Packages.pex-entysec
- pince
- python314Packages.spsdk-pyocd
- python313Packages.spsdk
- python313Packages.pex-entysec
- python314Packages.spsdk
- python313Packages.tinygrad
- python314Packages.tinygrad

  ✅ 49 packages built:

- grap
- python313Packages.capstone
- edl
- gef
- pwntools
- lib25519
- python313Packages.capstone_4
- pyocd
- python313Packages.declib
- python313Packages.pyocd
- python313Packages.pyocd-pemicro
- python313Packages.ropgadget
- python313Packages.ropper
- python313Packages.hatasm
- python313Packages.malduck
- python313Packages.pwntools
- adenum
- python313Packages.angr
- python313Packages.unicorn
- python313Packages.telfhash
- python313Packages.angrop
- python314Packages.capstone
- python313Packages.karton-autoit-ripper
- python313Packages.angrcli
- python314Packages.capstone_4
- python314Packages.hatasm
- python314Packages.karton-autoit-ripper
- python314Packages.malduck
- python314Packages.pwntools
- python314Packages.angr
- python314Packages.angrcli
- python314Packages.ropgadget
- python314Packages.ropper
- python313Packages.karton-config-extractor
- python314Packages.karton-config-extractor
- python314Packages.angrop
- python314Packages.telfhash
- python314Packages.declib
- python314Packages.unicorn
- ropgadget
- python314Packages.pyocd
- python314Packages.pyocd-pemicro
- volatility3
- python313Packages.binsync
- python314Packages.binsync
- angr-management
- python314Packages.slothy
- python313Packages.slothy
- slothy

---

Error logs: `x86_64-linux`

python313Packages.spsdk-pyocd
<pre>adding &#x27;spsdk_pyocd/__pyinstaller/hook-spsdk_pyocd.py&#x27;
adding &#x27;spsdk_pyocd-0.3.10.dist-info/licenses/LICENSE&#x27;
adding &#x27;spsdk_pyocd-0.3.10.dist-info/METADATA&#x27;
adding &#x27;spsdk_pyocd-0.3.10.dist-info/WHEEL&#x27;
adding &#x27;spsdk_pyocd-0.3.10.dist-info/entry_points.txt&#x27;
adding &#x27;spsdk_pyocd-0.3.10.dist-info/top_level.txt&#x27;
adding &#x27;spsdk_pyocd-0.3.10.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built spsdk_pyocd-0.3.10-py3-none-any.whl
Finished creating a wheel...
/build/spsdk_pyocd-0.3.10/dist /build/spsdk_pyocd-0.3.10
Unpacking to: unpacked/spsdk_pyocd-0.3.10...OK
Repacking wheel as ./spsdk_pyocd-0.3.10-py3-none-any.whl...OK
/build/spsdk_pyocd-0.3.10
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for spsdk_pyocd-0.3.10-py3-none-any.whl
  - spsdk not installed</pre>

python314Packages.pex-entysec
<pre>checking for references to /build/ in /nix/store/s7w027aa6r8fsp16mhf2f1vrj62k5sf5-python3.14-pex-entysec-1.0.0-unstable-2024-10-13...
patching script interpreter paths in /nix/store/s7w027aa6r8fsp16mhf2f1vrj62k5sf5-python3.14-pex-entysec-1.0.0-unstable-2024-10-13
stripping (with command strip and flags -S -p) in /nix/store/s7w027aa6r8fsp16mhf2f1vrj62k5sf5-python3.14-pex-entysec-1.0.0-unstable-2024-10-13/lib
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pex
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
No package metadata was found for pex-entysec
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

pince
<pre>Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
wrapping Qt applications in /nix/store/jz845ydfrr6xlzq3pf9q3x2w0069jkx2-pince-0.4.5/bin /nix/store/jz845ydfrr6xlzq3pf9q3x2w0069jkx2-pince-0.4.5/sbin /nix/store/jz845ydfrr6xlzq3pf9q3x2w0069jkx2-pince-0.4.5/libexec /nix/store/jz845ydfrr6xlzq3pf9q3x2w0069jkx2-pince-0.4.5/Applications
shrinking RPATHs of ELF executables and libraries in /nix/store/jz845ydfrr6xlzq3pf9q3x2w0069jkx2-pince-0.4.5
shrinking /nix/store/jz845ydfrr6xlzq3pf9q3x2w0069jkx2-pince-0.4.5/lib/pince/libpince/libscanmem/libscanmem.so
shrinking /nix/store/jz845ydfrr6xlzq3pf9q3x2w0069jkx2-pince-0.4.5/lib/pince/libpince/libptrscan/libptrscan.so
checking for references to /build/ in /nix/store/jz845ydfrr6xlzq3pf9q3x2w0069jkx2-pince-0.4.5...
patching script interpreter paths in /nix/store/jz845ydfrr6xlzq3pf9q3x2w0069jkx2-pince-0.4.5
/nix/store/jz845ydfrr6xlzq3pf9q3x2w0069jkx2-pince-0.4.5/lib/pince/PINCE.py: interpreter directive changed from &quot;#!/usr/bin/env python3&quot; to &quot;/nix/store/c5dsv82db0d4sjsbnhz82x8f0ws3y3dp-python3-3.14.8-env/bin/python3&quot;
stripping (with command strip and flags -S -p) in /nix/store/jz845ydfrr6xlzq3pf9q3x2w0069jkx2-pince-0.4.5/lib /nix/store/jz845ydfrr6xlzq3pf9q3x2w0069jkx2-pince-0.4.5/bin
Rewriting #!/nix/store/c5dsv82db0d4sjsbnhz82x8f0ws3y3dp-python3-3.14.8-env/bin/python3 to #!/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8
wrapping `/nix/store/jz845ydfrr6xlzq3pf9q3x2w0069jkx2-pince-0.4.5/lib/pince/PINCE.py&#x27;...
&lt;stdin&gt;: In function ‘main’:
&lt;stdin&gt;:62:6: error: #error makeCWrapper: Unknown argument --chdir &quot;$out/lib/pince&quot;
&lt;stdin&gt;:63:6: error: #error makeCWrapper: Unknown argument --prefix LD_LIBRARY_PATH : &quot;/nix/store/7a2cjhcgzyym5zaz6m4fksw47qvm150w-gcc-16.2.0-lib/lib:/nix/store/r6azrvmzvvmcx9k74crac9kpqirnr9qf-gtk+3-3.24.52/lib:/nix/store/1l24lyjm2iirhm43acnv7zqs2ivh95cz-gdb-17.2/lib&quot;
&lt;stdin&gt;:64:6: error: #error makeCWrapper: Unknown argument --prefix GI_TYPELIB_PATH : &quot;/nix/store/r6azrvmzvvmcx9k74crac9kpqirnr9qf-gtk+3-3.24.52/lib/girepository-1.0:/nix/store/gxl09ffg0qp3css2akwcwcy482cz0j49-gobject-introspection-wrapped-1.86.0/lib/girepository-1.0&quot;
&lt;stdin&gt;:65:6: error: #error makeCWrapper: Unknown argument --set PYTHONPATH &quot;$out/lib/pince&quot;
&lt;stdin&gt;:66:6: error: #error makeCWrapper: Unknown argument --set PYTHONDONTWRITEBYTECODE &quot;1&quot;
&lt;stdin&gt;:67:6: error: #error makeCWrapper: Unknown argument --add-flags &quot;$out/lib/pince/PINCE.py&quot;
&lt;stdin&gt;:68:6: error: #error makeCWrapper: Unknown argument --prefix PATH : &quot;/nix/store/c5dsv82db0d4sjsbnhz82x8f0ws3y3dp-python3-3.14.8-env/bin&quot;</pre>

python313Packages.pex-entysec
<pre>checking for references to /build/ in /nix/store/zapqlf8049f8zsw05n7ixjp9npwsaacr-python3.13-pex-entysec-1.0.0-unstable-2024-10-13...
patching script interpreter paths in /nix/store/zapqlf8049f8zsw05n7ixjp9npwsaacr-python3.13-pex-entysec-1.0.0-unstable-2024-10-13
stripping (with command strip and flags -S -p) in /nix/store/zapqlf8049f8zsw05n7ixjp9npwsaacr-python3.13-pex-entysec-1.0.0-unstable-2024-10-13/lib
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: pex
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
No package metadata was found for pex-entysec
This usually means that the derivation&#x27;s pname does not correspond to the project name, as found on PyPI, in pyproject.toml, or in setup.{py,cfg}.
Use the normalized name for the derivation&#x27;s pname and its attribute name in python3Packages.
See https://packaging.python.org/en/latest/specifications/name-normalization/.</pre>

python313Packages.tinygrad
<pre>E       Max absolute difference among violations: 1.
E       Max relative difference among violations: inf
E        ACTUAL: array([0., 1., 1., 1., 0.], dtype=float32)
E        DESIRED: array([0., 0., 1., 0., 0.], dtype=float32)

test/backend/test_ops.py:52: Exception
=========================== short test summary info ============================
FAILED test/backend/test_ops.py::TestOps::test_pad_replicate_mode - RuntimeError: Calculated output H: 0 W: 5 must be &gt;= 1 in every dimension (input H: 5, W: 5)
FAILED test/backend/test_ops.py::TestOps::test_clip - Exception: backward pass tensor 0 failed shape (5,):
Not equal to tolerance rtol=0.001, atol=0.0001

Mismatched elements: 2 / 5 (40%)
Mismatch at indices:
 [1]: 1.0 (ACTUAL), 0.0 (DESIRED)
 [3]: 1.0 (ACTUAL), 0.0 (DESIRED)
Max absolute difference among violations: 1.
Max relative difference among violations: inf
 ACTUAL: array([0., 1., 1., 1., 0.], dtype=float32)
 DESIRED: array([0., 0., 1., 0., 0.], dtype=float32)
===== 2 failed, 4502 passed, 779 skipped, 33 xfailed in 328.95s (0:05:28) ======</pre>

python314Packages.tinygrad
<pre>E       Max absolute difference among violations: 1.
E       Max relative difference among violations: inf
E        ACTUAL: array([0., 1., 1., 1., 0.], dtype=float32)
E        DESIRED: array([0., 0., 1., 0., 0.], dtype=float32)

test/backend/test_ops.py:52: Exception
=========================== short test summary info ============================
FAILED test/backend/test_ops.py::TestOps::test_pad_replicate_mode - RuntimeError: Calculated output H: 0 W: 5 must be &gt;= 1 in every dimension (input H: 5, W: 5)
FAILED test/backend/test_ops.py::TestOps::test_clip - Exception: backward pass tensor 0 failed shape (5,):
Not equal to tolerance rtol=0.001, atol=0.0001

Mismatched elements: 2 / 5 (40%)
Mismatch at indices:
 [1]: 1.0 (ACTUAL), 0.0 (DESIRED)
 [3]: 1.0 (ACTUAL), 0.0 (DESIRED)
Max absolute difference among violations: 1.
Max relative difference among violations: inf
 ACTUAL: array([0., 1., 1., 1., 0.], dtype=float32)
 DESIRED: array([0., 0., 1., 0., 0.], dtype=float32)
===== 2 failed, 4502 passed, 779 skipped, 33 xfailed in 310.32s (0:05:10) ======</pre>
