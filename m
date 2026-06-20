From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pycrdt: 0.13.1 -> 0.14.1
Date: Sat, 20 Jun 2026 05:22:39 +0000
Message-ID: <533199.c4756583673@nixpkgs.nixlore.dev>
In-Reply-To: <533199@nixpkgs.nixlore.dev>
References: <533199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533199#issuecomment-4756583673
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 533199`
Commit: `597e16d9b6dae0fb5c9856702a974b60e8d28657`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python313Packages.jupyter-collaboration
- python313Packages.jupyter-server-ydoc
- python313Packages.pycrdt-store
- python313Packages.pycrdt-websocket
- python314Packages.jupyter-collaboration
- python314Packages.jupyter-server-ydoc
- python314Packages.pycrdt-store
- python314Packages.pycrdt-websocket

  :white_check_mark: 6 packages built:

- lasuite-docs
- open-webui
- python313Packages.jupyter-ydoc
- python313Packages.pycrdt
- python314Packages.jupyter-ydoc
- python314Packages.pycrdt

---

python313Packages.pycrdt-store
<pre>source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tests/utils.py&quot;
unpackPhase completed in 44 seconds
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built pycrdt_store-0.1.4-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pycrdt_store-0.1.4-py3-none-any.whl
  - pycrdt&lt;0.14.0,&gt;=0.13.0 not satisfied by version 0.14.1</pre>

python314Packages.pycrdt-store
<pre>source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tests/utils.py&quot;
unpackPhase completed in 43 seconds
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built pycrdt_store-0.1.4-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pycrdt_store-0.1.4-py3-none-any.whl
  - pycrdt&lt;0.14.0,&gt;=0.13.0 not satisfied by version 0.14.1</pre>
