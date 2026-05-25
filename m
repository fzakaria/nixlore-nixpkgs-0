From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.google-auth-oauthllib: 1.3.1 -> 1.4.0
Date: Mon, 25 May 2026 20:31:59 +0000
Message-ID: <524177.c4537052798@nixpkgs.nixlore.dev>
In-Reply-To: <524177@nixpkgs.nixlore.dev>
References: <524177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524177#issuecomment-4537052798
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 524177`
Commit: `85911606fae3b74dc554f6730837459c7bd1afbe`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- xeus-cling

  :white_check_mark: 49 packages built:

- beancount_2 (python313Packages.beancount_2)
- browsr
- calibre-web
- dvc-with-remotes
- gam
- gcalcli
- git-annex-remote-googledrive
- gyb
- lieer
- open-webui
- parsedmarc
- pgadmin4
- pgadmin4-desktopmode
- python313Packages.bash-kernel
- python313Packages.bugwarrior
- python313Packages.drivelib
- python313Packages.dvc-gs
- python313Packages.gcsa
- python313Packages.gcsfs
- python313Packages.google-auth-oauthlib
- python313Packages.google-nest-sdm
- python313Packages.gspread
- python313Packages.oauthenticator
- python313Packages.otter-grader
- python313Packages.papermill
- python313Packages.pins
- python313Packages.pyannote-audio
- python313Packages.pydata-google-auth
- whisperx (python313Packages.whisperx)
- python314Packages.bash-kernel
- python314Packages.beancount_2
- python314Packages.bugwarrior
- python314Packages.drivelib
- python314Packages.dvc-gs
- python314Packages.gcsa
- python314Packages.gcsfs
- python314Packages.google-auth-oauthlib
- python314Packages.google-nest-sdm
- python314Packages.gspread
- python314Packages.oauthenticator
- python314Packages.otter-grader
- python314Packages.papermill
- python314Packages.pyannote-audio
- python314Packages.pydata-google-auth
- python314Packages.whisperx
- s3ql
- tests.home-assistant-components.google_sheets
- tests.home-assistant-components.nest
- whisper-ctranslate2

---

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
