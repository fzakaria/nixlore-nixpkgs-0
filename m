From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.httpx-ws: 0.8.2 -> 0.9.0
Date: Sun, 16 Aug 2026 07:37:53 +0000
Message-ID: <446789.c5306354798@nixpkgs.nixlore.dev>
In-Reply-To: <446789@nixpkgs.nixlore.dev>
References: <446789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446789#issuecomment-5306354798
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446789`
Commit: `09005180578e6e770aca5704c2862b92332515a8`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- python313Packages.jupyter-collaboration
- python313Packages.torchrl
- python314Packages.jupyter-collaboration

  :white_check_mark: 15 packages built:

- python313Packages.fish-audio-sdk
- python313Packages.httpx-ws
- python313Packages.jupyter-server-ydoc
- python313Packages.kserve
- python313Packages.lmstudio
- python313Packages.outlines
- python313Packages.pycrdt-websocket
- python313Packages.vllm
- python314Packages.fish-audio-sdk
- python314Packages.httpx-ws
- python314Packages.jupyter-server-ydoc
- python314Packages.lmstudio
- python314Packages.pycrdt-websocket
- tests.home-assistant-components.fish_audio
- vllm

---

Error logs: `x86_64-linux`

python313Packages.jupyter-collaboration
<pre>FAILED ../../../../nix/store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_manual_save_should_not_have_delay - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../nix/store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_manual_save_with_pending_autosave_should_cancel_autosave - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../nix/store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_manual_save_should_execute_immediately_even_with_long_delay - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../nix/store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_autosave_should_still_have_delay - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../nix/store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_manual_save_should_work_when_save_delay_is_none_and_save_now_is_true - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../nix/store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_on_outofband_change_skips_aset_when_content_unchanged - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../nix/store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_on_outofband_change_calls_aset_when_content_changed - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../nix/store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_save_oob_skips_aset_when_content_unchanged - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../nix/store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_save_oob_calls_aset_when_content_changed - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
================= 32 failed, 21 passed, 1 deselected in 9.27s ==================
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-317&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/1rsmdz4wa20kxj8qmmyy8jjpkg3d5w16-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-326&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/1rsmdz4wa20kxj8qmmyy8jjpkg3d5w16-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-335&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/1rsmdz4wa20kxj8qmmyy8jjpkg3d5w16-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-344&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/1rsmdz4wa20kxj8qmmyy8jjpkg3d5w16-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-347&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/1rsmdz4wa20kxj8qmmyy8jjpkg3d5w16-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;</pre>

python313Packages.torchrl
<pre>XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_menagerie_ur5e_when_available - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
XFAIL test/libs/test_mujoco.py::TestMujoco::test_cube_bowl_urscript_macro_smoke - CubeBowlEnv requires TORCHRL_MUJOCO_MENAGERIE_PATH for Menagerie assets.
FAILED test/test_collectors.py::TestAsyncCollection::test_start_update_policy[None-MultiAsyncCollector--1] - RuntimeError: RB is empty
FAILED test/test_collectors.py::TestAsyncCollection::test_start_update_policy[None-MultiAsyncCollector-1000000000] - RuntimeError: RB is empty
FAILED test/test_collectors.py::TestAsyncCollection::test_start_update_policy[None-MultiSyncCollector--1] - RuntimeError: RB is empty
FAILED test/test_collectors.py::TestAsyncCollection::test_start_update_policy[None-MultiSyncCollector-1000000000] - RuntimeError: RB is empty
FAILED test/test_collectors.py::TestAsyncCollection::test_start_update_policy[MultiProcessWeightSyncScheme-MultiAsyncCollector--1] - RuntimeError: RB is empty
FAILED test/test_collectors.py::TestAsyncCollection::test_start_update_policy[MultiProcessWeightSyncScheme-MultiAsyncCollector-1000000000] - RuntimeError: RB is empty
FAILED test/test_collectors.py::TestAsyncCollection::test_start_update_policy[MultiProcessWeightSyncScheme-MultiSyncCollector--1] - RuntimeError: RB is empty
FAILED test/test_collectors.py::TestAsyncCollection::test_start_update_policy[MultiProcessWeightSyncScheme-MultiSyncCollector-1000000000] - RuntimeError: RB is empty
FAILED test/test_collectors.py::TestAsyncCollection::test_start_update_policy[SharedMemWeightSyncScheme-MultiAsyncCollector--1] - RuntimeError: RB is empty
FAILED test/test_collectors.py::TestAsyncCollection::test_start_update_policy[SharedMemWeightSyncScheme-MultiAsyncCollector-1000000000] - RuntimeError: RB is empty
FAILED test/test_collectors.py::TestAsyncCollection::test_start_update_policy[SharedMemWeightSyncScheme-MultiSyncCollector--1] - RuntimeError: RB is empty
FAILED test/test_collectors.py::TestAsyncCollection::test_start_update_policy[SharedMemWeightSyncScheme-MultiSyncCollector-1000000000] - RuntimeError: RB is empty
FAILED test/test_distributed.py::TestDistributedCollector::test_collector_shutdown_clears_python_processes[False] - AssertionError: Leaked python processes detected after collector.shutdown().
FAILED test/test_distributed.py::TestDistributedCollector::test_collector_shutdown_clears_python_processes[True] - AssertionError: Leaked python processes detected after collector.shutdown().
FAILED test/test_distributed.py::TestDistributedCollector::test_distributed_collector_class[MultiSyncCollector] - RuntimeError: Error with stack Traceback (most recent call last):
FAILED test/test_distributed.py::TestDistributedCollector::test_distributed_collector_class[MultiAsyncCollector] - RuntimeError: Error with stack Traceback (most recent call last):
= 16 failed, 22847 passed, 3316 skipped, 2560 deselected, 7 xfailed, 43120 warnings, 36 rerun in 9812.63s (2:43:32) =
&lt;sys&gt;:0: DeprecationWarning: builtin type swigvarlink has no __module__ attribute</pre>

python314Packages.jupyter-collaboration
<pre>FAILED ../../../../nix/store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_manual_save_should_not_have_delay - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../nix/store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_manual_save_with_pending_autosave_should_cancel_autosave - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../nix/store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_manual_save_should_execute_immediately_even_with_long_delay - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../nix/store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_autosave_should_still_have_delay - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../nix/store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_manual_save_should_work_when_save_delay_is_none_and_save_now_is_true - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../nix/store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_on_outofband_change_skips_aset_when_content_unchanged - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../nix/store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_on_outofband_change_calls_aset_when_content_changed - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../nix/store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_save_oob_skips_aset_when_content_unchanged - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../nix/store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_save_oob_calls_aset_when_content_changed - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
================= 32 failed, 21 passed, 1 deselected in 8.01s ==================
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-310&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/smp9g1pr9qqrxbls0b2hf6qhgfkn6rsi-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-319&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/smp9g1pr9qqrxbls0b2hf6qhgfkn6rsi-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-328&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/smp9g1pr9qqrxbls0b2hf6qhgfkn6rsi-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-337&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/smp9g1pr9qqrxbls0b2hf6qhgfkn6rsi-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-346&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/smp9g1pr9qqrxbls0b2hf6qhgfkn6rsi-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;</pre>
