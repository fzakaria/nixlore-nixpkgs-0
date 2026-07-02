From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycrdt-websocket: 0.16.3 -> 0.16.4
Date: Thu, 02 Jul 2026 11:11:13 +0000
Message-ID: <530846.c4865057006@nixpkgs.nixlore.dev>
In-Reply-To: <530846@nixpkgs.nixlore.dev>
References: <530846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530846#issuecomment-4865057006
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 530846`
Commit: `d2c1292c7f0b08bf2b13be470a92912988688a54`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.jupyter-collaboration
- python314Packages.jupyter-collaboration

  :white_check_mark: 4 packages built:

- python313Packages.jupyter-server-ydoc
- python313Packages.pycrdt-websocket
- python314Packages.jupyter-server-ydoc
- python314Packages.pycrdt-websocket

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.jupyter-collaboration
- python314Packages.jupyter-collaboration

  :white_check_mark: 4 packages built:

- python313Packages.jupyter-server-ydoc
- python313Packages.pycrdt-websocket
- python314Packages.jupyter-server-ydoc
- python314Packages.pycrdt-websocket

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.jupyter-collaboration
- python314Packages.jupyter-collaboration

  :white_check_mark: 4 packages built:

- python313Packages.jupyter-server-ydoc
- python313Packages.pycrdt-websocket
- python314Packages.jupyter-server-ydoc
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
================= 32 failed, 21 passed, 1 deselected in 10.71s =================
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-316&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/2h1qwipmbialkb8hszvdfydzqbawxqpw-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-325&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/2h1qwipmbialkb8hszvdfydzqbawxqpw-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-334&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/2h1qwipmbialkb8hszvdfydzqbawxqpw-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-343&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/2h1qwipmbialkb8hszvdfydzqbawxqpw-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-346&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/2h1qwipmbialkb8hszvdfydzqbawxqpw-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;</pre>

python314Packages.jupyter-collaboration
<pre>Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-310&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/28h92bs952saan7lvi23ad75lnm2j72p-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-319&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/28h92bs952saan7lvi23ad75lnm2j72p-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-325&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/28h92bs952saan7lvi23ad75lnm2j72p-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-328&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/28h92bs952saan7lvi23ad75lnm2j72p-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-331&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/28h92bs952saan7lvi23ad75lnm2j72p-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-334&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/28h92bs952saan7lvi23ad75lnm2j72p-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-337&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/28h92bs952saan7lvi23ad75lnm2j72p-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-340&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/28h92bs952saan7lvi23ad75lnm2j72p-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-343&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/28h92bs952saan7lvi23ad75lnm2j72p-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-346&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/28h92bs952saan7lvi23ad75lnm2j72p-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;</pre>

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
================= 32 failed, 21 passed, 1 deselected in 4.33s ==================
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-316&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/qaqp1hn5m7yhbh5ya0dgnqfca6dpxfp3-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-325&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/qaqp1hn5m7yhbh5ya0dgnqfca6dpxfp3-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-334&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/qaqp1hn5m7yhbh5ya0dgnqfca6dpxfp3-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-343&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/qaqp1hn5m7yhbh5ya0dgnqfca6dpxfp3-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-346&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/qaqp1hn5m7yhbh5ya0dgnqfca6dpxfp3-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;</pre>

python314Packages.jupyter-collaboration
<pre>Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-310&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/6mqhpa6sllpz6xp9rx0yghj93wv9apr0-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-319&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/6mqhpa6sllpz6xp9rx0yghj93wv9apr0-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-325&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/6mqhpa6sllpz6xp9rx0yghj93wv9apr0-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-328&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/6mqhpa6sllpz6xp9rx0yghj93wv9apr0-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-331&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/6mqhpa6sllpz6xp9rx0yghj93wv9apr0-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-334&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/6mqhpa6sllpz6xp9rx0yghj93wv9apr0-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-337&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/6mqhpa6sllpz6xp9rx0yghj93wv9apr0-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-340&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/6mqhpa6sllpz6xp9rx0yghj93wv9apr0-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-343&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/6mqhpa6sllpz6xp9rx0yghj93wv9apr0-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-346&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/6mqhpa6sllpz6xp9rx0yghj93wv9apr0-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;</pre>

---

python313Packages.jupyter-collaboration
<pre>FAILED ../../../../../../../store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_manual_save_should_not_have_delay - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../../../../store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_manual_save_with_pending_autosave_should_cancel_autosave - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../../../../store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_manual_save_should_execute_immediately_even_with_long_delay - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../../../../store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_autosave_should_still_have_delay - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../../../../store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_manual_save_should_work_when_save_delay_is_none_and_save_now_is_true - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../../../../store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_on_outofband_change_skips_aset_when_content_unchanged - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../../../../store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_on_outofband_change_calls_aset_when_content_changed - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../../../../store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_save_oob_skips_aset_when_content_unchanged - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../../../../store/gwxq0axq4d7csz3sv929w3463avcnmy8-source/tests/test_rooms.py::test_save_oob_calls_aset_when_content_changed - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
================= 32 failed, 21 passed, 1 deselected in 2.73s ==================
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-316&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/b2ia5wcl7f0lnk4176cjip4nkcwv1bpq-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-325&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/b2ia5wcl7f0lnk4176cjip4nkcwv1bpq-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-334&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/b2ia5wcl7f0lnk4176cjip4nkcwv1bpq-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-343&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/b2ia5wcl7f0lnk4176cjip4nkcwv1bpq-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-346&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/b2ia5wcl7f0lnk4176cjip4nkcwv1bpq-python3.13-jupyter-server-ydoc-2.4.0/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;</pre>

python314Packages.jupyter-collaboration
<pre>Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-316&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/riw8g43l6qzbd8awiqibx5d1zcsn78mh-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-322&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/riw8g43l6qzbd8awiqibx5d1zcsn78mh-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-325&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/riw8g43l6qzbd8awiqibx5d1zcsn78mh-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-328&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/riw8g43l6qzbd8awiqibx5d1zcsn78mh-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-331&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/riw8g43l6qzbd8awiqibx5d1zcsn78mh-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-334&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/riw8g43l6qzbd8awiqibx5d1zcsn78mh-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-337&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/riw8g43l6qzbd8awiqibx5d1zcsn78mh-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-340&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/riw8g43l6qzbd8awiqibx5d1zcsn78mh-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-343&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/riw8g43l6qzbd8awiqibx5d1zcsn78mh-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-346&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/riw8g43l6qzbd8awiqibx5d1zcsn78mh-python3.14-jupyter-server-ydoc-2.4.0/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;</pre>
