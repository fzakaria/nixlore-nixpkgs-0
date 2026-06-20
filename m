From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pycrdt: 0.13.1 -> 0.14.1
Date: Sat, 20 Jun 2026 05:54:19 +0000
Message-ID: <533199.c4756649957@nixpkgs.nixlore.dev>
In-Reply-To: <533199@nixpkgs.nixlore.dev>
References: <533199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533199#issuecomment-4756649957
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 533199`
Commit: `085db106a63464c18da1b321d0545719c29d4355`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.jupyter-collaboration
- python313Packages.jupyter-server-ydoc
- python313Packages.pycrdt-websocket
- python314Packages.jupyter-collaboration
- python314Packages.jupyter-server-ydoc
- python314Packages.pycrdt-websocket

  :white_check_mark: 8 packages built:

- lasuite-docs
- open-webui
- python313Packages.jupyter-ydoc
- python313Packages.pycrdt
- python313Packages.pycrdt-store
- python314Packages.jupyter-ydoc
- python314Packages.pycrdt
- python314Packages.pycrdt-store

---

python313Packages.pycrdt-websocket
<pre>source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tests/yjs_client_2.js&quot;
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
Successfully built pycrdt_websocket-0.16.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pycrdt_websocket-0.16.2-py3-none-any.whl
  - pycrdt&lt;0.14.0,&gt;=0.13.0 not satisfied by version 0.14.1</pre>

python314Packages.pycrdt-websocket
<pre>unpacking source archive /nix/store/cq4rzkssblxq8v21jdmagb0kvkip3y6r-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tests/yjs_client_2.js&quot;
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
Successfully built pycrdt_websocket-0.16.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pycrdt_websocket-0.16.2-py3-none-any.whl
  - pycrdt&lt;0.14.0,&gt;=0.13.0 not satisfied by version 0.14.1</pre>
