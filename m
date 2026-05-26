From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.google-auth-oauthllib: 1.3.1 -> 1.4.0
Date: Tue, 26 May 2026 17:08:10 +0000
Message-ID: <524177.c4546649090@nixpkgs.nixlore.dev>
In-Reply-To: <524177@nixpkgs.nixlore.dev>
References: <524177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524177#issuecomment-4546649090
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 524177`
Commit: [`52d3415e9ebfba99babdb252456bd9a1969c89b8`](https://github.com/NixOS/nixpkgs/commit/52d3415e9ebfba99babdb252456bd9a1969c89b8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/52d3415e9ebfba99babdb252456bd9a1969c89b8..pull/524177/head))
Merge: [`09c41bbc6d35865c59e18212e9bb75e3464306fd`](https://github.com/NixOS/nixpkgs/commit/09c41bbc6d35865c59e18212e9bb75e3464306fd)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/26461434756

---
### `x86_64-linux`

  :x: 1 package failed to build:

- xeus-cling

  :white_check_mark: 95 packages built:

- beancount_2 (python313Packages.beancount_2)
- beancount_2.dist (python313Packages.beancount_2.dist)
- browsr
- browsr.dist
- calibre-web
- calibre-web.dist
- dvc-with-remotes
- dvc-with-remotes.dist
- gam
- gam.dist
- gcalcli
- gcalcli.dist
- git-annex-remote-googledrive
- git-annex-remote-googledrive.dist
- gyb
- lieer
- lieer.dist
- open-webui
- open-webui.dist
- parsedmarc
- parsedmarc.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- python313Packages.bash-kernel
- python313Packages.bash-kernel.dist
- python313Packages.bugwarrior
- python313Packages.bugwarrior.dist
- python313Packages.drivelib
- python313Packages.drivelib.dist
- python313Packages.dvc-gs
- python313Packages.dvc-gs.dist
- python313Packages.gcsa
- python313Packages.gcsa.dist
- python313Packages.gcsfs
- python313Packages.gcsfs.dist
- python313Packages.google-auth-oauthlib
- python313Packages.google-auth-oauthlib.dist
- python313Packages.google-nest-sdm
- python313Packages.google-nest-sdm.dist
- python313Packages.gspread
- python313Packages.gspread.dist
- python313Packages.oauthenticator
- python313Packages.oauthenticator.dist
- python313Packages.otter-grader
- python313Packages.otter-grader.dist
- python313Packages.papermill
- python313Packages.papermill.dist
- python313Packages.pins
- python313Packages.pins.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pydata-google-auth
- python313Packages.pydata-google-auth.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.bash-kernel
- python314Packages.bash-kernel.dist
- python314Packages.beancount_2
- python314Packages.beancount_2.dist
- python314Packages.bugwarrior
- python314Packages.bugwarrior.dist
- python314Packages.drivelib
- python314Packages.drivelib.dist
- python314Packages.dvc-gs
- python314Packages.dvc-gs.dist
- python314Packages.gcsa
- python314Packages.gcsa.dist
- python314Packages.gcsfs
- python314Packages.gcsfs.dist
- python314Packages.google-auth-oauthlib
- python314Packages.google-auth-oauthlib.dist
- python314Packages.google-nest-sdm
- python314Packages.google-nest-sdm.dist
- python314Packages.gspread
- python314Packages.gspread.dist
- python314Packages.oauthenticator
- python314Packages.oauthenticator.dist
- python314Packages.otter-grader
- python314Packages.otter-grader.dist
- python314Packages.papermill
- python314Packages.papermill.dist
- python314Packages.pyannote-audio
- python314Packages.pyannote-audio.dist
- python314Packages.pydata-google-auth
- python314Packages.pydata-google-auth.dist
- python314Packages.whisperx
- python314Packages.whisperx.dist
- s3ql
- s3ql.dist
- tests.home-assistant-components.google_sheets
- tests.home-assistant-components.nest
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

  :white_check_mark: 95 packages built:

- beancount_2 (python313Packages.beancount_2)
- beancount_2.dist (python313Packages.beancount_2.dist)
- browsr
- browsr.dist
- calibre-web
- calibre-web.dist
- dvc-with-remotes
- dvc-with-remotes.dist
- gam
- gam.dist
- gcalcli
- gcalcli.dist
- git-annex-remote-googledrive
- git-annex-remote-googledrive.dist
- gyb
- lieer
- lieer.dist
- open-webui
- open-webui.dist
- parsedmarc
- parsedmarc.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- python313Packages.bash-kernel
- python313Packages.bash-kernel.dist
- python313Packages.bugwarrior
- python313Packages.bugwarrior.dist
- python313Packages.drivelib
- python313Packages.drivelib.dist
- python313Packages.dvc-gs
- python313Packages.dvc-gs.dist
- python313Packages.gcsa
- python313Packages.gcsa.dist
- python313Packages.gcsfs
- python313Packages.gcsfs.dist
- python313Packages.google-auth-oauthlib
- python313Packages.google-auth-oauthlib.dist
- python313Packages.google-nest-sdm
- python313Packages.google-nest-sdm.dist
- python313Packages.gspread
- python313Packages.gspread.dist
- python313Packages.oauthenticator
- python313Packages.oauthenticator.dist
- python313Packages.otter-grader
- python313Packages.otter-grader.dist
- python313Packages.papermill
- python313Packages.papermill.dist
- python313Packages.pins
- python313Packages.pins.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pydata-google-auth
- python313Packages.pydata-google-auth.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.bash-kernel
- python314Packages.bash-kernel.dist
- python314Packages.beancount_2
- python314Packages.beancount_2.dist
- python314Packages.bugwarrior
- python314Packages.bugwarrior.dist
- python314Packages.drivelib
- python314Packages.drivelib.dist
- python314Packages.dvc-gs
- python314Packages.dvc-gs.dist
- python314Packages.gcsa
- python314Packages.gcsa.dist
- python314Packages.gcsfs
- python314Packages.gcsfs.dist
- python314Packages.google-auth-oauthlib
- python314Packages.google-auth-oauthlib.dist
- python314Packages.google-nest-sdm
- python314Packages.google-nest-sdm.dist
- python314Packages.gspread
- python314Packages.gspread.dist
- python314Packages.oauthenticator
- python314Packages.oauthenticator.dist
- python314Packages.otter-grader
- python314Packages.otter-grader.dist
- python314Packages.papermill
- python314Packages.papermill.dist
- python314Packages.pyannote-audio
- python314Packages.pyannote-audio.dist
- python314Packages.pydata-google-auth
- python314Packages.pydata-google-auth.dist
- python314Packages.whisperx
- python314Packages.whisperx.dist
- s3ql
- s3ql.dist
- tests.home-assistant-components.google_sheets
- tests.home-assistant-components.nest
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
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- xeus-cling

  :white_check_mark: 89 packages built:

- beancount_2 (python313Packages.beancount_2)
- beancount_2.dist (python313Packages.beancount_2.dist)
- browsr
- browsr.dist
- calibre-web
- calibre-web.dist
- dvc-with-remotes
- dvc-with-remotes.dist
- gam
- gam.dist
- gcalcli
- gcalcli.dist
- git-annex-remote-googledrive
- git-annex-remote-googledrive.dist
- gyb
- lieer
- lieer.dist
- parsedmarc
- parsedmarc.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- python313Packages.bash-kernel
- python313Packages.bash-kernel.dist
- python313Packages.bugwarrior
- python313Packages.bugwarrior.dist
- python313Packages.drivelib
- python313Packages.drivelib.dist
- python313Packages.dvc-gs
- python313Packages.dvc-gs.dist
- python313Packages.gcsa
- python313Packages.gcsa.dist
- python313Packages.gcsfs
- python313Packages.gcsfs.dist
- python313Packages.google-auth-oauthlib
- python313Packages.google-auth-oauthlib.dist
- python313Packages.google-nest-sdm
- python313Packages.google-nest-sdm.dist
- python313Packages.gspread
- python313Packages.gspread.dist
- python313Packages.oauthenticator
- python313Packages.oauthenticator.dist
- python313Packages.otter-grader
- python313Packages.otter-grader.dist
- python313Packages.papermill
- python313Packages.papermill.dist
- python313Packages.pins
- python313Packages.pins.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- python313Packages.pydata-google-auth
- python313Packages.pydata-google-auth.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- python314Packages.bash-kernel
- python314Packages.bash-kernel.dist
- python314Packages.beancount_2
- python314Packages.beancount_2.dist
- python314Packages.bugwarrior
- python314Packages.bugwarrior.dist
- python314Packages.drivelib
- python314Packages.drivelib.dist
- python314Packages.dvc-gs
- python314Packages.dvc-gs.dist
- python314Packages.gcsa
- python314Packages.gcsa.dist
- python314Packages.gcsfs
- python314Packages.gcsfs.dist
- python314Packages.google-auth-oauthlib
- python314Packages.google-auth-oauthlib.dist
- python314Packages.google-nest-sdm
- python314Packages.google-nest-sdm.dist
- python314Packages.gspread
- python314Packages.gspread.dist
- python314Packages.oauthenticator
- python314Packages.oauthenticator.dist
- python314Packages.otter-grader
- python314Packages.otter-grader.dist
- python314Packages.papermill
- python314Packages.papermill.dist
- python314Packages.pyannote-audio
- python314Packages.pyannote-audio.dist
- python314Packages.pydata-google-auth
- python314Packages.pydata-google-auth.dist
- python314Packages.whisperx
- python314Packages.whisperx.dist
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
