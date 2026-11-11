From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.connectrpc: 0.11.1 -> 0.12.1
Date: Wed, 11 Nov 2026 18:35:11 +0000
Message-ID: <578312.c6804145204@nixpkgs.nixlore.dev>
In-Reply-To: <578312@nixpkgs.nixlore.dev>
References: <578312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578312#issuecomment-6804145204
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 578312 --checkout commit`
Commit: `2a380e33261a93e7a524329303219d279fe0b407`

---
### `aarch64-darwin`

  ❌ 4 packages failed to build:

- python313Packages.e2b
- python313Packages.e2b-code-interpreter
- python314Packages.e2b
- python314Packages.e2b-code-interpreter

  ✅ 8 packages built:

- python313Packages.protobuf-py
- python313Packages.protobuf-py-ext
- python313Packages.connectrpc
- python313Packages.pyqwest
- python314Packages.connectrpc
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
/nix/var/nix/builds/nix-20626-3198758282/source/packages/python-sdk/dist /nix/var/nix/builds/nix-20626-3198758282/source/packages/python-sdk
Unpacking to: unpacked/e2b-2.51.0...OK
Repacking wheel as ./e2b-2.51.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-20626-3198758282/source/packages/python-sdk
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for e2b-2.51.0-py3-none-any.whl
  - protobuf-py&lt;0.2,&gt;=0.1.1 not satisfied by version 0.7.0
  - connectrpc&lt;0.12,&gt;=0.11.1 not satisfied by version 0.13.0
  - pyqwest&lt;0.11,&gt;=0.10.0 not satisfied by version 0.14.0</pre>

python314Packages.e2b
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built e2b-2.51.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-20626-3198758283/source/packages/python-sdk/dist /nix/var/nix/builds/nix-20626-3198758283/source/packages/python-sdk
Unpacking to: unpacked/e2b-2.51.0...OK
Repacking wheel as ./e2b-2.51.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-20626-3198758283/source/packages/python-sdk
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for e2b-2.51.0-py3-none-any.whl
  - protobuf-py&lt;0.2,&gt;=0.1.1 not satisfied by version 0.7.0
  - connectrpc&lt;0.12,&gt;=0.11.1 not satisfied by version 0.13.0
  - pyqwest&lt;0.11,&gt;=0.10.0 not satisfied by version 0.14.0</pre>
