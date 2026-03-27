From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-storage-control: 1.10.0 -> 1.11.0
Date: Fri, 27 Mar 2026 18:41:04 +0000
Message-ID: <504191.c4144531093@nixpkgs.nixlore.dev>
In-Reply-To: <504191@nixpkgs.nixlore.dev>
References: <504191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504191#issuecomment-4144531093
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 504191`
Commit: `16052058628a94436eb8a32105d4c8d351b46519`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- xeus-cling

  :white_check_mark: 26 packages built:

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
- python313Packages.google-cloud-storage-control
- python313Packages.google-cloud-storage-control.dist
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
- python314Packages.google-cloud-storage-control
- python314Packages.google-cloud-storage-control.dist
- python314Packages.papermill
- python314Packages.papermill.dist

---

Error logs: `x86_64-linux`

xeus-cling
<pre>         ~~~~~~~~~~~~~~~~~^^^^^^^^^^
  File &quot;/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/contextlib.py&quot;, line 141, in __enter__
    return next(self.gen)
  File &quot;/nix/store/s81rc0n4pm6xhjd4g2qp5pmxd12bzwzd-python3.13-nbclient-0.10.4/lib/python3.13/site-packages/nbclient/client.py&quot;, line 603, in setup_kernel
    self.start_new_kernel_client()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/nkcywbhk0jyb7ab5yl12skjr2n3jw4ab-python3.13-jupyter-core-5.9.1/lib/python3.13/site-packages/jupyter_core/utils/__init__.py&quot;, line 165, in wrapped
    return loop.run_until_complete(inner)
           ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^
  File &quot;/nix/store/pzdalg368npikvpq4ncz2saxnz19v53k-python3-3.13.12/lib/python3.13/asyncio/base_events.py&quot;, line 725, in run_until_complete
    return future.result()
           ~~~~~~~~~~~~~^^
  File &quot;/nix/store/s81rc0n4pm6xhjd4g2qp5pmxd12bzwzd-python3.13-nbclient-0.10.4/lib/python3.13/site-packages/nbclient/client.py&quot;, line 566, in async_start_new_kernel_client
    await ensure_async(self.kc.wait_for_ready(timeout=self.startup_timeout))
  File &quot;/nix/store/nkcywbhk0jyb7ab5yl12skjr2n3jw4ab-python3.13-jupyter-core-5.9.1/lib/python3.13/site-packages/jupyter_core/utils/__init__.py&quot;, line 214, in ensure_async
    result = await obj
             ^^^^^^^^^
  File &quot;/nix/store/3gddxramavl9dm6cf2z5lqrrd5162h33-python3.13-jupyter-client-8.8.0/lib/python3.13/site-packages/jupyter_client/client.py&quot;, line 204, in _async_wait_for_ready
    raise RuntimeError(msg)
RuntimeError: Kernel died before replying to kernel_info</pre>
