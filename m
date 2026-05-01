From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-auth-oauthlib: 1.2.4 -> 1.3.1
Date: Fri, 01 May 2026 21:00:59 +0000
Message-ID: <515542.c4361623225@nixpkgs.nixlore.dev>
In-Reply-To: <515542@nixpkgs.nixlore.dev>
References: <515542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515542#issuecomment-4361623225
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 515542`
Commit: `ff4a2fcd795a104dc5ac956be64fe1f359450209`

---
### `x86_64-linux`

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
