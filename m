From: "thesn10" <thesn10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] barman, python3Packages.marimo: fix build with uv-build 0.13
Date: Thu, 12 Nov 2026 01:01:52 +0000
Message-ID: <586978.c6811239921@nixpkgs.nixlore.dev>
In-Reply-To: <586978@nixpkgs.nixlore.dev>
References: <586978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586978#issuecomment-6811239921
X-GitHub-Login: thesn10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586978`
Commit: `0a801433068a7f1ef95a34bccb447352eecc75fa`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.e2b
- python313Packages.e2b-code-interpreter
- python314Packages.e2b
- python314Packages.e2b-code-interpreter

  :white_check_mark: 12 packages built:

- barman
- marimo
- python313Packages.connectrpc
- python313Packages.marimo
- python313Packages.protobuf-py
- python313Packages.protobuf-py-ext
- python313Packages.pyqwest
- python314Packages.connectrpc
- python314Packages.marimo
- python314Packages.protobuf-py
- python314Packages.protobuf-py-ext
- python314Packages.pyqwest

---

python313Packages.e2b
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built e2b-2.51.0-py3-none-any.whl
Finished creating a wheel...
/build/source/packages/python-sdk/dist /build/source/packages/python-sdk
Unpacking to: unpacked/e2b-2.51.0...OK
Repacking wheel as ./e2b-2.51.0-py3-none-any.whl...OK
/build/source/packages/python-sdk
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for e2b-2.51.0-py3-none-any.whl
  - protobuf-py&lt;0.2,&gt;=0.1.1 not satisfied by version 0.7.0
  - connectrpc&lt;0.12,&gt;=0.11.1 not satisfied by version 0.13.0
  - pyqwest&lt;0.11,&gt;=0.10.0 not satisfied by version 0.14.0</pre>
