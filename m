From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pylance: 14.0.2 -> 14.0.3; python3Packages.lancedb: 0.40.0 -> 0.41.0
Date: Thu, 19 Nov 2026 00:01:45 +0000
Message-ID: <589903.c6995306450@nixpkgs.nixlore.dev>
In-Reply-To: <589903@nixpkgs.nixlore.dev>
References: <589903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589903#issuecomment-6995306450
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 589903`
Commit: `e12672019032eef0798e42c508f4e4f1b1e3334d`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- crewai
- python314Packages.crewai
- python313Packages.crewai

  ✅ 4 packages built:

- python314Packages.lancedb
- python314Packages.pylance
- python313Packages.pylance
- python313Packages.lancedb

---
### `aarch64-linux`

  ❌ 3 packages failed to build:

- crewai
- python314Packages.crewai
- python313Packages.crewai

  ✅ 4 packages built:

- python314Packages.pylance
- python314Packages.lancedb
- python313Packages.pylance
- python313Packages.lancedb

---
### `aarch64-darwin`

  ✅ 4 packages built:

- python314Packages.pylance
- python314Packages.lancedb
- python313Packages.pylance
- python313Packages.lancedb

---

crewai
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built crewai-1.15.18-py3-none-any.whl
Finished creating a wheel...
/build/source/lib/crewai/dist /build/source/lib/crewai
Unpacking to: unpacked/crewai-1.15.18...OK
Repacking wheel as ./crewai-1.15.18-py3-none-any.whl...OK
/build/source/lib/crewai
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for crewai-1.15.18-py3-none-any.whl
  - aiosqlite~=0.21.0 not satisfied by version 0.22.1</pre>

---

crewai
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built crewai-1.15.18-py3-none-any.whl
Finished creating a wheel...
/build/source/lib/crewai/dist /build/source/lib/crewai
Unpacking to: unpacked/crewai-1.15.18...OK
Repacking wheel as ./crewai-1.15.18-py3-none-any.whl...OK
/build/source/lib/crewai
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for crewai-1.15.18-py3-none-any.whl
  - aiosqlite~=0.21.0 not satisfied by version 0.22.1</pre>
