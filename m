From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.kfactory: 2.0.0 -> 2.3.0
Date: Sat, 31 Jan 2026 12:00:46 +0000
Message-ID: <485375.c3828257394@nixpkgs.nixlore.dev>
In-Reply-To: <485375@nixpkgs.nixlore.dev>
References: <485375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485375#issuecomment-3828257394
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 485375`
Commit: `9f6e49f7cd5708d085739fb91c9c1aa2a21843f4`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist

  :white_check_mark: 2 packages built:

- python313Packages.kfactory
- python313Packages.kfactory.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist

  :white_check_mark: 2 packages built:

- python313Packages.kfactory
- python313Packages.kfactory.dist

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist

  :white_check_mark: 2 packages built:

- python313Packages.kfactory
- python313Packages.kfactory.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist

  :white_check_mark: 2 packages built:

- python313Packages.kfactory
- python313Packages.kfactory.dist

---

Error logs: `x86_64-linux`

python313Packages.gdsfactory
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built gdsfactory-9.20.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/gdsfactory-9.20.1...OK
Repacking wheel as ./gdsfactory-9.20.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gdsfactory-9.20.1-py3-none-any.whl
  - kfactory&lt;2.1,&gt;=2 not satisfied by version 2.3.0</pre>

---

Error logs: `aarch64-linux`

python313Packages.gdsfactory
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built gdsfactory-9.20.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/gdsfactory-9.20.1...OK
Repacking wheel as ./gdsfactory-9.20.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gdsfactory-9.20.1-py3-none-any.whl
  - kfactory&lt;2.1,&gt;=2 not satisfied by version 2.3.0</pre>

---

Error logs: `x86_64-darwin`

python313Packages.gdsfactory
<pre>Running phase: patchPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built gdsfactory-9.20.1-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-43875-2334134150/source/dist /nix/var/nix/builds/nix-43875-2334134150/source
Unpacking to: unpacked/gdsfactory-9.20.1...OK
Repacking wheel as ./gdsfactory-9.20.1-py3-none-any.whl...OK
/nix/var/nix/builds/nix-43875-2334134150/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gdsfactory-9.20.1-py3-none-any.whl
  - kfactory&lt;2.1,&gt;=2 not satisfied by version 2.3.0</pre>

---

Error logs: `aarch64-darwin`

python313Packages.gdsfactory
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built gdsfactory-9.20.1-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-43749-2820562760/source/dist /nix/var/nix/builds/nix-43749-2820562760/source
Unpacking to: unpacked/gdsfactory-9.20.1...OK
Repacking wheel as ./gdsfactory-9.20.1-py3-none-any.whl...OK
/nix/var/nix/builds/nix-43749-2820562760/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gdsfactory-9.20.1-py3-none-any.whl
  - kfactory&lt;2.1,&gt;=2 not satisfied by version 2.3.0</pre>
