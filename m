From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycrdt-websocket: 0.16.3 -> 0.16.4
Date: Thu, 11 Jun 2026 21:15:52 +0000
Message-ID: <530846.c4685160780@nixpkgs.nixlore.dev>
In-Reply-To: <530846@nixpkgs.nixlore.dev>
References: <530846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530846#issuecomment-4685160780
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 530846`
Commit: `8199dd5ae4bd48212bc646e9fb99d3601776497d`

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
### `x86_64-darwin`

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
<pre>FAILED ../../../../nix/store/hlp9ybhrxdfq8zjxr4z0pqjp7bvh8rfg-source/tests/test_rooms.py::test_manual_save_should_work_when_save_delay_is_none_and_save_now_is_true - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../nix/store/hlp9ybhrxdfq8zjxr4z0pqjp7bvh8rfg-source/tests/test_rooms.py::test_on_outofband_change_skips_aset_when_content_unchanged - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../nix/store/hlp9ybhrxdfq8zjxr4z0pqjp7bvh8rfg-source/tests/test_rooms.py::test_on_outofband_change_calls_aset_when_content_changed - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../nix/store/hlp9ybhrxdfq8zjxr4z0pqjp7bvh8rfg-source/tests/test_rooms.py::test_save_oob_skips_aset_when_content_unchanged - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../nix/store/hlp9ybhrxdfq8zjxr4z0pqjp7bvh8rfg-source/tests/test_rooms.py::test_save_oob_calls_aset_when_content_changed - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
================= 33 failed, 21 passed, 1 deselected in 2.95s ==================
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-291&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/7rzzgjcd2x78zp8zasjd5spnp5x1g4i2-python3.13-jupyter-server-ydoc-2.4.1/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-315&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/7rzzgjcd2x78zp8zasjd5spnp5x1g4i2-python3.13-jupyter-server-ydoc-2.4.1/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-324&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/7rzzgjcd2x78zp8zasjd5spnp5x1g4i2-python3.13-jupyter-server-ydoc-2.4.1/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-333&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/7rzzgjcd2x78zp8zasjd5spnp5x1g4i2-python3.13-jupyter-server-ydoc-2.4.1/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-342&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/7rzzgjcd2x78zp8zasjd5spnp5x1g4i2-python3.13-jupyter-server-ydoc-2.4.1/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-345&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/7rzzgjcd2x78zp8zasjd5spnp5x1g4i2-python3.13-jupyter-server-ydoc-2.4.1/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-348&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/7rzzgjcd2x78zp8zasjd5spnp5x1g4i2-python3.13-jupyter-server-ydoc-2.4.1/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;</pre>

python314Packages.jupyter-collaboration
<pre>Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-318&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/fgyp6gd8m3jpiybkjx814yga9z3fk7l5-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-324&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/fgyp6gd8m3jpiybkjx814yga9z3fk7l5-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-327&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/fgyp6gd8m3jpiybkjx814yga9z3fk7l5-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-330&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/fgyp6gd8m3jpiybkjx814yga9z3fk7l5-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-333&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/fgyp6gd8m3jpiybkjx814yga9z3fk7l5-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-336&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/fgyp6gd8m3jpiybkjx814yga9z3fk7l5-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-339&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/fgyp6gd8m3jpiybkjx814yga9z3fk7l5-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-342&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/fgyp6gd8m3jpiybkjx814yga9z3fk7l5-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-345&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/fgyp6gd8m3jpiybkjx814yga9z3fk7l5-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-348&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/fgyp6gd8m3jpiybkjx814yga9z3fk7l5-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;</pre>

---

python313Packages.jupyter-collaboration
<pre>DEBUG    ServerApp:application.py:195 Searching [&#x27;/build/pytest-of-nixbld/pytest-0/test_get_document_file_True_0/config&#x27;, &#x27;/build/pytest-of-nixbld/pytest-0/test_get_document_file_True_0/env/etc/jupyter&#x27;, &#x27;/build/pytest-of-nixbld/pytest-0/test_get_document_file_True_0/etc/jupyter&#x27;] for config files
DEBUG    ServerApp:application.py:908 Looking for jupyter_config in /build/pytest-of-nixbld/pytest-0/test_get_document_file_True_0/etc/jupyter
DEBUG    ServerApp:application.py:908 Looking for jupyter_config in /build/pytest-of-nixbld/pytest-0/test_get_document_file_True_0/env/etc/jupyter
DEBUG    ServerApp:application.py:908 Looking for jupyter_config in /build/pytest-of-nixbld/pytest-0/test_get_document_file_True_0/config
DEBUG    ServerApp:application.py:908 Looking for jupyter_server_config in /build/pytest-of-nixbld/pytest-0/test_get_document_file_True_0/etc/jupyter
DEBUG    ServerApp:application.py:908 Looking for jupyter_server_config in /build/pytest-of-nixbld/pytest-0/test_get_document_file_True_0/env/etc/jupyter
DEBUG    ServerApp:application.py:908 Looking for jupyter_server_config in /build/pytest-of-nixbld/pytest-0/test_get_document_file_True_0/config
DEBUG    ServerApp:config_manager.py:98 Paths used for configuration of jupyter_server_config:
        /build/pytest-of-nixbld/pytest-0/test_get_document_file_True_0/etc/jupyter/jupyter_server_config.json
DEBUG    ServerApp:config_manager.py:98 Paths used for configuration of jupyter_server_config:
        /build/pytest-of-nixbld/pytest-0/test_get_document_file_True_0/env/etc/jupyter/jupyter_server_config.json
DEBUG    ServerApp:config_manager.py:98 Paths used for configuration of jupyter_server_config:
        /build/pytest-of-nixbld/pytest-0/test_get_document_file_True_0/config/jupyter_server_config.json
INFO     ServerApp:serverapp.py:3087 Serving notebooks from local directory: /build/pytest-of-nixbld/pytest-0/test_get_document_file_True_0/root_dir
INFO     ServerApp:serverapp.py:3087 Jupyter Server 2.17.0 is running at:
INFO     ServerApp:serverapp.py:3087 http://localhost:37613/a%40b/
INFO     ServerApp:serverapp.py:3087     http://127.0.0.1:37613/a%40b/
INFO     ServerApp:serverapp.py:3088 Use Control-C to stop this server and shut down all kernels (twice to skip confirmation).
--------------------------- Captured stderr teardown ---------------------------
[I 2026-06-11 21:13:58.982 YDocExtension] Deleting all</pre>

python314Packages.jupyter-collaboration
<pre>Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-318&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/lmq67zd2vgd8mkqjkrrl477njzgvl8vi-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-324&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/lmq67zd2vgd8mkqjkrrl477njzgvl8vi-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-327&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/lmq67zd2vgd8mkqjkrrl477njzgvl8vi-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-330&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/lmq67zd2vgd8mkqjkrrl477njzgvl8vi-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-333&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/lmq67zd2vgd8mkqjkrrl477njzgvl8vi-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-336&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/lmq67zd2vgd8mkqjkrrl477njzgvl8vi-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-339&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/lmq67zd2vgd8mkqjkrrl477njzgvl8vi-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-342&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/lmq67zd2vgd8mkqjkrrl477njzgvl8vi-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-345&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/lmq67zd2vgd8mkqjkrrl477njzgvl8vi-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-348&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/lmq67zd2vgd8mkqjkrrl477njzgvl8vi-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;</pre>

---

python313Packages.jupyter-collaboration
<pre>FAILED ../../../../../../../store/hlp9ybhrxdfq8zjxr4z0pqjp7bvh8rfg-source/tests/test_rooms.py::test_manual_save_should_work_when_save_delay_is_none_and_save_now_is_true - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../../../../store/hlp9ybhrxdfq8zjxr4z0pqjp7bvh8rfg-source/tests/test_rooms.py::test_on_outofband_change_skips_aset_when_content_unchanged - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../../../../store/hlp9ybhrxdfq8zjxr4z0pqjp7bvh8rfg-source/tests/test_rooms.py::test_on_outofband_change_calls_aset_when_content_changed - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../../../../store/hlp9ybhrxdfq8zjxr4z0pqjp7bvh8rfg-source/tests/test_rooms.py::test_save_oob_skips_aset_when_content_unchanged - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
FAILED ../../../../../../../store/hlp9ybhrxdfq8zjxr4z0pqjp7bvh8rfg-source/tests/test_rooms.py::test_save_oob_calls_aset_when_content_changed - TypeError: UndoManager.__init__() got an unexpected keyword argument &#x27;doc&#x27;
================= 33 failed, 21 passed, 1 deselected in 5.96s ==================
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-292&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/w31ch1lf57j74zzv0gy9f3lisavi2wab-python3.13-jupyter-server-ydoc-2.4.1/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-316&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/w31ch1lf57j74zzv0gy9f3lisavi2wab-python3.13-jupyter-server-ydoc-2.4.1/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-325&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/w31ch1lf57j74zzv0gy9f3lisavi2wab-python3.13-jupyter-server-ydoc-2.4.1/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-334&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/w31ch1lf57j74zzv0gy9f3lisavi2wab-python3.13-jupyter-server-ydoc-2.4.1/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-343&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/w31ch1lf57j74zzv0gy9f3lisavi2wab-python3.13-jupyter-server-ydoc-2.4.1/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-346&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/w31ch1lf57j74zzv0gy9f3lisavi2wab-python3.13-jupyter-server-ydoc-2.4.1/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-349&#x27; coro=&lt;FileLoader._watch_file() running at /nix/store/w31ch1lf57j74zzv0gy9f3lisavi2wab-python3.13-jupyter-server-ydoc-2.4.1/lib/python3.13/site-packages/jupyter_server_ydoc/loaders.py:229&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;</pre>

python314Packages.jupyter-collaboration
<pre>Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-322&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/8yl1ypkxy16100sidn2dbdkxxpz3yfcr-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-325&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/8yl1ypkxy16100sidn2dbdkxxpz3yfcr-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-328&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/8yl1ypkxy16100sidn2dbdkxxpz3yfcr-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-331&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/8yl1ypkxy16100sidn2dbdkxxpz3yfcr-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-334&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/8yl1ypkxy16100sidn2dbdkxxpz3yfcr-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-337&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/8yl1ypkxy16100sidn2dbdkxxpz3yfcr-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-340&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/8yl1ypkxy16100sidn2dbdkxxpz3yfcr-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-343&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/8yl1ypkxy16100sidn2dbdkxxpz3yfcr-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-346&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/8yl1ypkxy16100sidn2dbdkxxpz3yfcr-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-349&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/8yl1ypkxy16100sidn2dbdkxxpz3yfcr-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;</pre>

---

python313Packages.jupyter-collaboration
<pre>[D 2026-06-11 21:14:12.475 ServerApp] Config changed: {&#x27;ServerApp&#x27;: {&#x27;jpserver_extensions&#x27;: {&#x27;jupyter_server_ydoc&#x27;: True, &#x27;jupyter_server_fileid&#x27;: True, &#x27;jupyter_server_terminals&#x27;: True}, &#x27;token&#x27;: &#x27;&#x27;, &#x27;password&#x27;: &#x27;&#x27;, &#x27;disable_check_xsrf&#x27;: True}, &#x27;SQLiteYStore&#x27;: {&#x27;db_path&#x27;: &#x27;/nix/var/nix/builds/nix-72861-900956662/pytest-of-_nixbld13/pytest-0/test_get_document_file_True_0/root_dir/.rtc_test.db&#x27;}, &#x27;BaseFileIdManager&#x27;: {&#x27;root_dir&#x27;: &#x27;/nix/var/nix/builds/nix-72861-900956662/pytest-of-_nixbld13/pytest-0/test_get_document_file_True_0/root_dir&#x27;, &#x27;db_path&#x27;: &#x27;/nix/var/nix/builds/nix-72861-900956662/pytest-of-_nixbld13/pytest-0/test_get_document_file_True_0/root_dir/.fid_test.db&#x27;, &#x27;db_journal_mode&#x27;: &#x27;OFF&#x27;}, &#x27;YDocExtension&#x27;: {&#x27;document_save_delay&#x27;: 1, &#x27;document_cleanup_delay&#x27;: 60}, &#x27;NotebookNotary&#x27;: {&#x27;db_file&#x27;: &#x27;:memory:&#x27;}, &#x27;IdentityProvider&#x27;: {&#x27;token&#x27;: &#x27;&#x27;}}
All authentication is disabled.  Anyone who can connect to this server will be able to run code.
[I 2026-06-11 21:14:12.504 FileIdExtension] Configured File ID manager: ArbitraryFileIdManager
[W 2026-06-11 21:14:12.505 FileIdExtension] Config option `root_dir` not recognized by `ArbitraryFileIdManager`.
[I 2026-06-11 21:14:12.505 FileIdExtension] ArbitraryFileIdManager : Configured root dir: /nix/var/nix/builds/nix-72861-900956662/pytest-of-_nixbld13/pytest-0/test_get_document_file_True_0/root_dir
[I 2026-06-11 21:14:12.505 FileIdExtension] ArbitraryFileIdManager : Configured database path: /nix/var/nix/builds/nix-72861-900956662/pytest-of-_nixbld13/pytest-0/test_get_document_file_True_0/root_dir/.fid_test.db
[I 2026-06-11 21:14:12.506 FileIdExtension] ArbitraryFileIdManager : Successfully connected to database file.
[I 2026-06-11 21:14:12.506 FileIdExtension] ArbitraryFileIdManager : Creating File ID tables and indices with journal_mode = OFF
[I 2026-06-11 21:14:12.507 FileIdExtension] Attached event listeners.
------------------------------ Captured log setup ------------------------------
DEBUG    ServerApp:application.py:195 Searching [&#x27;/nix/var/nix/builds/nix-72861-900956662/pytest-of-_nixbld13/pytest-0/test_get_document_file_True_0/config&#x27;, &#x27;/nix/var/nix/builds/nix-72861-900956662/pytest-of-_nixbld13/pytest-0/test_get_document_file_True_0/env/etc/jupyter&#x27;, &#x27;/nix/var/nix/builds/nix-72861-900956662/pytest-of-_nixbld13/pytest-0/test_get_document_file_True_0/etc/jupyter&#x27;] for config files
DEBUG    ServerApp:application.py:908 Looking for jupyter_config in /nix/var/nix/builds/nix-72861-900956662/pytest-of-_nixbld13/pytest-0/test_get_document_file_True_0/etc/jupyter
DEBUG    ServerApp:application.py:908 Looking for jupyter_config in /nix/var/nix/builds/nix-72861-900956662/pytest-of-_nixbld13/pytest-0/test_get_document_file_True_0/env/etc/jupyter
DEBUG    ServerApp:application.py:908 Looking for jupyter_config in /nix/var/nix/builds/nix-72861-900956662/pytest-of-_nixbld13/pytest-0/test_get_document_file_True_0/config
DEBUG    ServerApp:application.py:908 Looking for jupyter_server_config in /nix/var/nix/builds/nix-72861-900956662/pytest-of-_nixbld13/pytest-0/test_get_document_file_True_0/etc/jupyter
DEBUG    ServerApp:application.py:908 Looking for jupyter_server_config in /nix/var/nix/builds/nix-72861-900956662/pytest-of-_nixbld13/pytest-0/test_get_document_file_True_0/env/etc/jupyter
DEBUG    ServerApp:application.py:908 Looking for jupyter_server_config in /nix/var/nix/builds/nix-72861-900956662/pytest-of-_nixbld13/pytest-0/test_get_document_file_True_0/config
DEBUG    ServerApp:config_manager.py:98 Paths used for configuration of jupyter_server_config:
        /nix/var/nix/builds/nix-72861-900956662/pytest-of-_nixbld13/pytest-0/test_get_document_file_True_0/etc/jupyter/jupyter_server_config.json
DEBUG    ServerApp:config_manager.py:98 Paths u</pre>

python314Packages.jupyter-collaboration
<pre>Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-322&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/5klkidnxz5wf6r5c55fxdzjfbadhykyb-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-325&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/5klkidnxz5wf6r5c55fxdzjfbadhykyb-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-328&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/5klkidnxz5wf6r5c55fxdzjfbadhykyb-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-331&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/5klkidnxz5wf6r5c55fxdzjfbadhykyb-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-334&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/5klkidnxz5wf6r5c55fxdzjfbadhykyb-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-337&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/5klkidnxz5wf6r5c55fxdzjfbadhykyb-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-340&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/5klkidnxz5wf6r5c55fxdzjfbadhykyb-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-343&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/5klkidnxz5wf6r5c55fxdzjfbadhykyb-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-346&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/5klkidnxz5wf6r5c55fxdzjfbadhykyb-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;
Task was destroyed but it is pending!
task: &lt;Task pending name=&#x27;Task-349&#x27; coro=&lt;FileLoader._watch_file() done, defined at /nix/store/5klkidnxz5wf6r5c55fxdzjfbadhykyb-python3.14-jupyter-server-ydoc-2.4.1/lib/python3.14/site-packages/jupyter_server_ydoc/loaders.py:214&gt; wait_for=&lt;Future pending cb=[Task.task_wakeup()]&gt;&gt;</pre>
