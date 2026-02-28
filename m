From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-storage-control: 1.9.0 -> 1.10.0
Date: Sat, 28 Feb 2026 05:49:13 +0000
Message-ID: <495086.c3976456369@nixpkgs.nixlore.dev>
In-Reply-To: <495086@nixpkgs.nixlore.dev>
References: <495086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495086#issuecomment-3976456369
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 495086`
Commit: `a7e39c82c3451921d9112f3276b3cc584f67eb54`

---
### `x86_64-linux`

  :x: 11 packages failed to build:

- browsr
- browsr.dist
- dvc-with-remotes
- dvc-with-remotes.dist
- python313Packages.pyannote-audio
- python313Packages.pyannote-audio.dist
- whisperx (python313Packages.whisperx)
- whisperx.dist (python313Packages.whisperx.dist)
- whisper-ctranslate2
- whisper-ctranslate2.dist
- xeus-cling

  :white_check_mark: 18 packages built:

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
- python314Packages.dvc-gs
- python314Packages.dvc-gs.dist
- python314Packages.gcsfs
- python314Packages.gcsfs.dist
- python314Packages.google-cloud-storage-control
- python314Packages.google-cloud-storage-control.dist

---

Error logs: `x86_64-linux`

browsr
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built browsr-1.22.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/browsr-1.22.1...OK
Repacking wheel as ./browsr-1.22.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for browsr-1.22.1-py3-none-any.whl
  - universal-pathlib~=0.2.6 not satisfied by version 0.3.8</pre>

xeus-cling
<pre>         ~~~~~~~~~~~~~~~~~^^^^^^^^^^
  File &quot;/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/contextlib.py&quot;, line 141, in __enter__
    return next(self.gen)
  File &quot;/nix/store/j9vqzmxshdca19b8sg2002salwx4lyy8-python3.13-nbclient-0.10.4/lib/python3.13/site-packages/nbclient/client.py&quot;, line 603, in setup_kernel
    self.start_new_kernel_client()
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^
  File &quot;/nix/store/nbcnx9sp9d173xikji1rd9qfmlz1a39c-python3.13-jupyter-core-5.9.1/lib/python3.13/site-packages/jupyter_core/utils/__init__.py&quot;, line 165, in wrapped
    return loop.run_until_complete(inner)
           ~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^
  File &quot;/nix/store/m1fw8l8y9ycxh5dzispbb7cwl6rra14l-python3-3.13.12/lib/python3.13/asyncio/base_events.py&quot;, line 725, in run_until_complete
    return future.result()
           ~~~~~~~~~~~~~^^
  File &quot;/nix/store/j9vqzmxshdca19b8sg2002salwx4lyy8-python3.13-nbclient-0.10.4/lib/python3.13/site-packages/nbclient/client.py&quot;, line 566, in async_start_new_kernel_client
    await ensure_async(self.kc.wait_for_ready(timeout=self.startup_timeout))
  File &quot;/nix/store/nbcnx9sp9d173xikji1rd9qfmlz1a39c-python3.13-jupyter-core-5.9.1/lib/python3.13/site-packages/jupyter_core/utils/__init__.py&quot;, line 214, in ensure_async
    result = await obj
             ^^^^^^^^^
  File &quot;/nix/store/j0fni86crk8qv82zid0ji5yvf21lbpnv-python3.13-jupyter-client-8.8.0/lib/python3.13/site-packages/jupyter_client/client.py&quot;, line 204, in _async_wait_for_ready
    raise RuntimeError(msg)
RuntimeError: Kernel died before replying to kernel_info</pre>
