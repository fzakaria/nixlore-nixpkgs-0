From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-telegram: 0.15.3 -> 0.15.3-unstable-2025-09-23
Date: Tue, 27 Jan 2026 00:08:49 +0000
Message-ID: <481047.c3802386725@nixpkgs.nixlore.dev>
In-Reply-To: <481047@nixpkgs.nixlore.dev>
References: <481047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481047#issuecomment-3802386725
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#481047](https://github.com/NixOS/nixpkgs/pull/481047)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481047`
Commit: [`908524b90c844ada5abd820e695e0de89a102993`](https://github.com/NixOS/nixpkgs/commit/908524b90c844ada5abd820e695e0de89a102993) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/908524b90c844ada5abd820e695e0de89a102993..pull/481047/head))
Merge: [`85606d71842e28c3fcb1dcdba9f9c781bd2132e6`](https://github.com/NixOS/nixpkgs/commit/85606d71842e28c3fcb1dcdba9f9c781bd2132e6)

Logs: https://github.com/NickCao/nixpkgs-review-gha/actions/runs/21378775571

---
### `x86_64-linux`

  :fast_forward: 10 packages marked as broken and skipped:

- maubot
- maubot.dist
- mautrix-googlechat
- mautrix-googlechat.dist
- mautrix-telegram
- mautrix-telegram.dist
- python313Packages.maubot
- python313Packages.maubot.dist
- python314Packages.maubot
- python314Packages.maubot.dist

  :x: 4 packages failed to build:

- heisenbridge
- heisenbridge.dist
- matrix-zulip-bridge
- matrix-zulip-bridge.dist

  :white_check_mark: 4 packages built:

- python313Packages.mautrix (python313Packages.mautrix-appservice)
- python313Packages.mautrix.dist (python313Packages.mautrix-appservice.dist)
- python314Packages.mautrix (python314Packages.mautrix-appservice)
- python314Packages.mautrix.dist (python314Packages.mautrix-appservice.dist)

---

Error logs: `x86_64-linux`

heisenbridge
<pre>adding &#x27;heisenbridge/websocket.py&#x27;
adding &#x27;heisenbridge-1.15.4.dist-info/licenses/LICENSE&#x27;
adding &#x27;heisenbridge-1.15.4.dist-info/METADATA&#x27;
adding &#x27;heisenbridge-1.15.4.dist-info/WHEEL&#x27;
adding &#x27;heisenbridge-1.15.4.dist-info/entry_points.txt&#x27;
adding &#x27;heisenbridge-1.15.4.dist-info/top_level.txt&#x27;
adding &#x27;heisenbridge-1.15.4.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built heisenbridge-1.15.4-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/heisenbridge-1.15.4...OK
Repacking wheel as ./heisenbridge-1.15.4-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for heisenbridge-1.15.4-py3-none-any.whl
  - mautrix&lt;0.21,&gt;=0.20.5 not satisfied by version 0.21.0</pre>

matrix-zulip-bridge
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built matrixzulipbridge-0.4.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/matrixzulipbridge-0.4.1...OK
Repacking wheel as ./matrixzulipbridge-0.4.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for matrixzulipbridge-0.4.1-py3-none-any.whl
  - mautrix&lt;0.21,&gt;=0.20 not satisfied by version 0.21.0</pre>

---
### `aarch64-linux`

  :fast_forward: 10 packages marked as broken and skipped:

- maubot
- maubot.dist
- mautrix-googlechat
- mautrix-googlechat.dist
- mautrix-telegram
- mautrix-telegram.dist
- python313Packages.maubot
- python313Packages.maubot.dist
- python314Packages.maubot
- python314Packages.maubot.dist

  :x: 4 packages failed to build:

- heisenbridge
- heisenbridge.dist
- matrix-zulip-bridge
- matrix-zulip-bridge.dist

  :white_check_mark: 4 packages built:

- python313Packages.mautrix (python313Packages.mautrix-appservice)
- python313Packages.mautrix.dist (python313Packages.mautrix-appservice.dist)
- python314Packages.mautrix (python314Packages.mautrix-appservice)
- python314Packages.mautrix.dist (python314Packages.mautrix-appservice.dist)

---

Error logs: `aarch64-linux`

heisenbridge
<pre>adding &#x27;heisenbridge/websocket.py&#x27;
adding &#x27;heisenbridge-1.15.4.dist-info/licenses/LICENSE&#x27;
adding &#x27;heisenbridge-1.15.4.dist-info/METADATA&#x27;
adding &#x27;heisenbridge-1.15.4.dist-info/WHEEL&#x27;
adding &#x27;heisenbridge-1.15.4.dist-info/entry_points.txt&#x27;
adding &#x27;heisenbridge-1.15.4.dist-info/top_level.txt&#x27;
adding &#x27;heisenbridge-1.15.4.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built heisenbridge-1.15.4-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/heisenbridge-1.15.4...OK
Repacking wheel as ./heisenbridge-1.15.4-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for heisenbridge-1.15.4-py3-none-any.whl
  - mautrix&lt;0.21,&gt;=0.20.5 not satisfied by version 0.21.0</pre>

matrix-zulip-bridge
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built matrixzulipbridge-0.4.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/matrixzulipbridge-0.4.1...OK
Repacking wheel as ./matrixzulipbridge-0.4.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for matrixzulipbridge-0.4.1-py3-none-any.whl
  - mautrix&lt;0.21,&gt;=0.20 not satisfied by version 0.21.0</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :fast_forward: 6 packages marked as broken and skipped:

- maubot
- maubot.dist
- python313Packages.maubot
- python313Packages.maubot.dist
- python314Packages.maubot
- python314Packages.maubot.dist

  :x: 4 packages failed to build:

- heisenbridge
- heisenbridge.dist
- matrix-zulip-bridge
- matrix-zulip-bridge.dist

  :white_check_mark: 4 packages built:

- python313Packages.mautrix (python313Packages.mautrix-appservice)
- python313Packages.mautrix.dist (python313Packages.mautrix-appservice.dist)
- python314Packages.mautrix (python314Packages.mautrix-appservice)
- python314Packages.mautrix.dist (python314Packages.mautrix-appservice.dist)

---

Error logs: `x86_64-darwin`

heisenbridge
<pre>adding &#x27;heisenbridge/websocket.py&#x27;
adding &#x27;heisenbridge-1.15.4.dist-info/licenses/LICENSE&#x27;
adding &#x27;heisenbridge-1.15.4.dist-info/METADATA&#x27;
adding &#x27;heisenbridge-1.15.4.dist-info/WHEEL&#x27;
adding &#x27;heisenbridge-1.15.4.dist-info/entry_points.txt&#x27;
adding &#x27;heisenbridge-1.15.4.dist-info/top_level.txt&#x27;
adding &#x27;heisenbridge-1.15.4.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-x86_64/wheel
Successfully built heisenbridge-1.15.4-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-6402-1767908513/source/dist /nix/build/nix-6402-1767908513/source
Unpacking to: unpacked/heisenbridge-1.15.4...OK
Repacking wheel as ./heisenbridge-1.15.4-py3-none-any.whl...OK
/nix/build/nix-6402-1767908513/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for heisenbridge-1.15.4-py3-none-any.whl
  - mautrix&lt;0.21,&gt;=0.20.5 not satisfied by version 0.21.0</pre>

matrix-zulip-bridge
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built matrixzulipbridge-0.4.1-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-6402-1767908512/source/dist /nix/build/nix-6402-1767908512/source
Unpacking to: unpacked/matrixzulipbridge-0.4.1...OK
Repacking wheel as ./matrixzulipbridge-0.4.1-py3-none-any.whl...OK
/nix/build/nix-6402-1767908512/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for matrixzulipbridge-0.4.1-py3-none-any.whl
  - mautrix&lt;0.21,&gt;=0.20 not satisfied by version 0.21.0</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :fast_forward: 6 packages marked as broken and skipped:

- maubot
- maubot.dist
- python313Packages.maubot
- python313Packages.maubot.dist
- python314Packages.maubot
- python314Packages.maubot.dist

  :x: 4 packages failed to build:

- heisenbridge
- heisenbridge.dist
- matrix-zulip-bridge
- matrix-zulip-bridge.dist

  :white_check_mark: 4 packages built:

- python313Packages.mautrix (python313Packages.mautrix-appservice)
- python313Packages.mautrix.dist (python313Packages.mautrix-appservice.dist)
- python314Packages.mautrix (python314Packages.mautrix-appservice)
- python314Packages.mautrix.dist (python314Packages.mautrix-appservice.dist)

---

Error logs: `aarch64-darwin`

heisenbridge
<pre>adding &#x27;heisenbridge/websocket.py&#x27;
adding &#x27;heisenbridge-1.15.4.dist-info/licenses/LICENSE&#x27;
adding &#x27;heisenbridge-1.15.4.dist-info/METADATA&#x27;
adding &#x27;heisenbridge-1.15.4.dist-info/WHEEL&#x27;
adding &#x27;heisenbridge-1.15.4.dist-info/entry_points.txt&#x27;
adding &#x27;heisenbridge-1.15.4.dist-info/top_level.txt&#x27;
adding &#x27;heisenbridge-1.15.4.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built heisenbridge-1.15.4-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-4199-3969155397/source/dist /nix/build/nix-4199-3969155397/source
Unpacking to: unpacked/heisenbridge-1.15.4...OK
Repacking wheel as ./heisenbridge-1.15.4-py3-none-any.whl...OK
/nix/build/nix-4199-3969155397/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for heisenbridge-1.15.4-py3-none-any.whl
  - mautrix&lt;0.21,&gt;=0.20.5 not satisfied by version 0.21.0</pre>

matrix-zulip-bridge
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built matrixzulipbridge-0.4.1-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-4199-3969155396/source/dist /nix/build/nix-4199-3969155396/source
Unpacking to: unpacked/matrixzulipbridge-0.4.1...OK
Repacking wheel as ./matrixzulipbridge-0.4.1-py3-none-any.whl...OK
/nix/build/nix-4199-3969155396/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for matrixzulipbridge-0.4.1-py3-none-any.whl
  - mautrix&lt;0.21,&gt;=0.20 not satisfied by version 0.21.0</pre>
