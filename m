From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cloudevents: 1.10.1 -> 1.12.0
Date: Sun, 31 Aug 2025 18:23:18 +0000
Message-ID: <438940.c3240321899@nixpkgs.nixlore.dev>
In-Reply-To: <438940@nixpkgs.nixlore.dev>
References: <438940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438940#issuecomment-3240321899
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 438940`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/17359185813

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.functions-framework
- python312Packages.functions-framework.dist
- python313Packages.functions-framework
- python313Packages.functions-framework.dist

  :white_check_mark: 6 packages built:

- python312Packages.cloudevents
- python312Packages.cloudevents.dist
- python312Packages.kserve
- python312Packages.kserve.dist
- python313Packages.cloudevents
- python313Packages.cloudevents.dist

---

Error logs: `x86_64-linux`

python312Packages.functions-framework
<pre>adding &#x27;google/cloud/functions/context.py&#x27;
adding &#x27;google/cloud/functions_v1/__init__.py&#x27;
adding &#x27;google/cloud/functions_v1/context.py&#x27;
adding &#x27;google/cloud/functions_v1beta2/__init__.py&#x27;
adding &#x27;google/cloud/functions_v1beta2/context.py&#x27;
adding &#x27;functions_framework-3.9.2.dist-info/METADATA&#x27;
adding &#x27;functions_framework-3.9.2.dist-info/WHEEL&#x27;
adding &#x27;functions_framework-3.9.2.dist-info/entry_points.txt&#x27;
adding &#x27;functions_framework-3.9.2.dist-info/namespace_packages.txt&#x27;
adding &#x27;functions_framework-3.9.2.dist-info/top_level.txt&#x27;
adding &#x27;functions_framework-3.9.2.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built functions_framework-3.9.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for functions_framework-3.9.2-py3-none-any.whl
  - cloudevents&lt;=1.11.0,&gt;=1.2.0 not satisfied by version 1.12.0</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.functions-framework
- python312Packages.functions-framework.dist
- python313Packages.functions-framework
- python313Packages.functions-framework.dist

  :white_check_mark: 4 packages built:

- python312Packages.cloudevents
- python312Packages.cloudevents.dist
- python313Packages.cloudevents
- python313Packages.cloudevents.dist

---

Error logs: `aarch64-linux`

python312Packages.functions-framework
<pre>adding &#x27;google/cloud/functions/context.py&#x27;
adding &#x27;google/cloud/functions_v1/__init__.py&#x27;
adding &#x27;google/cloud/functions_v1/context.py&#x27;
adding &#x27;google/cloud/functions_v1beta2/__init__.py&#x27;
adding &#x27;google/cloud/functions_v1beta2/context.py&#x27;
adding &#x27;functions_framework-3.9.2.dist-info/METADATA&#x27;
adding &#x27;functions_framework-3.9.2.dist-info/WHEEL&#x27;
adding &#x27;functions_framework-3.9.2.dist-info/entry_points.txt&#x27;
adding &#x27;functions_framework-3.9.2.dist-info/namespace_packages.txt&#x27;
adding &#x27;functions_framework-3.9.2.dist-info/top_level.txt&#x27;
adding &#x27;functions_framework-3.9.2.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built functions_framework-3.9.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for functions_framework-3.9.2-py3-none-any.whl
  - cloudevents&lt;=1.11.0,&gt;=1.2.0 not satisfied by version 1.12.0</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- python312Packages.cloudevents
- python312Packages.cloudevents.dist
- python312Packages.functions-framework
- python312Packages.functions-framework.dist
- python313Packages.cloudevents
- python313Packages.cloudevents.dist
- python313Packages.functions-framework
- python313Packages.functions-framework.dist

---

Error logs: `x86_64-darwin`

python312Packages.cloudevents
<pre>FAILED cloudevents/tests/test_pydantic_events.py::test_emit_binary_event[v1-1.0] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_emit_binary_event[v1-0.3] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_emit_binary_event[v2-1.0] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_emit_binary_event[v2-0.3] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_emit_structured_event[v1-1.0] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_emit_structured_event[v1-0.3] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_emit_structured_event[v2-1.0] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_emit_structured_event[v2-0.3] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v1-1.0-binary] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v1-1.0-structured] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v1-0.3-binary] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v1-0.3-structured] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v2-1.0-binary] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v2-1.0-structured] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v2-0.3-binary] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v2-0.3-structured] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_with_sanic.py::test_reusable_marshaller - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_with_sanic.py::test_web_app_integration - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_with_sanic.py::test_web_app_echo - PermissionError: [Errno 1] Operation not permitted
=========== 27 failed, 510 passed, 18 xfailed, 116 warnings in 7.87s ===========</pre>

python313Packages.cloudevents
<pre>FAILED cloudevents/tests/test_pydantic_events.py::test_emit_binary_event[v1-1.0] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_emit_binary_event[v1-0.3] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_emit_binary_event[v2-1.0] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_emit_binary_event[v2-0.3] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_emit_structured_event[v1-1.0] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_emit_structured_event[v1-0.3] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_emit_structured_event[v2-1.0] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_emit_structured_event[v2-0.3] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v1-1.0-binary] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v1-1.0-structured] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v1-0.3-binary] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v1-0.3-structured] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v2-1.0-binary] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v2-1.0-structured] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v2-0.3-binary] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v2-0.3-structured] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_with_sanic.py::test_reusable_marshaller - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_with_sanic.py::test_web_app_integration - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_with_sanic.py::test_web_app_echo - PermissionError: [Errno 1] Operation not permitted
=========== 27 failed, 510 passed, 18 xfailed, 116 warnings in 7.80s ===========</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- python312Packages.cloudevents
- python312Packages.cloudevents.dist
- python312Packages.functions-framework
- python312Packages.functions-framework.dist
- python313Packages.cloudevents
- python313Packages.cloudevents.dist
- python313Packages.functions-framework
- python313Packages.functions-framework.dist

---

Error logs: `aarch64-darwin`

python312Packages.cloudevents
<pre>FAILED cloudevents/tests/test_pydantic_events.py::test_emit_binary_event[v1-1.0] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_emit_binary_event[v1-0.3] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_emit_binary_event[v2-1.0] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_emit_binary_event[v2-0.3] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_emit_structured_event[v1-1.0] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_emit_structured_event[v1-0.3] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_emit_structured_event[v2-1.0] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_emit_structured_event[v2-0.3] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v1-1.0-binary] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v1-1.0-structured] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v1-0.3-binary] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v1-0.3-structured] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v2-1.0-binary] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v2-1.0-structured] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v2-0.3-binary] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v2-0.3-structured] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_with_sanic.py::test_reusable_marshaller - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_with_sanic.py::test_web_app_integration - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_with_sanic.py::test_web_app_echo - PermissionError: [Errno 1] Operation not permitted
=========== 27 failed, 510 passed, 18 xfailed, 116 warnings in 1.83s ===========</pre>

python313Packages.cloudevents
<pre>FAILED cloudevents/tests/test_pydantic_events.py::test_emit_binary_event[v1-1.0] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_emit_binary_event[v1-0.3] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_emit_binary_event[v2-1.0] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_emit_binary_event[v2-0.3] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_emit_structured_event[v1-1.0] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_emit_structured_event[v1-0.3] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_emit_structured_event[v2-1.0] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_emit_structured_event[v2-0.3] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v1-1.0-binary] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v1-1.0-structured] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v1-0.3-binary] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v1-0.3-structured] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v2-1.0-binary] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v2-1.0-structured] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v2-0.3-binary] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_pydantic_events.py::test_roundtrip_non_json_event[v2-0.3-structured] - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_with_sanic.py::test_reusable_marshaller - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_with_sanic.py::test_web_app_integration - PermissionError: [Errno 1] Operation not permitted
FAILED cloudevents/tests/test_with_sanic.py::test_web_app_echo - PermissionError: [Errno 1] Operation not permitted
=========== 27 failed, 510 passed, 18 xfailed, 116 warnings in 1.82s ===========</pre>
