From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.httpx-ws: 0.8.2 -> 0.9.0
Date: Fri, 08 May 2026 16:27:23 +0000
Message-ID: <446789.c4408021694@nixpkgs.nixlore.dev>
In-Reply-To: <446789@nixpkgs.nixlore.dev>
References: <446789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446789#issuecomment-4408021694
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 446789`
Commit: [`09005180578e6e770aca5704c2862b92332515a8`](https://github.com/NixOS/nixpkgs/commit/09005180578e6e770aca5704c2862b92332515a8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/09005180578e6e770aca5704c2862b92332515a8..pull/446789/head))
Merge: [`198f00120d3305ba2c62dfb5554b1faa41215920`](https://github.com/NixOS/nixpkgs/commit/198f00120d3305ba2c62dfb5554b1faa41215920)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/25565328060

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.home-assistant-component-tests.fish_audio

  :x: 10 packages failed to build:

- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist
- python313Packages.kserve
- python313Packages.kserve.dist
- python313Packages.torchrl
- python313Packages.torchrl.dist
- vllm (python313Packages.vllm)
- vllm.dist (python313Packages.vllm.dist)
- python314Packages.jupyter-collaboration
- python314Packages.jupyter-collaboration.dist

  :white_check_mark: 34 packages built:

- openllm
- openllm.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist
- python313Packages.fireworks-ai
- python313Packages.fireworks-ai.dist
- python313Packages.fish-audio-sdk
- python313Packages.fish-audio-sdk.dist
- python313Packages.httpx-ws
- python313Packages.httpx-ws.dist
- python313Packages.jupyter-server-ydoc
- python313Packages.jupyter-server-ydoc.dist
- python313Packages.langchain-fireworks
- python313Packages.langchain-fireworks.dist
- python313Packages.lmstudio
- python313Packages.lmstudio.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.pycrdt-websocket
- python313Packages.pycrdt-websocket.dist
- python314Packages.fireworks-ai
- python314Packages.fireworks-ai.dist
- python314Packages.fish-audio-sdk
- python314Packages.fish-audio-sdk.dist
- python314Packages.httpx-ws
- python314Packages.httpx-ws.dist
- python314Packages.jupyter-server-ydoc
- python314Packages.jupyter-server-ydoc.dist
- python314Packages.langchain-fireworks
- python314Packages.langchain-fireworks.dist
- python314Packages.lmstudio
- python314Packages.lmstudio.dist
- python314Packages.pycrdt-websocket
- python314Packages.pycrdt-websocket.dist

---

Error logs: `x86_64-linux`

python313Packages.jupyter-collaboration
<pre>DEBUG    ServerApp:manager.py:431 jupyter_server_fileid | extension app &#x27;jupyter_server_fileid&#x27; stopping
DEBUG    ServerApp:manager.py:433 jupyter_server_fileid | extension app &#x27;jupyter_server_fileid&#x27; stopped
DEBUG    ServerApp:manager.py:431 jupyter_server_terminals | extension app &#x27;jupyter_server_terminals&#x27; stopping
DEBUG    ServerApp:manager.py:433 jupyter_server_terminals | extension app &#x27;jupyter_server_terminals&#x27; stopped
DEBUG    ServerApp:manager.py:431 jupyter_server_ydoc | extension app &#x27;jupyter_server_ydoc&#x27; stopping
DEBUG    ServerApp:manager.py:433 jupyter_server_ydoc | extension app &#x27;jupyter_server_ydoc&#x27; stopped
============================= slowest 10 durations =============================
2.71s call     tests/test_handlers.py::test_room_handler_doc_client_should_stop_file_watcher
1.58s call     tests/test_documents.py::test_dirty
1.50s call     tests/test_loaders.py::test_FileLoader_with_watcher_errors
1.20s call     tests/test_rooms.py::test_manual_save_with_pending_autosave_should_cancel_autosave
0.69s call     tests/test_handlers.py::test_fork_handler
0.50s call     tests/test_rooms.py::test_manual_save_should_execute_immediately_even_with_long_delay
0.40s call     tests/test_rooms.py::test_autosave_should_still_have_delay
0.39s setup    tests/test_app.py::test_default_settings
0.38s call     tests/test_app.py::test_get_document_notebook[True]
0.35s call     tests/test_handlers.py::test_room_handler_doc_client_should_cleanup_room_file
=========================== short test summary info ============================
FAILED ../../../../nix/store/2bk1h75shkhqy61434hbdqhbxl4qprjz-source/tests/test_handlers.py::test_room_handler_doc_client_should_emit_awareness_event - AssertionError: assert 1 == 2
================= 1 failed, 50 passed, 1 deselected in 14.93s ==================</pre>

vllm
<pre>    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/2d3zqjxf1vgry5mci1sv5iicnhnrf882-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/dist.py&quot;, line 1107, in run_command
    super().run_command(command)
    ~~~~~~~~~~~~~~~~~~~^^^^^^^^^
  File &quot;/nix/store/2d3zqjxf1vgry5mci1sv5iicnhnrf882-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/dist.py&quot;, line 1021, in run_command
    cmd_obj.run()
    ~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 370, in run
  File &quot;/nix/store/2d3zqjxf1vgry5mci1sv5iicnhnrf882-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/command/build_ext.py&quot;, line 97, in run
    _build_ext.run(self)
    ~~~~~~~~~~~~~~^^^^^^
  File &quot;/nix/store/2d3zqjxf1vgry5mci1sv5iicnhnrf882-python3.13-setuptools-80.10.1/lib/python3.13/site-packages/setuptools/_distutils/command/build_ext.py&quot;, line 368, in run
    self.build_extensions()
    ~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;&lt;string&gt;&quot;, line 339, in build_extensions
  File &quot;/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/subprocess.py&quot;, line 419, in check_call
    raise CalledProcessError(retcode, cmd)
subprocess.CalledProcessError: Command &#x27;[&#x27;cmake&#x27;, &#x27;--build&#x27;, &#x27;.&#x27;, &#x27;-j=4&#x27;, &#x27;--target=_C&#x27;]&#x27; returned non-zero exit status 1.

ERROR Backend subprocess exited when trying to invoke build_wheel</pre>

python314Packages.jupyter-collaboration
<pre>DEBUG    ServerApp:manager.py:431 jupyter_server_fileid | extension app &#x27;jupyter_server_fileid&#x27; stopping
DEBUG    ServerApp:manager.py:433 jupyter_server_fileid | extension app &#x27;jupyter_server_fileid&#x27; stopped
DEBUG    ServerApp:manager.py:431 jupyter_server_terminals | extension app &#x27;jupyter_server_terminals&#x27; stopping
DEBUG    ServerApp:manager.py:433 jupyter_server_terminals | extension app &#x27;jupyter_server_terminals&#x27; stopped
DEBUG    ServerApp:manager.py:431 jupyter_server_ydoc | extension app &#x27;jupyter_server_ydoc&#x27; stopping
DEBUG    ServerApp:manager.py:433 jupyter_server_ydoc | extension app &#x27;jupyter_server_ydoc&#x27; stopped
============================= slowest 10 durations =============================
2.65s call     tests/test_handlers.py::test_room_handler_doc_client_should_stop_file_watcher
1.53s call     tests/test_documents.py::test_dirty
1.50s call     tests/test_loaders.py::test_FileLoader_with_watcher_errors
1.20s call     tests/test_rooms.py::test_manual_save_with_pending_autosave_should_cancel_autosave
0.60s call     tests/test_handlers.py::test_fork_handler
0.50s call     tests/test_rooms.py::test_manual_save_should_execute_immediately_even_with_long_delay
0.40s call     tests/test_rooms.py::test_autosave_should_still_have_delay
0.22s call     tests/test_handlers.py::test_room_handler_doc_client_should_cleanup_room_file
0.19s call     tests/test_app.py::test_get_document_notebook[True]
0.15s call     tests/test_rooms.py::test_should_save_content_when_at_least_one_client_has_autosave_enabled
=========================== short test summary info ============================
FAILED ../../../../nix/store/2bk1h75shkhqy61434hbdqhbxl4qprjz-source/tests/test_handlers.py::test_room_handler_doc_client_should_emit_awareness_event - AssertionError: assert 1 == 2
================= 1 failed, 50 passed, 1 deselected in 12.08s ==================</pre>

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.home-assistant-component-tests.fish_audio

  :x: 4 packages failed to build:

- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist
- python314Packages.jupyter-collaboration
- python314Packages.jupyter-collaboration.dist

  :white_check_mark: 34 packages built:

- openllm
- openllm.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist
- python313Packages.fireworks-ai
- python313Packages.fireworks-ai.dist
- python313Packages.fish-audio-sdk
- python313Packages.fish-audio-sdk.dist
- python313Packages.httpx-ws
- python313Packages.httpx-ws.dist
- python313Packages.jupyter-server-ydoc
- python313Packages.jupyter-server-ydoc.dist
- python313Packages.langchain-fireworks
- python313Packages.langchain-fireworks.dist
- python313Packages.lmstudio
- python313Packages.lmstudio.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.pycrdt-websocket
- python313Packages.pycrdt-websocket.dist
- python314Packages.fireworks-ai
- python314Packages.fireworks-ai.dist
- python314Packages.fish-audio-sdk
- python314Packages.fish-audio-sdk.dist
- python314Packages.httpx-ws
- python314Packages.httpx-ws.dist
- python314Packages.jupyter-server-ydoc
- python314Packages.jupyter-server-ydoc.dist
- python314Packages.langchain-fireworks
- python314Packages.langchain-fireworks.dist
- python314Packages.lmstudio
- python314Packages.lmstudio.dist
- python314Packages.pycrdt-websocket
- python314Packages.pycrdt-websocket.dist

---

Error logs: `aarch64-linux`

python313Packages.jupyter-collaboration
<pre>DEBUG    ServerApp:manager.py:431 jupyter_server_fileid | extension app &#x27;jupyter_server_fileid&#x27; stopping
DEBUG    ServerApp:manager.py:433 jupyter_server_fileid | extension app &#x27;jupyter_server_fileid&#x27; stopped
DEBUG    ServerApp:manager.py:431 jupyter_server_terminals | extension app &#x27;jupyter_server_terminals&#x27; stopping
DEBUG    ServerApp:manager.py:433 jupyter_server_terminals | extension app &#x27;jupyter_server_terminals&#x27; stopped
DEBUG    ServerApp:manager.py:431 jupyter_server_ydoc | extension app &#x27;jupyter_server_ydoc&#x27; stopping
DEBUG    ServerApp:manager.py:433 jupyter_server_ydoc | extension app &#x27;jupyter_server_ydoc&#x27; stopped
============================= slowest 10 durations =============================
2.65s call     tests/test_handlers.py::test_room_handler_doc_client_should_stop_file_watcher
1.54s call     tests/test_documents.py::test_dirty
1.50s call     tests/test_loaders.py::test_FileLoader_with_watcher_errors
1.20s call     tests/test_rooms.py::test_manual_save_with_pending_autosave_should_cancel_autosave
0.60s call     tests/test_handlers.py::test_fork_handler
0.50s call     tests/test_rooms.py::test_manual_save_should_execute_immediately_even_with_long_delay
0.40s call     tests/test_rooms.py::test_autosave_should_still_have_delay
0.22s call     tests/test_handlers.py::test_room_handler_doc_client_should_cleanup_room_file
0.18s call     tests/test_app.py::test_get_document_notebook[True]
0.16s call     tests/test_app.py::test_get_document_notebook[False]
=========================== short test summary info ============================
FAILED ../../../../nix/store/2bk1h75shkhqy61434hbdqhbxl4qprjz-source/tests/test_handlers.py::test_room_handler_doc_client_should_emit_awareness_event - AssertionError: assert 1 == 2
================= 1 failed, 50 passed, 1 deselected in 12.09s ==================</pre>

python314Packages.jupyter-collaboration
<pre>DEBUG    ServerApp:manager.py:431 jupyter_server_fileid | extension app &#x27;jupyter_server_fileid&#x27; stopping
DEBUG    ServerApp:manager.py:433 jupyter_server_fileid | extension app &#x27;jupyter_server_fileid&#x27; stopped
DEBUG    ServerApp:manager.py:431 jupyter_server_terminals | extension app &#x27;jupyter_server_terminals&#x27; stopping
DEBUG    ServerApp:manager.py:433 jupyter_server_terminals | extension app &#x27;jupyter_server_terminals&#x27; stopped
DEBUG    ServerApp:manager.py:431 jupyter_server_ydoc | extension app &#x27;jupyter_server_ydoc&#x27; stopping
DEBUG    ServerApp:manager.py:433 jupyter_server_ydoc | extension app &#x27;jupyter_server_ydoc&#x27; stopped
============================= slowest 10 durations =============================
2.65s call     tests/test_handlers.py::test_room_handler_doc_client_should_stop_file_watcher
1.53s call     tests/test_documents.py::test_dirty
1.50s call     tests/test_loaders.py::test_FileLoader_with_watcher_errors
1.20s call     tests/test_rooms.py::test_manual_save_with_pending_autosave_should_cancel_autosave
0.60s call     tests/test_handlers.py::test_fork_handler
0.50s call     tests/test_rooms.py::test_manual_save_should_execute_immediately_even_with_long_delay
0.40s call     tests/test_rooms.py::test_autosave_should_still_have_delay
0.22s call     tests/test_handlers.py::test_room_handler_doc_client_should_cleanup_room_file
0.18s call     tests/test_app.py::test_get_document_notebook[True]
0.15s call     tests/test_rooms.py::test_should_save_content_when_at_least_one_client_has_autosave_enabled
=========================== short test summary info ============================
FAILED ../../../../nix/store/2bk1h75shkhqy61434hbdqhbxl4qprjz-source/tests/test_handlers.py::test_room_handler_doc_client_should_emit_awareness_event - AssertionError: assert 1 == 2
================= 1 failed, 50 passed, 1 deselected in 11.95s ==================</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist
- python314Packages.jupyter-collaboration
- python314Packages.jupyter-collaboration.dist

  :white_check_mark: 34 packages built:

- openllm
- openllm.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist
- python313Packages.fireworks-ai
- python313Packages.fireworks-ai.dist
- python313Packages.fish-audio-sdk
- python313Packages.fish-audio-sdk.dist
- python313Packages.httpx-ws
- python313Packages.httpx-ws.dist
- python313Packages.jupyter-server-ydoc
- python313Packages.jupyter-server-ydoc.dist
- python313Packages.langchain-fireworks
- python313Packages.langchain-fireworks.dist
- python313Packages.lmstudio
- python313Packages.lmstudio.dist
- python313Packages.outlines
- python313Packages.outlines.dist
- python313Packages.pycrdt-websocket
- python313Packages.pycrdt-websocket.dist
- python314Packages.fireworks-ai
- python314Packages.fireworks-ai.dist
- python314Packages.fish-audio-sdk
- python314Packages.fish-audio-sdk.dist
- python314Packages.httpx-ws
- python314Packages.httpx-ws.dist
- python314Packages.jupyter-server-ydoc
- python314Packages.jupyter-server-ydoc.dist
- python314Packages.langchain-fireworks
- python314Packages.langchain-fireworks.dist
- python314Packages.lmstudio
- python314Packages.lmstudio.dist
- python314Packages.pycrdt-websocket
- python314Packages.pycrdt-websocket.dist

---

Error logs: `aarch64-darwin`

python313Packages.jupyter-collaboration
<pre>DEBUG    ServerApp:manager.py:431 jupyter_server_fileid | extension app &#x27;jupyter_server_fileid&#x27; stopping
DEBUG    ServerApp:manager.py:433 jupyter_server_fileid | extension app &#x27;jupyter_server_fileid&#x27; stopped
DEBUG    ServerApp:manager.py:431 jupyter_server_terminals | extension app &#x27;jupyter_server_terminals&#x27; stopping
DEBUG    ServerApp:manager.py:433 jupyter_server_terminals | extension app &#x27;jupyter_server_terminals&#x27; stopped
DEBUG    ServerApp:manager.py:431 jupyter_server_ydoc | extension app &#x27;jupyter_server_ydoc&#x27; stopping
DEBUG    ServerApp:manager.py:433 jupyter_server_ydoc | extension app &#x27;jupyter_server_ydoc&#x27; stopped
============================= slowest 10 durations =============================
2.66s call     tests/test_handlers.py::test_room_handler_doc_client_should_stop_file_watcher
1.56s call     tests/test_documents.py::test_dirty
1.51s call     tests/test_loaders.py::test_FileLoader_with_watcher_errors
1.21s call     tests/test_rooms.py::test_manual_save_with_pending_autosave_should_cancel_autosave
0.77s call     tests/test_handlers.py::test_fork_handler
0.51s call     tests/test_rooms.py::test_manual_save_should_execute_immediately_even_with_long_delay
0.41s call     tests/test_rooms.py::test_autosave_should_still_have_delay
0.36s call     tests/test_handlers.py::test_room_handler_doc_client_should_cleanup_room_file
0.22s call     tests/test_app.py::test_get_document_notebook[True]
0.17s call     tests/test_app.py::test_get_document_file_copy_is_independent
=========================== short test summary info ============================
FAILED ../../../../../store/2bk1h75shkhqy61434hbdqhbxl4qprjz-source/tests/test_handlers.py::test_room_handler_doc_client_should_emit_awareness_event - AssertionError: assert 1 == 2
================= 1 failed, 50 passed, 1 deselected in 13.07s ==================</pre>

python314Packages.jupyter-collaboration
<pre>DEBUG    ServerApp:manager.py:431 jupyter_server_fileid | extension app &#x27;jupyter_server_fileid&#x27; stopping
DEBUG    ServerApp:manager.py:433 jupyter_server_fileid | extension app &#x27;jupyter_server_fileid&#x27; stopped
DEBUG    ServerApp:manager.py:431 jupyter_server_terminals | extension app &#x27;jupyter_server_terminals&#x27; stopping
DEBUG    ServerApp:manager.py:433 jupyter_server_terminals | extension app &#x27;jupyter_server_terminals&#x27; stopped
DEBUG    ServerApp:manager.py:431 jupyter_server_ydoc | extension app &#x27;jupyter_server_ydoc&#x27; stopping
DEBUG    ServerApp:manager.py:433 jupyter_server_ydoc | extension app &#x27;jupyter_server_ydoc&#x27; stopped
============================= slowest 10 durations =============================
2.73s call     tests/test_handlers.py::test_room_handler_doc_client_should_stop_file_watcher
1.56s call     tests/test_documents.py::test_dirty
1.51s call     tests/test_loaders.py::test_FileLoader_with_watcher_errors
1.21s call     tests/test_rooms.py::test_manual_save_with_pending_autosave_should_cancel_autosave
0.71s call     tests/test_handlers.py::test_fork_handler
0.51s call     tests/test_rooms.py::test_manual_save_should_execute_immediately_even_with_long_delay
0.41s call     tests/test_rooms.py::test_autosave_should_still_have_delay
0.31s call     tests/test_handlers.py::test_room_handler_doc_client_should_cleanup_room_file
0.23s setup    tests/test_app.py::test_default_settings
0.23s call     tests/test_app.py::test_get_document_notebook[True]
=========================== short test summary info ============================
FAILED ../../../../../store/2bk1h75shkhqy61434hbdqhbxl4qprjz-source/tests/test_handlers.py::test_room_handler_doc_client_should_emit_awareness_event - AssertionError: assert 1 == 2
================= 1 failed, 50 passed, 1 deselected in 35.33s ==================</pre>
