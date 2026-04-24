From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.gcsfs: cleanup, fix hash
Date: Fri, 24 Apr 2026 17:02:08 +0000
Message-ID: <513063.c4314920359@nixpkgs.nixlore.dev>
In-Reply-To: <513063@nixpkgs.nixlore.dev>
References: <513063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513063#issuecomment-4314920359
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513063`
Commit: `b41123e1e53b7491d975fe2991a7f6464af0a968`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- xeus-cling

  :white_check_mark: 32 packages built:

- browsr
- browsr.dist
- dvc-with-remotes
- dvc-with-remotes.dist
- python313Packages.bash-kernel
- python313Packages.bash-kernel.dist
- python313Packages.dvc-gs
- python313Packages.dvc-gs.dist
- python313Packages.gcsfs
- python313Packages.gcsfs.dist
- python313Packages.papermill
- python313Packages.papermill.dist
- python313Packages.pins
- python313Packages.pins.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.bash-kernel
- python314Packages.bash-kernel.dist
- python314Packages.dvc-gs
- python314Packages.dvc-gs.dist
- python314Packages.gcsfs
- python314Packages.gcsfs.dist
- python314Packages.papermill
- python314Packages.papermill.dist
- python314Packages.pyannote-audio
- python314Packages.pyannote-audio.dist
- python314Packages.whisperx
- python314Packages.whisperx.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

---
### `aarch64-linux`

  :x: 1 package failed to build:

- xeus-cling

  :white_check_mark: 32 packages built:

- browsr
- browsr.dist
- dvc-with-remotes
- dvc-with-remotes.dist
- python313Packages.bash-kernel
- python313Packages.bash-kernel.dist
- python313Packages.dvc-gs
- python313Packages.dvc-gs.dist
- python313Packages.gcsfs
- python313Packages.gcsfs.dist
- python313Packages.papermill
- python313Packages.papermill.dist
- python313Packages.pins
- python313Packages.pins.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.bash-kernel
- python314Packages.bash-kernel.dist
- python314Packages.dvc-gs
- python314Packages.dvc-gs.dist
- python314Packages.gcsfs
- python314Packages.gcsfs.dist
- python314Packages.papermill
- python314Packages.papermill.dist
- python314Packages.pyannote-audio
- python314Packages.pyannote-audio.dist
- python314Packages.whisperx
- python314Packages.whisperx.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- xeus-cling

  :white_check_mark: 18 packages built:

- dvc-with-remotes
- dvc-with-remotes.dist
- python313Packages.bash-kernel
- python313Packages.bash-kernel.dist
- python313Packages.dvc-gs
- python313Packages.dvc-gs.dist
- python313Packages.gcsfs
- python313Packages.gcsfs.dist
- python313Packages.papermill
- python313Packages.papermill.dist
- python314Packages.bash-kernel
- python314Packages.bash-kernel.dist
- python314Packages.dvc-gs
- python314Packages.dvc-gs.dist
- python314Packages.gcsfs
- python314Packages.gcsfs.dist
- python314Packages.papermill
- python314Packages.papermill.dist

---
### `aarch64-darwin`

  :x: 13 packages failed to build:

- browsr
- browsr.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.pyannote-audio
- python314Packages.pyannote-audio.dist
- python314Packages.whisperx
- python314Packages.whisperx.dist
- whisper-ctranslate2
- whisper-ctranslate2.dist
- xeus-cling

  :white_check_mark: 20 packages built:

- dvc-with-remotes
- dvc-with-remotes.dist
- python313Packages.bash-kernel
- python313Packages.bash-kernel.dist
- python313Packages.dvc-gs
- python313Packages.dvc-gs.dist
- python313Packages.gcsfs
- python313Packages.gcsfs.dist
- python313Packages.papermill
- python313Packages.papermill.dist
- python313Packages.pins
- python313Packages.pins.dist
- python314Packages.bash-kernel
- python314Packages.bash-kernel.dist
- python314Packages.dvc-gs
- python314Packages.dvc-gs.dist
- python314Packages.gcsfs
- python314Packages.gcsfs.dist
- python314Packages.papermill
- python314Packages.papermill.dist

---

Error logs: `x86_64-linux`

xeus-cling
<pre>         ~~~~~~~~~~~~~~~~~^^^^^^^^^^
  File &quot;/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/contextlib.py&quot;, line 141, in __enter__
    return next(self.gen)
  File &quot;/nix/store/4b51b8xxk7qn8r0jx7x41slms8ccxhnq-python3.13-nbclient-0.10.4/lib/python3.13/site-packages/nbclient/client.py&quot;, line 603, in setup_kernel
    self.start_new_kernel_client()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/my0y7w0c7z35l7aj6x3c4vhdapnv5y98-python3.13-jupyter-core-5.9.1/lib/python3.13/site-packages/jupyter_core/utils/__init__.py&quot;, line 165, in wrapped
    return loop.run_until_complete(inner)
           ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^
  File &quot;/nix/store/0r6k8xa2kgqyp3r4v2w7yrb80ma2iawm-python3-3.13.12/lib/python3.13/asyncio/base_events.py&quot;, line 725, in run_until_complete
    return future.result()
           ~~~~~~~~~~~~~^^
  File &quot;/nix/store/4b51b8xxk7qn8r0jx7x41slms8ccxhnq-python3.13-nbclient-0.10.4/lib/python3.13/site-packages/nbclient/client.py&quot;, line 566, in async_start_new_kernel_client
    await ensure_async(self.kc.wait_for_ready(timeout=self.startup_timeout))
  File &quot;/nix/store/my0y7w0c7z35l7aj6x3c4vhdapnv5y98-python3.13-jupyter-core-5.9.1/lib/python3.13/site-packages/jupyter_core/utils/__init__.py&quot;, line 214, in ensure_async
    result = await obj
             ^^^^^^^^^
  File &quot;/nix/store/0qz5y0mqxdn5p5p0gczc2kajbj0vf8cg-python3.13-jupyter-client-8.8.0/lib/python3.13/site-packages/jupyter_client/client.py&quot;, line 204, in _async_wait_for_ready
    raise RuntimeError(msg)
RuntimeError: Kernel died before replying to kernel_info</pre>

---

Error logs: `aarch64-linux`

xeus-cling
<pre>         ~~~~~~~~~~~~~~~~~^^^^^^^^^^
  File &quot;/nix/store/36mns0lq3c2zgky08rsq0xvamfzglzvj-python3-3.13.12/lib/python3.13/contextlib.py&quot;, line 141, in __enter__
    return next(self.gen)
  File &quot;/nix/store/2421979a4ly4yw4hjkbylldlrjhjbc96-python3.13-nbclient-0.10.4/lib/python3.13/site-packages/nbclient/client.py&quot;, line 603, in setup_kernel
    self.start_new_kernel_client()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/69gh439x243qglsy4914pm5706skncmg-python3.13-jupyter-core-5.9.1/lib/python3.13/site-packages/jupyter_core/utils/__init__.py&quot;, line 165, in wrapped
    return loop.run_until_complete(inner)
           ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^
  File &quot;/nix/store/36mns0lq3c2zgky08rsq0xvamfzglzvj-python3-3.13.12/lib/python3.13/asyncio/base_events.py&quot;, line 725, in run_until_complete
    return future.result()
           ~~~~~~~~~~~~~^^
  File &quot;/nix/store/2421979a4ly4yw4hjkbylldlrjhjbc96-python3.13-nbclient-0.10.4/lib/python3.13/site-packages/nbclient/client.py&quot;, line 566, in async_start_new_kernel_client
    await ensure_async(self.kc.wait_for_ready(timeout=self.startup_timeout))
  File &quot;/nix/store/69gh439x243qglsy4914pm5706skncmg-python3.13-jupyter-core-5.9.1/lib/python3.13/site-packages/jupyter_core/utils/__init__.py&quot;, line 214, in ensure_async
    result = await obj
             ^^^^^^^^^
  File &quot;/nix/store/rkh0is4nbidxxbyj30c361jhl3c1qg9k-python3.13-jupyter-client-8.8.0/lib/python3.13/site-packages/jupyter_client/client.py&quot;, line 204, in _async_wait_for_ready
    raise RuntimeError(msg)
RuntimeError: Kernel died before replying to kernel_info</pre>

---

Error logs: `x86_64-darwin`

xeus-cling
<pre>    result = await obj
             ^^^^^^^^^
  File &quot;/nix/store/sgpm9p1mwdz9ks83g635y11rz61njqkk-python3.13-jupyter-client-8.8.0/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 97, in wrapper
    raise e
  File &quot;/nix/store/sgpm9p1mwdz9ks83g635y11rz61njqkk-python3.13-jupyter-client-8.8.0/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 88, in wrapper
    out = await method(self, *args, **kwargs)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/sgpm9p1mwdz9ks83g635y11rz61njqkk-python3.13-jupyter-client-8.8.0/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 441, in _async_start_kernel
    kernel_cmd, kw = await self._async_pre_start_kernel(**kw)
                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/sgpm9p1mwdz9ks83g635y11rz61njqkk-python3.13-jupyter-client-8.8.0/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 406, in _async_pre_start_kernel
    kw = await self.provisioner.pre_launch(**kw)
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/sgpm9p1mwdz9ks83g635y11rz61njqkk-python3.13-jupyter-client-8.8.0/lib/python3.13/site-packages/jupyter_client/provisioning/local_provisioner.py&quot;, line 193, in pre_launch
    km.shell_port = lpc.find_available_port(km.ip)
                    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^
  File &quot;/nix/store/sgpm9p1mwdz9ks83g635y11rz61njqkk-python3.13-jupyter-client-8.8.0/lib/python3.13/site-packages/jupyter_client/connect.py&quot;, line 705, in find_available_port
    tmp_sock.bind((ip, 0))
    ~~~~~~~~~~~~~^^^^^^^^^
PermissionError: [Errno 1] Operation not permitted</pre>

---

Error logs: `aarch64-darwin`

xeus-cling
<pre>    result = await obj
             ^^^^^^^^^
  File &quot;/nix/store/wqvvzp48g7yrifkdb3817fri8bhxc5np-python3.13-jupyter-client-8.8.0/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 97, in wrapper
    raise e
  File &quot;/nix/store/wqvvzp48g7yrifkdb3817fri8bhxc5np-python3.13-jupyter-client-8.8.0/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 88, in wrapper
    out = await method(self, *args, **kwargs)
          ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/wqvvzp48g7yrifkdb3817fri8bhxc5np-python3.13-jupyter-client-8.8.0/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 441, in _async_start_kernel
    kernel_cmd, kw = await self._async_pre_start_kernel(**kw)
                     ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/wqvvzp48g7yrifkdb3817fri8bhxc5np-python3.13-jupyter-client-8.8.0/lib/python3.13/site-packages/jupyter_client/manager.py&quot;, line 406, in _async_pre_start_kernel
    kw = await self.provisioner.pre_launch(**kw)
         ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;/nix/store/wqvvzp48g7yrifkdb3817fri8bhxc5np-python3.13-jupyter-client-8.8.0/lib/python3.13/site-packages/jupyter_client/provisioning/local_provisioner.py&quot;, line 193, in pre_launch
    km.shell_port = lpc.find_available_port(km.ip)
                    ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^
  File &quot;/nix/store/wqvvzp48g7yrifkdb3817fri8bhxc5np-python3.13-jupyter-client-8.8.0/lib/python3.13/site-packages/jupyter_client/connect.py&quot;, line 705, in find_available_port
    tmp_sock.bind((ip, 0))
    ~~~~~~~~~~~~~^^^^^^^^^
PermissionError: [Errno 1] Operation not permitted</pre>
