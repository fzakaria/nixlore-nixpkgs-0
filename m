From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycrdt: 0.14.1 -> 0.14.2
Date: Fri, 31 Jul 2026 15:34:42 +0000
Message-ID: <545254.c5144643754@nixpkgs.nixlore.dev>
In-Reply-To: <545254@nixpkgs.nixlore.dev>
References: <545254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545254#issuecomment-5144643754
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 545254`
Commit: `3110e744a14edb60fffbd309bcf8738256918fee`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.jupyter-collaboration
- python314Packages.jupyter-collaboration

  :white_check_mark: 12 packages built:

- lasuite-docs
- open-webui
- python313Packages.jupyter-server-ydoc
- python313Packages.jupyter-ydoc
- python313Packages.pycrdt
- python313Packages.pycrdt-store
- python313Packages.pycrdt-websocket
- python314Packages.jupyter-server-ydoc
- python314Packages.jupyter-ydoc
- python314Packages.pycrdt
- python314Packages.pycrdt-store
- python314Packages.pycrdt-websocket

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.jupyter-collaboration
- python314Packages.jupyter-collaboration

  :white_check_mark: 12 packages built:

- lasuite-docs
- open-webui
- python313Packages.jupyter-server-ydoc
- python313Packages.jupyter-ydoc
- python313Packages.pycrdt
- python313Packages.pycrdt-store
- python313Packages.pycrdt-websocket
- python314Packages.jupyter-server-ydoc
- python314Packages.jupyter-ydoc
- python314Packages.pycrdt
- python314Packages.pycrdt-store
- python314Packages.pycrdt-websocket

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.jupyter-collaboration
- python314Packages.jupyter-collaboration

  :white_check_mark: 10 packages built:

- python313Packages.jupyter-server-ydoc
- python313Packages.jupyter-ydoc
- python313Packages.pycrdt
- python313Packages.pycrdt-store
- python313Packages.pycrdt-websocket
- python314Packages.jupyter-server-ydoc
- python314Packages.jupyter-ydoc
- python314Packages.pycrdt
- python314Packages.pycrdt-store
- python314Packages.pycrdt-websocket

---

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
================= 32 failed, 21 passed, 1 deselected in 12.14s =================
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-316&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/pzc2icr8xyvjcc1xrbkn6f02iyhf5sjj-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-325&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/pzc2icr8xyvjcc1xrbkn6f02iyhf5sjj-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-334&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/pzc2icr8xyvjcc1xrbkn6f02iyhf5sjj-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-343&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/pzc2icr8xyvjcc1xrbkn6f02iyhf5sjj-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-346&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/pzc2icr8xyvjcc1xrbkn6f02iyhf5sjj-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;</pre>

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
================= 32 failed, 21 passed, 1 deselected in 12.12s =================
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-310&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/750gc8xykw9pa0v9cg621c253czw952x-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-319&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/750gc8xykw9pa0v9cg621c253czw952x-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-328&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/750gc8xykw9pa0v9cg621c253czw952x-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-337&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/750gc8xykw9pa0v9cg621c253czw952x-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-346&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/750gc8xykw9pa0v9cg621c253czw952x-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;</pre>

---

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
================= 32 failed, 21 passed, 1 deselected in 4.31s ==================
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-316&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/xyqpvx0rrpk2vp99lccyqvrnnafi1x6p-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-325&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/xyqpvx0rrpk2vp99lccyqvrnnafi1x6p-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-334&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/xyqpvx0rrpk2vp99lccyqvrnnafi1x6p-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-343&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/xyqpvx0rrpk2vp99lccyqvrnnafi1x6p-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-346&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/xyqpvx0rrpk2vp99lccyqvrnnafi1x6p-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;</pre>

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
================= 32 failed, 21 passed, 1 deselected in 4.55s ==================
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-310&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/d2sa53rnbzccq970q98ck4hcsbq8kw9q-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-319&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/d2sa53rnbzccq970q98ck4hcsbq8kw9q-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-328&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/d2sa53rnbzccq970q98ck4hcsbq8kw9q-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-337&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/d2sa53rnbzccq970q98ck4hcsbq8kw9q-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-346&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/d2sa53rnbzccq970q98ck4hcsbq8kw9q-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;</pre>

---

python313Packages.jupyter-collaboration
<pre>FAILED ../../../../../../../store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_manual_save_should_work_when_save_delay_is_none_and_save_now_is_true - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../../../../store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_on_outofband_change_skips_aset_when_content_unchanged - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../../../../store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_on_outofband_change_calls_aset_when_content_changed - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../../../../store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_save_oob_skips_aset_when_content_unchanged - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../../../../store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_save_oob_calls_aset_when_content_changed - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
================= 32 failed, 21 passed, 1 deselected in 2.67s ==================
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-289&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/gp6ddq422ncvkbpczn5rkwmfvvknjyy2-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-313&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/gp6ddq422ncvkbpczn5rkwmfvvknjyy2-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-322&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/gp6ddq422ncvkbpczn5rkwmfvvknjyy2-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-331&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/gp6ddq422ncvkbpczn5rkwmfvvknjyy2-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-340&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/gp6ddq422ncvkbpczn5rkwmfvvknjyy2-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-343&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/gp6ddq422ncvkbpczn5rkwmfvvknjyy2-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-346&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/gp6ddq422ncvkbpczn5rkwmfvvknjyy2-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;</pre>

python314Packages.jupyter-collaboration
<pre>FAILED ../../../../../../../store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_manual_save_should_not_have_delay - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../../../../store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_manual_save_with_pending_autosave_should_cancel_autosave - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../../../../store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_manual_save_should_execute_immediately_even_with_long_delay - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../../../../store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_autosave_should_still_have_delay - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../../../../store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_manual_save_should_work_when_save_delay_is_none_and_save_now_is_true - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../../../../store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_on_outofband_change_skips_aset_when_content_unchanged - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../../../../store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_on_outofband_change_calls_aset_when_content_changed - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../../../../store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_save_oob_skips_aset_when_content_unchanged - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../../../../store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_save_oob_calls_aset_when_content_changed - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
================= 32 failed, 21 passed, 1 deselected in 2.74s ==================
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-316&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/sv5rk1pc68c9mbfs8bjr7pdcp45far46-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-325&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/sv5rk1pc68c9mbfs8bjr7pdcp45far46-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-334&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/sv5rk1pc68c9mbfs8bjr7pdcp45far46-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-343&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/sv5rk1pc68c9mbfs8bjr7pdcp45far46-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-346&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/sv5rk1pc68c9mbfs8bjr7pdcp45far46-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;</pre>
