From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cryptoparser: 1.0.0 -> 1.0.2, add ngi team
Date: Thu, 01 Jan 2026 10:58:55 +0000
Message-ID: <475787.c3703541893@nixpkgs.nixlore.dev>
In-Reply-To: <475787@nixpkgs.nixlore.dev>
References: <475787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475787#issuecomment-3703541893
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 475787`
Commit: [`82e63136e55050f03021d211e4d7540b024e3a62`](https://github.com/NixOS/nixpkgs/commit/82e63136e55050f03021d211e4d7540b024e3a62) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/82e63136e55050f03021d211e4d7540b024e3a62..pull/475787/head))
Merge: [`964043b2607e77d403d10589624329b100312606`](https://github.com/NixOS/nixpkgs/commit/964043b2607e77d403d10589624329b100312606)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/20637286431

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- cryptolyzer (python313Packages.cryptolyzer)
- cryptolyzer.dist (python313Packages.cryptolyzer.dist)
- python314Packages.cryptolyzer
- python314Packages.cryptolyzer.dist

  :white_check_mark: 4 packages built:

- python313Packages.cryptoparser
- python313Packages.cryptoparser.dist
- python314Packages.cryptoparser
- python314Packages.cryptoparser.dist

---

Error logs: `x86_64-linux`

cryptolyzer
<pre>adding &#x27;tools/__init__.py&#x27;
adding &#x27;tools/handshake_to_capabilities.py&#x27;
adding &#x27;cryptolyzer-1.0.0.dist-info/METADATA&#x27;
adding &#x27;cryptolyzer-1.0.0.dist-info/WHEEL&#x27;
adding &#x27;cryptolyzer-1.0.0.dist-info/entry_points.txt&#x27;
adding &#x27;cryptolyzer-1.0.0.dist-info/top_level.txt&#x27;
adding &#x27;cryptolyzer-1.0.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built cryptolyzer-1.0.0-py3-none-any.whl
Finished creating a wheel...
/build/cryptolyzer-1.0.0/dist /build/cryptolyzer-1.0.0
Unpacking to: unpacked/cryptolyzer-1.0.0...OK
Repacking wheel as ./cryptolyzer-1.0.0-py3-none-any.whl...OK
/build/cryptolyzer-1.0.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cryptolyzer-1.0.0-py3-none-any.whl
  - cryptoparser==1.0.0 not satisfied by version 1.0.2</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- cryptolyzer (python313Packages.cryptolyzer)
- cryptolyzer.dist (python313Packages.cryptolyzer.dist)
- python314Packages.cryptolyzer
- python314Packages.cryptolyzer.dist

  :white_check_mark: 4 packages built:

- python313Packages.cryptoparser
- python313Packages.cryptoparser.dist
- python314Packages.cryptoparser
- python314Packages.cryptoparser.dist

---

Error logs: `aarch64-linux`

cryptolyzer
<pre>adding &#x27;tools/__init__.py&#x27;
adding &#x27;tools/handshake_to_capabilities.py&#x27;
adding &#x27;cryptolyzer-1.0.0.dist-info/METADATA&#x27;
adding &#x27;cryptolyzer-1.0.0.dist-info/WHEEL&#x27;
adding &#x27;cryptolyzer-1.0.0.dist-info/entry_points.txt&#x27;
adding &#x27;cryptolyzer-1.0.0.dist-info/top_level.txt&#x27;
adding &#x27;cryptolyzer-1.0.0.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built cryptolyzer-1.0.0-py3-none-any.whl
Finished creating a wheel...
/build/cryptolyzer-1.0.0/dist /build/cryptolyzer-1.0.0
Unpacking to: unpacked/cryptolyzer-1.0.0...OK
Repacking wheel as ./cryptolyzer-1.0.0-py3-none-any.whl...OK
/build/cryptolyzer-1.0.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cryptolyzer-1.0.0-py3-none-any.whl
  - cryptoparser==1.0.0 not satisfied by version 1.0.2</pre>

---
### `x86_64-darwin` (sandbox = false)

  :x: 4 packages failed to build:

- cryptolyzer (python313Packages.cryptolyzer)
- cryptolyzer.dist (python313Packages.cryptolyzer.dist)
- python314Packages.cryptolyzer
- python314Packages.cryptolyzer.dist

  :white_check_mark: 4 packages built:

- python313Packages.cryptoparser
- python313Packages.cryptoparser.dist
- python314Packages.cryptoparser
- python314Packages.cryptoparser.dist

---

Error logs: `x86_64-darwin`

cryptolyzer
<pre>adding &#x27;tools/__init__.py&#x27;
adding &#x27;tools/handshake_to_capabilities.py&#x27;
adding &#x27;cryptolyzer-1.0.0.dist-info/METADATA&#x27;
adding &#x27;cryptolyzer-1.0.0.dist-info/WHEEL&#x27;
adding &#x27;cryptolyzer-1.0.0.dist-info/entry_points.txt&#x27;
adding &#x27;cryptolyzer-1.0.0.dist-info/top_level.txt&#x27;
adding &#x27;cryptolyzer-1.0.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-x86_64/wheel
Successfully built cryptolyzer-1.0.0-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-18341-1230953837/cryptolyzer-1.0.0/dist /nix/build/nix-18341-1230953837/cryptolyzer-1.0.0
Unpacking to: unpacked/cryptolyzer-1.0.0...OK
Repacking wheel as ./cryptolyzer-1.0.0-py3-none-any.whl...OK
/nix/build/nix-18341-1230953837/cryptolyzer-1.0.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cryptolyzer-1.0.0-py3-none-any.whl
  - cryptoparser==1.0.0 not satisfied by version 1.0.2</pre>

python314Packages.cryptolyzer
<pre>adding &#x27;tools/__init__.py&#x27;
adding &#x27;tools/handshake_to_capabilities.py&#x27;
adding &#x27;cryptolyzer-1.0.0.dist-info/METADATA&#x27;
adding &#x27;cryptolyzer-1.0.0.dist-info/WHEEL&#x27;
adding &#x27;cryptolyzer-1.0.0.dist-info/entry_points.txt&#x27;
adding &#x27;cryptolyzer-1.0.0.dist-info/top_level.txt&#x27;
adding &#x27;cryptolyzer-1.0.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-x86_64/wheel
Successfully built cryptolyzer-1.0.0-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-18341-1230953838/cryptolyzer-1.0.0/dist /nix/build/nix-18341-1230953838/cryptolyzer-1.0.0
Unpacking to: unpacked/cryptolyzer-1.0.0...OK
Repacking wheel as ./cryptolyzer-1.0.0-py3-none-any.whl...OK
/nix/build/nix-18341-1230953838/cryptolyzer-1.0.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cryptolyzer-1.0.0-py3-none-any.whl
  - cryptoparser==1.0.0 not satisfied by version 1.0.2</pre>

---
### `aarch64-darwin` (sandbox = false)

  :x: 4 packages failed to build:

- cryptolyzer (python313Packages.cryptolyzer)
- cryptolyzer.dist (python313Packages.cryptolyzer.dist)
- python314Packages.cryptolyzer
- python314Packages.cryptolyzer.dist

  :white_check_mark: 4 packages built:

- python313Packages.cryptoparser
- python313Packages.cryptoparser.dist
- python314Packages.cryptoparser
- python314Packages.cryptoparser.dist

---

Error logs: `aarch64-darwin`

cryptolyzer
<pre>adding &#x27;tools/__init__.py&#x27;
adding &#x27;tools/handshake_to_capabilities.py&#x27;
adding &#x27;cryptolyzer-1.0.0.dist-info/METADATA&#x27;
adding &#x27;cryptolyzer-1.0.0.dist-info/WHEEL&#x27;
adding &#x27;cryptolyzer-1.0.0.dist-info/entry_points.txt&#x27;
adding &#x27;cryptolyzer-1.0.0.dist-info/top_level.txt&#x27;
adding &#x27;cryptolyzer-1.0.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built cryptolyzer-1.0.0-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-24057-925313815/cryptolyzer-1.0.0/dist /nix/build/nix-24057-925313815/cryptolyzer-1.0.0
Unpacking to: unpacked/cryptolyzer-1.0.0...OK
Repacking wheel as ./cryptolyzer-1.0.0-py3-none-any.whl...OK
/nix/build/nix-24057-925313815/cryptolyzer-1.0.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cryptolyzer-1.0.0-py3-none-any.whl
  - cryptoparser==1.0.0 not satisfied by version 1.0.2</pre>

python314Packages.cryptolyzer
<pre>adding &#x27;tools/__init__.py&#x27;
adding &#x27;tools/handshake_to_capabilities.py&#x27;
adding &#x27;cryptolyzer-1.0.0.dist-info/METADATA&#x27;
adding &#x27;cryptolyzer-1.0.0.dist-info/WHEEL&#x27;
adding &#x27;cryptolyzer-1.0.0.dist-info/entry_points.txt&#x27;
adding &#x27;cryptolyzer-1.0.0.dist-info/top_level.txt&#x27;
adding &#x27;cryptolyzer-1.0.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built cryptolyzer-1.0.0-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-24057-925313816/cryptolyzer-1.0.0/dist /nix/build/nix-24057-925313816/cryptolyzer-1.0.0
Unpacking to: unpacked/cryptolyzer-1.0.0...OK
Repacking wheel as ./cryptolyzer-1.0.0-py3-none-any.whl...OK
/nix/build/nix-24057-925313816/cryptolyzer-1.0.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cryptolyzer-1.0.0-py3-none-any.whl
  - cryptoparser==1.0.0 not satisfied by version 1.0.2</pre>
