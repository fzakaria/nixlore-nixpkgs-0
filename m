From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.jfx-bridge: disable test_remote_inheritance on python 3.14
Date: Mon, 18 May 2026 14:53:45 +0000
Message-ID: <521602.c4478883627@nixpkgs.nixlore.dev>
In-Reply-To: <521602@nixpkgs.nixlore.dev>
References: <521602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521602#issuecomment-4478883627
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 521602`
Commit: [`8dfb41597ec194fa10630a4b0cbce042fdefe367`](https://github.com/NixOS/nixpkgs/commit/8dfb41597ec194fa10630a4b0cbce042fdefe367) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/8dfb41597ec194fa10630a4b0cbce042fdefe367..pull/521602/head))
Merge: [`3701862043afaf4876448e5bb6cc27c8dc5a1071`](https://github.com/NixOS/nixpkgs/commit/3701862043afaf4876448e5bb6cc27c8dc5a1071)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/26040642249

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

  :x: 12 packages failed to build:

- python313Packages.binsync
- python313Packages.binsync.dist
- python313Packages.libbs
- python313Packages.libbs.dist
- python314Packages.binsync
- python314Packages.binsync.dist
- python314Packages.ghidra-bridge
- python314Packages.ghidra-bridge.dist
- python314Packages.jfx-bridge
- python314Packages.jfx-bridge.dist
- python314Packages.libbs
- python314Packages.libbs.dist

  :white_check_mark: 4 packages built:

- python313Packages.ghidra-bridge
- python313Packages.ghidra-bridge.dist
- python313Packages.jfx-bridge
- python313Packages.jfx-bridge.dist

---

Error logs: `x86_64-darwin`

python313Packages.libbs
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
removing build/bdist.macosx-14.0-x86_64/wheel
Successfully built libbs-3.3.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for libbs-3.3.0-py3-none-any.whl
  - pyghidra not installed</pre>

python314Packages.jfx-bridge
<pre>
-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_class_with_inheritance - jfx_bridge.bridge.BridgeTimeoutException: Didn&#x27;t receive response 92055523-...
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_function_with_args - jfx_bridge.bridge.BridgeTimeoutException: Didn&#x27;t receive response 9a8c7802-...
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_function_with_imports - BrokenPipeError: [Errno 32] Broken pipe
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_function_with_kwargs - BrokenPipeError: [Errno 32] Broken pipe
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_module - BrokenPipeError: [Errno 32] Broken pipe
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_same_names - BrokenPipeError: [Errno 32] Broken pipe
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_simple_function - BrokenPipeError: [Errno 32] Broken pipe
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_unindented - BrokenPipeError: [Errno 32] Broken pipe
FAILED jfx_bridge/test_bridge.py::TestBridge::test_serialize_deserialize_bytes - BrokenPipeError: [Errno 32] Broken pipe
FAILED jfx_bridge/test_bridge.py::TestBridge::test_serialize_deserialize_types - BrokenPipeError: [Errno 32] Broken pipe
FAILED jfx_bridge/test_bridge.py::TestBridge::test_set - BrokenPipeError: [Errno 32] Broken pipe
FAILED jfx_bridge/test_bridge.py::TestBridge::test_slicing - BrokenPipeError: [Errno 32] Broken pipe
FAILED jfx_bridge/test_bridge.py::TestBridge::test_truediv - BrokenPipeError: [Errno 32] Broken pipe
FAILED jfx_bridge/test_bridge.py::TestBridge::test_unhashable - BrokenPipeError: [Errno 32] Broken pipe
FAILED jfx_bridge/test_bridge.py::TestBridge::test_unicode_strings_only_when_required - BrokenPipeError: [Errno 32] Broken pipe
FAILED jfx_bridge/test_bridge.py::TestBridgeZZZZZZZShutdown::test_zzzzzz_shutdown - ConnectionRefusedError: [Errno 61] Connection refused
= 16 failed, 31 passed, 3 skipped, 11 deselected, 1 warning in 232.50s (0:03:52) =</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 12 packages failed to build:

- python313Packages.binsync
- python313Packages.binsync.dist
- python313Packages.libbs
- python313Packages.libbs.dist
- python314Packages.binsync
- python314Packages.binsync.dist
- python314Packages.ghidra-bridge
- python314Packages.ghidra-bridge.dist
- python314Packages.jfx-bridge
- python314Packages.jfx-bridge.dist
- python314Packages.libbs
- python314Packages.libbs.dist

  :white_check_mark: 4 packages built:

- python313Packages.ghidra-bridge
- python313Packages.ghidra-bridge.dist
- python313Packages.jfx-bridge
- python313Packages.jfx-bridge.dist

---

Error logs: `aarch64-darwin`

python313Packages.libbs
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
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built libbs-3.3.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for libbs-3.3.0-py3-none-any.whl
  - pyghidra not installed</pre>

python314Packages.jfx-bridge
<pre>FAILED jfx_bridge/test_bridge.py::TestBridge::test_remote_iterable - jfx_bridge.bridge.BridgeTimeoutException: Didn&#x27;t receive response 6e4e3644-...
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remote_iterable_for - BrokenPipeError: [Errno 32] Broken pipe
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_class - BrokenPipeError: [Errno 32] Broken pipe
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_class_with_inheritance - BrokenPipeError: [Errno 32] Broken pipe
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_function_with_args - BrokenPipeError: [Errno 32] Broken pipe
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_function_with_imports - BrokenPipeError: [Errno 32] Broken pipe
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_function_with_kwargs - BrokenPipeError: [Errno 32] Broken pipe
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_module - BrokenPipeError: [Errno 32] Broken pipe
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_same_names - BrokenPipeError: [Errno 32] Broken pipe
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_simple_function - BrokenPipeError: [Errno 32] Broken pipe
FAILED jfx_bridge/test_bridge.py::TestBridge::test_remoteify_unindented - BrokenPipeError: [Errno 32] Broken pipe
FAILED jfx_bridge/test_bridge.py::TestBridge::test_serialize_deserialize_bytes - BrokenPipeError: [Errno 32] Broken pipe
FAILED jfx_bridge/test_bridge.py::TestBridge::test_serialize_deserialize_types - BrokenPipeError: [Errno 32] Broken pipe
FAILED jfx_bridge/test_bridge.py::TestBridge::test_set - BrokenPipeError: [Errno 32] Broken pipe
FAILED jfx_bridge/test_bridge.py::TestBridge::test_slicing - BrokenPipeError: [Errno 32] Broken pipe
FAILED jfx_bridge/test_bridge.py::TestBridge::test_truediv - BrokenPipeError: [Errno 32] Broken pipe
FAILED jfx_bridge/test_bridge.py::TestBridge::test_unhashable - BrokenPipeError: [Errno 32] Broken pipe
FAILED jfx_bridge/test_bridge.py::TestBridge::test_unicode_strings_only_when_required - BrokenPipeError: [Errno 32] Broken pipe
FAILED jfx_bridge/test_bridge.py::TestBridgeZZZZZZZShutdown::test_zzzzzz_shutdown - ConnectionRefusedError: [Errno 61] Connection refused
===== 20 failed, 27 passed, 3 skipped, 11 deselected, 1 warning in 37.15s ======</pre>
