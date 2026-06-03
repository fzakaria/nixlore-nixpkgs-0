From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.azure-datalake-store: migrate to pyproject
Date: Wed, 03 Jun 2026 16:57:22 +0000
Message-ID: <527636.c4614804029@nixpkgs.nixlore.dev>
In-Reply-To: <527636@nixpkgs.nixlore.dev>
References: <527636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527636#issuecomment-4614804029
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 527636`
Commit: [`dfef183f17481ba2f9e3fc9aed0515925d1c6589`](https://github.com/NixOS/nixpkgs/commit/dfef183f17481ba2f9e3fc9aed0515925d1c6589) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dfef183f17481ba2f9e3fc9aed0515925d1c6589..pull/527636/head))
Merge: [`98fa384495b452684b6860096ee24426028a0aea`](https://github.com/NixOS/nixpkgs/commit/98fa384495b452684b6860096ee24426028a0aea)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/26895900927

---
### `x86_64-linux`

  :x: 1 package failed to build:

- xeus-cling

  :white_check_mark: 52 packages built:

- aks-mcp-server
- azure-cli
- azure-cli.dist
- browsr
- browsr.dist
- dvc-with-remotes
- dvc-with-remotes.dist
- exegol
- exegol.dist
- python313Packages.adlfs
- python313Packages.adlfs.dist
- python313Packages.azure-datalake-store
- python313Packages.azure-datalake-store.dist
- python313Packages.bash-kernel
- python313Packages.bash-kernel.dist
- python313Packages.dvc-azure
- python313Packages.dvc-azure.dist
- python313Packages.papermill
- python313Packages.papermill.dist
- python313Packages.pins
- python313Packages.pins.dist
- python313Packages.planetary-computer
- python313Packages.planetary-computer.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyiceberg
- python313Packages.pyiceberg.dist
- python313Packages.storage3
- python313Packages.storage3.dist
- python313Packages.supabase
- python313Packages.supabase.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.adlfs
- python314Packages.adlfs.dist
- python314Packages.azure-datalake-store
- python314Packages.azure-datalake-store.dist
- python314Packages.bash-kernel
- python314Packages.bash-kernel.dist
- python314Packages.dvc-azure
- python314Packages.dvc-azure.dist
- python314Packages.papermill
- python314Packages.papermill.dist
- python314Packages.planetary-computer
- python314Packages.planetary-computer.dist
- python314Packages.pyannote-audio
- python314Packages.pyannote-audio.dist
- python314Packages.whisperx
- python314Packages.whisperx.dist
- vscode-extensions.ms-azuretools.vscode-bicep
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `x86_64-linux`

xeus-cling
<pre>         ~~~~~~~~~~~~~~~~~^^^^^^^^^^
  File &quot;/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/contextlib.py&quot;, line 141, in __enter__
    return next(self.gen)
  File &quot;/nix/store/xrqlma4cwcxz55w0abl6v8mkljdplj9n-python3.13-nbclient-0.10.4/lib/python3.13/site-packages/nbclient/client.py&quot;, line 603, in setup_kernel
    self.start_new_kernel_client()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/izdp4rl1yb82habfmfd6jb4ypvw21i63-python3.13-jupyter-core-5.9.1/lib/python3.13/site-packages/jupyter_core/utils/__init__.py&quot;, line 165, in wrapped
    return loop.run_until_complete(inner)
           ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^
  File &quot;/nix/store/60m4rxhg2fldqaak400c0lry96ijrzqn-python3-3.13.13/lib/python3.13/asyncio/base_events.py&quot;, line 725, in run_until_complete
    return future.result()
           ~~~~~~~~~~~~~^^
  File &quot;/nix/store/xrqlma4cwcxz55w0abl6v8mkljdplj9n-python3.13-nbclient-0.10.4/lib/python3.13/site-packages/nbclient/client.py&quot;, line 566, in async_start_new_kernel_client
    await ensure_async(self.kc.wait_for_ready(timeout=self.startup_timeout))
  File &quot;/nix/store/izdp4rl1yb82habfmfd6jb4ypvw21i63-python3.13-jupyter-core-5.9.1/lib/python3.13/site-packages/jupyter_core/utils/__init__.py&quot;, line 214, in ensure_async
    result = await obj
             ^^^^^^^^^
  File &quot;/nix/store/fjzkgnb2ffmwqsqdym4vn1hgrxyb0465-python3.13-jupyter-client-8.8.0/lib/python3.13/site-packages/jupyter_client/client.py&quot;, line 204, in _async_wait_for_ready
    raise RuntimeError(msg)
RuntimeError: Kernel died before replying to kernel_info</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- xeus-cling

  :white_check_mark: 51 packages built:

- aks-mcp-server
- azure-cli
- azure-cli.dist
- browsr
- browsr.dist
- dvc-with-remotes
- dvc-with-remotes.dist
- exegol
- exegol.dist
- python313Packages.adlfs
- python313Packages.adlfs.dist
- python313Packages.azure-datalake-store
- python313Packages.azure-datalake-store.dist
- python313Packages.bash-kernel
- python313Packages.bash-kernel.dist
- python313Packages.dvc-azure
- python313Packages.dvc-azure.dist
- python313Packages.papermill
- python313Packages.papermill.dist
- python313Packages.pins
- python313Packages.pins.dist
- python313Packages.planetary-computer
- python313Packages.planetary-computer.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyiceberg
- python313Packages.pyiceberg.dist
- python313Packages.storage3
- python313Packages.storage3.dist
- python313Packages.supabase
- python313Packages.supabase.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.adlfs
- python314Packages.adlfs.dist
- python314Packages.azure-datalake-store
- python314Packages.azure-datalake-store.dist
- python314Packages.bash-kernel
- python314Packages.bash-kernel.dist
- python314Packages.dvc-azure
- python314Packages.dvc-azure.dist
- python314Packages.papermill
- python314Packages.papermill.dist
- python314Packages.planetary-computer
- python314Packages.planetary-computer.dist
- python314Packages.pyannote-audio
- python314Packages.pyannote-audio.dist
- python314Packages.whisperx
- python314Packages.whisperx.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `aarch64-linux`

xeus-cling
<pre>         ~~~~~~~~~~~~~~~~~^^^^^^^^^^
  File &quot;/nix/store/lqn6mbgzzdrqq2qkwddcmxj9z6amdd86-python3-3.13.13/lib/python3.13/contextlib.py&quot;, line 141, in __enter__
    return next(self.gen)
  File &quot;/nix/store/2mks9db7ig59kdhwmmz0jpfqx3fi3pnr-python3.13-nbclient-0.10.4/lib/python3.13/site-packages/nbclient/client.py&quot;, line 603, in setup_kernel
    self.start_new_kernel_client()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/l5z593v3n0f4pzaaj5rqf1b81wg7iwbj-python3.13-jupyter-core-5.9.1/lib/python3.13/site-packages/jupyter_core/utils/__init__.py&quot;, line 165, in wrapped
    return loop.run_until_complete(inner)
           ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^
  File &quot;/nix/store/lqn6mbgzzdrqq2qkwddcmxj9z6amdd86-python3-3.13.13/lib/python3.13/asyncio/base_events.py&quot;, line 725, in run_until_complete
    return future.result()
           ~~~~~~~~~~~~~^^
  File &quot;/nix/store/2mks9db7ig59kdhwmmz0jpfqx3fi3pnr-python3.13-nbclient-0.10.4/lib/python3.13/site-packages/nbclient/client.py&quot;, line 566, in async_start_new_kernel_client
    await ensure_async(self.kc.wait_for_ready(timeout=self.startup_timeout))
  File &quot;/nix/store/l5z593v3n0f4pzaaj5rqf1b81wg7iwbj-python3.13-jupyter-core-5.9.1/lib/python3.13/site-packages/jupyter_core/utils/__init__.py&quot;, line 214, in ensure_async
    result = await obj
             ^^^^^^^^^
  File &quot;/nix/store/dvabmwggi9frg6p1415vd7lv85d0xy4k-python3.13-jupyter-client-8.8.0/lib/python3.13/site-packages/jupyter_client/client.py&quot;, line 204, in _async_wait_for_ready
    raise RuntimeError(msg)
RuntimeError: Kernel died before replying to kernel_info</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- xeus-cling

  :white_check_mark: 30 packages built:

- aks-mcp-server
- azure-cli
- azure-cli.dist
- dvc-with-remotes
- dvc-with-remotes.dist
- python313Packages.adlfs
- python313Packages.adlfs.dist
- python313Packages.azure-datalake-store
- python313Packages.azure-datalake-store.dist
- python313Packages.bash-kernel
- python313Packages.bash-kernel.dist
- python313Packages.dvc-azure
- python313Packages.dvc-azure.dist
- python313Packages.papermill
- python313Packages.papermill.dist
- python313Packages.planetary-computer
- python313Packages.planetary-computer.dist
- python314Packages.adlfs
- python314Packages.adlfs.dist
- python314Packages.azure-datalake-store
- python314Packages.azure-datalake-store.dist
- python314Packages.bash-kernel
- python314Packages.bash-kernel.dist
- python314Packages.dvc-azure
- python314Packages.dvc-azure.dist
- python314Packages.papermill
- python314Packages.papermill.dist
- python314Packages.planetary-computer
- python314Packages.planetary-computer.dist
- vscode-extensions.ms-azuretools.vscode-bicep

---

Error logs: `x86_64-darwin`

xeus-cling
<pre>    result = await obj
             ^^^^^^^^^
  File &quot;/nix/store/b0m7ys7lcg1i6lp9izcfw0x8k33mfqkz-python3.13-jupyter-client-8.8.0/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 97, in wrapper
    raise e
  File &quot;/nix/store/b0m7ys7lcg1i6lp9izcfw0x8k33mfqkz-python3.13-jupyter-client-8.8.0/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 88, in wrapper
    out = await method(self, *args, **kwargs)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/b0m7ys7lcg1i6lp9izcfw0x8k33mfqkz-python3.13-jupyter-client-8.8.0/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 441, in _async_start_kernel
    kernel_cmd, kw = await self._async_pre_start_kernel(**kw)
                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/b0m7ys7lcg1i6lp9izcfw0x8k33mfqkz-python3.13-jupyter-client-8.8.0/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 406, in _async_pre_start_kernel
    kw = await self.provisioner.pre_launch(**kw)
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/b0m7ys7lcg1i6lp9izcfw0x8k33mfqkz-python3.13-jupyter-client-8.8.0/lib/python3.13/site-packages/jupyter_client/provisioning/local_provisioner.py&quot;, line 193, in pre_launch
    km.shell_port = lpc.find_available_port(km.ip)
                    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^
  File &quot;/nix/store/b0m7ys7lcg1i6lp9izcfw0x8k33mfqkz-python3.13-jupyter-client-8.8.0/lib/python3.13/site-packages/jupyter_client/connect.py&quot;, line 705, in find_available_port
    tmp_sock.bind((ip, 0))
    ~~~~~~~~~~~~~^^^^^^^^^
PermissionError: [Errno 1] Operation not permitted</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- xeus-cling

  :white_check_mark: 52 packages built:

- aks-mcp-server
- azure-cli
- azure-cli.dist
- browsr
- browsr.dist
- dvc-with-remotes
- dvc-with-remotes.dist
- exegol
- exegol.dist
- python313Packages.adlfs
- python313Packages.adlfs.dist
- python313Packages.azure-datalake-store
- python313Packages.azure-datalake-store.dist
- python313Packages.bash-kernel
- python313Packages.bash-kernel.dist
- python313Packages.dvc-azure
- python313Packages.dvc-azure.dist
- python313Packages.papermill
- python313Packages.papermill.dist
- python313Packages.pins
- python313Packages.pins.dist
- python313Packages.planetary-computer
- python313Packages.planetary-computer.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pyiceberg
- python313Packages.pyiceberg.dist
- python313Packages.storage3
- python313Packages.storage3.dist
- python313Packages.supabase
- python313Packages.supabase.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.adlfs
- python314Packages.adlfs.dist
- python314Packages.azure-datalake-store
- python314Packages.azure-datalake-store.dist
- python314Packages.bash-kernel
- python314Packages.bash-kernel.dist
- python314Packages.dvc-azure
- python314Packages.dvc-azure.dist
- python314Packages.papermill
- python314Packages.papermill.dist
- python314Packages.planetary-computer
- python314Packages.planetary-computer.dist
- python314Packages.pyannote-audio
- python314Packages.pyannote-audio.dist
- python314Packages.whisperx
- python314Packages.whisperx.dist
- vscode-extensions.ms-azuretools.vscode-bicep
- whisper-ctranslate2
- whisper-ctranslate2.dist

---

Error logs: `aarch64-darwin`

xeus-cling
<pre>    result = await obj
             ^^^^^^^^^
  File &quot;/nix/store/7nlqz9480162j6la8p55hksnbnqldklg-python3.13-jupyter-client-8.8.0/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 97, in wrapper
    raise e
  File &quot;/nix/store/7nlqz9480162j6la8p55hksnbnqldklg-python3.13-jupyter-client-8.8.0/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 88, in wrapper
    out = await method(self, *args, **kwargs)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/7nlqz9480162j6la8p55hksnbnqldklg-python3.13-jupyter-client-8.8.0/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 441, in _async_start_kernel
    kernel_cmd, kw = await self._async_pre_start_kernel(**kw)
                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/7nlqz9480162j6la8p55hksnbnqldklg-python3.13-jupyter-client-8.8.0/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 406, in _async_pre_start_kernel
    kw = await self.provisioner.pre_launch(**kw)
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/7nlqz9480162j6la8p55hksnbnqldklg-python3.13-jupyter-client-8.8.0/lib/python3.13/site-packages/jupyter_client/provisioning/local_provisioner.py&quot;, line 193, in pre_launch
    km.shell_port = lpc.find_available_port(km.ip)
                    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^
  File &quot;/nix/store/7nlqz9480162j6la8p55hksnbnqldklg-python3.13-jupyter-client-8.8.0/lib/python3.13/site-packages/jupyter_client/connect.py&quot;, line 705, in find_available_port
    tmp_sock.bind((ip, 0))
    ~~~~~~~~~~~~~^^^^^^^^^
PermissionError: [Errno 1] Operation not permitted</pre>
