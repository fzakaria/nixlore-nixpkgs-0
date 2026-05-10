From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qcs-api-client-common: skip test_refresh_interceptor on python 3.14
Date: Sun, 10 May 2026 07:06:54 +0000
Message-ID: <518599.c4414690625@nixpkgs.nixlore.dev>
In-Reply-To: <518599@nixpkgs.nixlore.dev>
References: <518599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518599#issuecomment-4414690625
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 518599`
Commit: [`b51505ab71585f9938ebae51f11f4abbef8fedb5`](https://github.com/NixOS/nixpkgs/commit/b51505ab71585f9938ebae51f11f4abbef8fedb5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b51505ab71585f9938ebae51f11f4abbef8fedb5..pull/518599/head))
Merge: [`ba8bac011e0952abc809b555ae0009e4adcfa9eb`](https://github.com/NixOS/nixpkgs/commit/ba8bac011e0952abc809b555ae0009e4adcfa9eb)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/25621630811

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.pyquil
- python313Packages.pyquil.dist
- python314Packages.pyquil
- python314Packages.pyquil.dist

  :white_check_mark: 9 packages built:

- python313Packages.qcs-api-client-common
- python313Packages.qcs-api-client-common.dist
- python313Packages.qcs-sdk-python
- python313Packages.qcs-sdk-python.dist
- python314Packages.qcs-api-client-common
- python314Packages.qcs-api-client-common.dist
- python314Packages.qcs-sdk-python
- python314Packages.qcs-sdk-python.dist
- tests.config-nix-unit

---

Error logs: `x86_64-linux`

python313Packages.pyquil
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built pyquil-4.17.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/pyquil-4.17.0...OK
Repacking wheel as ./pyquil-4.17.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pyquil-4.17.0-py3-none-any.whl
  - quil&lt;0.18,&gt;=0.15.3 not satisfied by version 0.35.0</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python313Packages.pyquil
- python313Packages.pyquil.dist
- python314Packages.pyquil
- python314Packages.pyquil.dist

  :white_check_mark: 9 packages built:

- python313Packages.qcs-api-client-common
- python313Packages.qcs-api-client-common.dist
- python313Packages.qcs-sdk-python
- python313Packages.qcs-sdk-python.dist
- python314Packages.qcs-api-client-common
- python314Packages.qcs-api-client-common.dist
- python314Packages.qcs-sdk-python
- python314Packages.qcs-sdk-python.dist
- tests.config-nix-unit

---

Error logs: `aarch64-linux`

python313Packages.pyquil
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built pyquil-4.17.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/pyquil-4.17.0...OK
Repacking wheel as ./pyquil-4.17.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pyquil-4.17.0-py3-none-any.whl
  - quil&lt;0.18,&gt;=0.15.3 not satisfied by version 0.35.0</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.pyquil
- python313Packages.pyquil.dist
- python314Packages.pyquil
- python314Packages.pyquil.dist

  :white_check_mark: 9 packages built:

- python313Packages.qcs-api-client-common
- python313Packages.qcs-api-client-common.dist
- python313Packages.qcs-sdk-python
- python313Packages.qcs-sdk-python.dist
- python314Packages.qcs-api-client-common
- python314Packages.qcs-api-client-common.dist
- python314Packages.qcs-sdk-python
- python314Packages.qcs-sdk-python.dist
- tests.config-nix-unit

---

Error logs: `x86_64-darwin`

python313Packages.pyquil
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built pyquil-4.17.0-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-16210-1954392712/source/dist /nix/build/nix-16210-1954392712/source
Unpacking to: unpacked/pyquil-4.17.0...OK
Repacking wheel as ./pyquil-4.17.0-py3-none-any.whl...OK
/nix/build/nix-16210-1954392712/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pyquil-4.17.0-py3-none-any.whl
  - quil&lt;0.18,&gt;=0.15.3 not satisfied by version 0.35.0</pre>

python314Packages.pyquil
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built pyquil-4.17.0-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-16210-1954392713/source/dist /nix/build/nix-16210-1954392713/source
Unpacking to: unpacked/pyquil-4.17.0...OK
Repacking wheel as ./pyquil-4.17.0-py3-none-any.whl...OK
/nix/build/nix-16210-1954392713/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pyquil-4.17.0-py3-none-any.whl
  - quil&lt;0.18,&gt;=0.15.3 not satisfied by version 0.35.0</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.pyquil
- python313Packages.pyquil.dist
- python314Packages.pyquil
- python314Packages.pyquil.dist

  :white_check_mark: 9 packages built:

- python313Packages.qcs-api-client-common
- python313Packages.qcs-api-client-common.dist
- python313Packages.qcs-sdk-python
- python313Packages.qcs-sdk-python.dist
- python314Packages.qcs-api-client-common
- python314Packages.qcs-api-client-common.dist
- python314Packages.qcs-sdk-python
- python314Packages.qcs-sdk-python.dist
- tests.config-nix-unit

---

Error logs: `aarch64-darwin`

python313Packages.pyquil
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built pyquil-4.17.0-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-6023-212263751/source/dist /nix/build/nix-6023-212263751/source
Unpacking to: unpacked/pyquil-4.17.0...OK
Repacking wheel as ./pyquil-4.17.0-py3-none-any.whl...OK
/nix/build/nix-6023-212263751/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pyquil-4.17.0-py3-none-any.whl
  - quil&lt;0.18,&gt;=0.15.3 not satisfied by version 0.35.0</pre>

python314Packages.pyquil
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built pyquil-4.17.0-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-6023-212263752/source/dist /nix/build/nix-6023-212263752/source
Unpacking to: unpacked/pyquil-4.17.0...OK
Repacking wheel as ./pyquil-4.17.0-py3-none-any.whl...OK
/nix/build/nix-6023-212263752/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pyquil-4.17.0-py3-none-any.whl
  - quil&lt;0.18,&gt;=0.15.3 not satisfied by version 0.35.0</pre>
