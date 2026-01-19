From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.objsize: 0.7.1 -> 0.8.0
Date: Mon, 19 Jan 2026 17:41:00 +0000
Message-ID: <481709.c3769514112@nixpkgs.nixlore.dev>
In-Reply-To: <481709@nixpkgs.nixlore.dev>
References: <481709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481709#issuecomment-3769514112
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 481709`
Commit: `ffbe41294e391430ee2048f644e1c081f92b5d48`

---
### `x86_64-linux`

  :x: 22 packages failed to build:

- python313Packages.apache-beam
- python313Packages.apache-beam.dist
- python313Packages.clu
- python313Packages.clu.dist
- python313Packages.dm-sonnet
- python313Packages.dm-sonnet.dist
- python313Packages.mlcroissant
- python313Packages.mlcroissant.dist
- python313Packages.tensorflow-datasets
- python313Packages.tensorflow-datasets.dist
- python314Packages.jupyter-collaboration
- python314Packages.jupyter-collaboration.dist
- python314Packages.jupyter-server-ydoc
- python314Packages.jupyter-server-ydoc.dist
- python314Packages.jupyter-ydoc
- python314Packages.jupyter-ydoc.dist
- python314Packages.pycrdt
- python314Packages.pycrdt-store
- python314Packages.pycrdt-store.dist
- python314Packages.pycrdt-websocket
- python314Packages.pycrdt-websocket.dist
- python314Packages.pycrdt.dist

  :white_check_mark: 20 packages built:

- lasuite-docs
- lasuite-docs.dist
- open-webui
- open-webui.dist
- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist
- python313Packages.jupyter-server-ydoc
- python313Packages.jupyter-server-ydoc.dist
- python313Packages.jupyter-ydoc
- python313Packages.jupyter-ydoc.dist
- python313Packages.objsize
- python313Packages.objsize.dist
- python313Packages.pycrdt
- python313Packages.pycrdt-store
- python313Packages.pycrdt-store.dist
- python313Packages.pycrdt-websocket
- python313Packages.pycrdt-websocket.dist
- python313Packages.pycrdt.dist
- python314Packages.objsize
- python314Packages.objsize.dist

---

Error logs: `x86_64-linux`

python313Packages.apache-beam
<pre>adding &#x27;apache_beam/yaml/examples/testing/__init__.py&#x27;
adding &#x27;apache_beam/yaml/examples/testing/examples_test.py&#x27;
adding &#x27;apache_beam/yaml/examples/testing/input_data.py&#x27;
adding &#x27;apache_beam-2.69.0.dist-info/METADATA&#x27;
adding &#x27;apache_beam-2.69.0.dist-info/WHEEL&#x27;
adding &#x27;apache_beam-2.69.0.dist-info/top_level.txt&#x27;
adding &#x27;apache_beam-2.69.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built apache_beam-2.69.0-cp313-cp313-linux_x86_64.whl
Finished creating a wheel...
/build/source/sdks/python/dist /build/source/sdks/python
Unpacking to: unpacked/apache_beam-2.69.0...OK
Repacking wheel as ./apache_beam-2.69.0-cp313-cp313-linux_x86_64.whl...OK
/build/source/sdks/python
Finished executing pypaBuildPhase
buildPhase completed in 3 minutes 6 seconds
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for apache_beam-2.69.0-cp313-cp313-linux_x86_64.whl
  - objsize&lt;0.8.0,&gt;=0.6.1 not satisfied by version 0.8.0</pre>
