From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jfx-bridge: disable test_remote_inheritance on python 3.14
Date: Mon, 18 May 2026 14:37:37 +0000
Message-ID: <521602.c4478756600@nixpkgs.nixlore.dev>
In-Reply-To: <521602@nixpkgs.nixlore.dev>
References: <521602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521602#issuecomment-4478756600
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521602`
Commit: [`cf1d8616a0b6b4aa8f21345f7718db0f1cbdcd0a`](https://github.com/NixOS/nixpkgs/commit/cf1d8616a0b6b4aa8f21345f7718db0f1cbdcd0a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cf1d8616a0b6b4aa8f21345f7718db0f1cbdcd0a..pull/521602/head))
Merge: [`6de38ebfa947e6bc21a2023fb91fc9a97c6b3a1e`](https://github.com/NixOS/nixpkgs/commit/6de38ebfa947e6bc21a2023fb91fc9a97c6b3a1e)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/26039370972

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python314Packages.binsync
- python314Packages.binsync.dist
- python314Packages.libbs
- python314Packages.libbs.dist

  :white_check_mark: 4 packages built:

- python314Packages.ghidra-bridge
- python314Packages.ghidra-bridge.dist
- python314Packages.jfx-bridge
- python314Packages.jfx-bridge.dist

---

Error logs: `x86_64-linux`

python314Packages.libbs
<pre>adding &#x27;libbs/decompilers/ida/interface.py&#x27;
adding &#x27;libbs/ui/__init__.py&#x27;
adding &#x27;libbs/ui/qt_objects.py&#x27;
adding &#x27;libbs/ui/utils.py&#x27;
adding &#x27;libbs/ui/version.py&#x27;
adding &#x27;libbs-3.3.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;libbs-3.3.0.dist-info/METADATA&#x27;
adding &#x27;libbs-3.3.0.dist-info/WHEEL&#x27;
adding &#x27;libbs-3.3.0.dist-info/entry_points.txt&#x27;
adding &#x27;libbs-3.3.0.dist-info/top_level.txt&#x27;
adding &#x27;libbs-3.3.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built libbs-3.3.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for libbs-3.3.0-py3-none-any.whl
  - pyghidra not installed</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python314Packages.binsync
- python314Packages.binsync.dist
- python314Packages.libbs
- python314Packages.libbs.dist

  :white_check_mark: 4 packages built:

- python314Packages.ghidra-bridge
- python314Packages.ghidra-bridge.dist
- python314Packages.jfx-bridge
- python314Packages.jfx-bridge.dist

---

Error logs: `aarch64-linux`

python314Packages.libbs
<pre>adding &#x27;libbs/decompilers/ida/interface.py&#x27;
adding &#x27;libbs/ui/__init__.py&#x27;
adding &#x27;libbs/ui/qt_objects.py&#x27;
adding &#x27;libbs/ui/utils.py&#x27;
adding &#x27;libbs/ui/version.py&#x27;
adding &#x27;libbs-3.3.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;libbs-3.3.0.dist-info/METADATA&#x27;
adding &#x27;libbs-3.3.0.dist-info/WHEEL&#x27;
adding &#x27;libbs-3.3.0.dist-info/entry_points.txt&#x27;
adding &#x27;libbs-3.3.0.dist-info/top_level.txt&#x27;
adding &#x27;libbs-3.3.0.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built libbs-3.3.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for libbs-3.3.0-py3-none-any.whl
  - pyghidra not installed</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python314Packages.binsync
- python314Packages.binsync.dist
- python314Packages.ghidra-bridge
- python314Packages.ghidra-bridge.dist
- python314Packages.jfx-bridge
- python314Packages.jfx-bridge.dist
- python314Packages.libbs
- python314Packages.libbs.dist

---

Error logs: `x86_64-darwin`

python314Packages.jfx-bridge
<pre>FAILED jfx_bridge/test_bridge.py::TestBridge::test_remote_iterable - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remote_iterable_for - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_class - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_class_with_inheritance - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_function_with_args - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_function_with_imports - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_function_with_kwargs - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_module - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_same_names - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_simple_function - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_unindented - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_serialize_deserialize_bytes - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_serialize_deserialize_types - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_set - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_slicing - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_truediv - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_unhashable - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_unicode_strings_only_when_required - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridgeZZZZZZZShutdown::test_zzzzzz_shutdown - PermissionError: [Errno 1] Operation not permitted
=========== 47 failed, 3 skipped, 11 deselected in 462.10s (0:07:42) ===========</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- python314Packages.binsync
- python314Packages.binsync.dist
- python314Packages.ghidra-bridge
- python314Packages.ghidra-bridge.dist
- python314Packages.jfx-bridge
- python314Packages.jfx-bridge.dist
- python314Packages.libbs
- python314Packages.libbs.dist

---

Error logs: `aarch64-darwin`

python314Packages.jfx-bridge
<pre>FAILED jfx_bridge/test_bridge.py::TestBridge::test_remote_iterable - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remote_iterable_for - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_class - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_class_with_inheritance - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_function_with_args - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_function_with_imports - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_function_with_kwargs - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_module - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_same_names - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_simple_function - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_unindented - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_serialize_deserialize_bytes - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_serialize_deserialize_types - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_set - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_slicing - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_truediv - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_unhashable - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridge::test_unicode_strings_only_when_required - TimeoutError: timed out
FAILED jfx_bridge/test_bridge.py::TestBridgeZZZZZZZShutdown::test_zzzzzz_shutdown - PermissionError: [Errno 1] Operation not permitted
=========== 47 failed, 3 skipped, 11 deselected in 455.93s (0:07:35) ===========</pre>
