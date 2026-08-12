From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] klayout: 0.30.8 -> 0.30.10
Date: Wed, 12 Aug 2026 10:36:35 +0000
Message-ID: <551803.c5265582343@nixpkgs.nixlore.dev>
In-Reply-To: <551803@nixpkgs.nixlore.dev>
References: <551803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551803#issuecomment-5265582343
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 551803`
Commit: `38bcb89862aad6acd5969bdac2fa1443a8bdc471`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.gdsfactory
- python313Packages.kfactory

  :white_check_mark: 4 packages built:

- klayout
- lctime
- python313Packages.klayout
- python314Packages.klayout

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.gdsfactory
- python313Packages.kfactory

  :white_check_mark: 4 packages built:

- klayout
- lctime
- python313Packages.klayout
- python314Packages.klayout

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.gdsfactory
- python313Packages.kfactory

  :white_check_mark: 4 packages built:

- klayout
- lctime
- python313Packages.klayout
- python314Packages.klayout

---

python313Packages.kfactory
<pre>adding &#x27;kfactory/widgets/interactive.py&#x27;
adding &#x27;kfactory-2.5.3.dist-info/licenses/LICENSE&#x27;
adding &#x27;kfactory-2.5.3.dist-info/METADATA&#x27;
adding &#x27;kfactory-2.5.3.dist-info/WHEEL&#x27;
adding &#x27;kfactory-2.5.3.dist-info/entry_points.txt&#x27;
adding &#x27;kfactory-2.5.3.dist-info/top_level.txt&#x27;
adding &#x27;kfactory-2.5.3.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built kfactory-2.5.3-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/kfactory-2.5.3...OK
Repacking wheel as ./kfactory-2.5.3-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for kfactory-2.5.3-py3-none-any.whl
  - typer&lt;0.25,&gt;=0.21.1 not satisfied by version 0.25.1</pre>

---

python313Packages.kfactory
<pre>adding &#x27;kfactory/widgets/__init__.py&#x27;
adding &#x27;kfactory/widgets/interactive.py&#x27;
adding &#x27;kfactory-2.5.3.dist-info/licenses/LICENSE&#x27;
adding &#x27;kfactory-2.5.3.dist-info/METADATA&#x27;
adding &#x27;kfactory-2.5.3.dist-info/WHEEL&#x27;
adding &#x27;kfactory-2.5.3.dist-info/entry_points.txt&#x27;
adding &#x27;kfactory-2.5.3.dist-info/top_level.txt&#x27;
adding &#x27;kfactory-2.5.3.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built kfactory-2.5.3-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/kfactory-2.5.3...OK
Repacking wheel as ./kfactory-2.5.3-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for kfactory-2.5.3-py3-none-any.whl
  - typer&lt;0.25,&gt;=0.21.1 not satisfied by version 0.25.1</pre>

---

python313Packages.kfactory
<pre>adding &#x27;kfactory/widgets/__init__.py&#x27;
adding &#x27;kfactory/widgets/interactive.py&#x27;
adding &#x27;kfactory-2.5.3.dist-info/licenses/LICENSE&#x27;
adding &#x27;kfactory-2.5.3.dist-info/METADATA&#x27;
adding &#x27;kfactory-2.5.3.dist-info/WHEEL&#x27;
adding &#x27;kfactory-2.5.3.dist-info/entry_points.txt&#x27;
adding &#x27;kfactory-2.5.3.dist-info/top_level.txt&#x27;
adding &#x27;kfactory-2.5.3.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built kfactory-2.5.3-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-33948-732050749/source/dist /nix/var/nix/builds/nix-33948-732050749/source
Unpacking to: unpacked/kfactory-2.5.3...OK
Repacking wheel as ./kfactory-2.5.3-py3-none-any.whl...OK
/nix/var/nix/builds/nix-33948-732050749/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for kfactory-2.5.3-py3-none-any.whl
  - typer&lt;0.25,&gt;=0.21.1 not satisfied by version 0.25.1</pre>
