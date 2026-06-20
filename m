From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pycrdt: 0.13.1 -> 0.14.1
Date: Sat, 20 Jun 2026 06:46:17 +0000
Message-ID: <533199.c4756764047@nixpkgs.nixlore.dev>
In-Reply-To: <533199@nixpkgs.nixlore.dev>
References: <533199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533199#issuecomment-4756764047
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 533199`
Commit: `80308011c7ea48fd14ebd02a10a12601a536073d`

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
================= 32 failed, 21 passed, 1 deselected in 7.68s ==================
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-316&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/affsi59bvh5w7rfg0blcx7m4ixbf1zz9-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-325&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/affsi59bvh5w7rfg0blcx7m4ixbf1zz9-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-334&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/affsi59bvh5w7rfg0blcx7m4ixbf1zz9-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-343&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/affsi59bvh5w7rfg0blcx7m4ixbf1zz9-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-346&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/affsi59bvh5w7rfg0blcx7m4ixbf1zz9-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;</pre>

python314Packages.jupyter-collaboration
<pre>Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-310&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/iqa4hghxvy0hbdal6jqapd9ll1b3bd18-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-319&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/iqa4hghxvy0hbdal6jqapd9ll1b3bd18-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-325&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/iqa4hghxvy0hbdal6jqapd9ll1b3bd18-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-328&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/iqa4hghxvy0hbdal6jqapd9ll1b3bd18-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-331&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/iqa4hghxvy0hbdal6jqapd9ll1b3bd18-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-334&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/iqa4hghxvy0hbdal6jqapd9ll1b3bd18-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-337&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/iqa4hghxvy0hbdal6jqapd9ll1b3bd18-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-340&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/iqa4hghxvy0hbdal6jqapd9ll1b3bd18-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-343&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/iqa4hghxvy0hbdal6jqapd9ll1b3bd18-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-346&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/iqa4hghxvy0hbdal6jqapd9ll1b3bd18-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;</pre>
