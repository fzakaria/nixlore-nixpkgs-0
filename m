From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.app-model: 0.4.0 -> 0.5.1
Date: Wed, 21 Jan 2026 23:11:03 +0000
Message-ID: <482460.c3781555851@nixpkgs.nixlore.dev>
In-Reply-To: <482460@nixpkgs.nixlore.dev>
References: <482460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482460#issuecomment-3781555851
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 482460`
Commit: `b783c7be89873e81353d440fb4bcaa5c56564343`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- napari
- napari.dist

  :white_check_mark: 4 packages built:

- python313Packages.app-model
- python313Packages.app-model.dist
- python314Packages.app-model
- python314Packages.app-model.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- napari
- napari.dist

  :white_check_mark: 4 packages built:

- python313Packages.app-model
- python313Packages.app-model.dist
- python314Packages.app-model
- python314Packages.app-model.dist

---
### `x86_64-darwin`

  :white_check_mark: 4 packages built:

- python313Packages.app-model
- python313Packages.app-model.dist
- python314Packages.app-model
- python314Packages.app-model.dist

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- python313Packages.app-model
- python313Packages.app-model.dist
- python314Packages.app-model
- python314Packages.app-model.dist

---

Error logs: `x86_64-linux`

napari
<pre>adding &#x27;napari_builtins/_tests/test_reader.py&#x27;
adding &#x27;napari_builtins/_tests/test_writer.py&#x27;
adding &#x27;napari_builtins/io/__init__.py&#x27;
adding &#x27;napari_builtins/io/_read.py&#x27;
adding &#x27;napari_builtins/io/_write.py&#x27;
adding &#x27;napari-0.6.4.dist-info/METADATA&#x27;
adding &#x27;napari-0.6.4.dist-info/WHEEL&#x27;
adding &#x27;napari-0.6.4.dist-info/entry_points.txt&#x27;
adding &#x27;napari-0.6.4.dist-info/top_level.txt&#x27;
adding &#x27;napari-0.6.4.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built napari-0.6.4-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for napari-0.6.4-py3-none-any.whl
  - app-model&lt;0.5.0,&gt;=0.4.0 not satisfied by version 0.5.1
  - vispy&lt;0.16,&gt;=0.15.2 not satisfied by version 0.16.1</pre>

---

Error logs: `aarch64-linux`

napari
<pre>adding &#x27;napari_builtins/_tests/test_ndims_balls.py&#x27;
adding &#x27;napari_builtins/_tests/test_reader.py&#x27;
adding &#x27;napari_builtins/_tests/test_writer.py&#x27;
adding &#x27;napari_builtins/io/__init__.py&#x27;
adding &#x27;napari_builtins/io/_read.py&#x27;
adding &#x27;napari_builtins/io/_write.py&#x27;
adding &#x27;napari-0.6.4.dist-info/METADATA&#x27;
adding &#x27;napari-0.6.4.dist-info/WHEEL&#x27;
adding &#x27;napari-0.6.4.dist-info/entry_points.txt&#x27;
adding &#x27;napari-0.6.4.dist-info/top_level.txt&#x27;
adding &#x27;napari-0.6.4.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built napari-0.6.4-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for napari-0.6.4-py3-none-any.whl
  - app-model&lt;0.5.0,&gt;=0.4.0 not satisfied by version 0.5.1
  - vispy&lt;0.16,&gt;=0.15.2 not satisfied by version 0.16.1</pre>
