From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pycrdt: 0.12.40 -> 0.12.42
Date: Thu, 30 Oct 2025 14:03:56 +0000
Message-ID: <456969.c3468187825@nixpkgs.nixlore.dev>
In-Reply-To: <456969@nixpkgs.nixlore.dev>
References: <456969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456969#issuecomment-3468187825
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 456969`
Commit: `f88cf0d931a1fa0dcd6a6ee963820a076a46ef3b`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- python312Packages.jupyter-collaboration
- python312Packages.jupyter-collaboration.dist
- python312Packages.jupyter-server-ydoc
- python312Packages.jupyter-server-ydoc.dist
- python312Packages.pycrdt-websocket
- python312Packages.pycrdt-websocket.dist
- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist
- python313Packages.jupyter-server-ydoc
- python313Packages.jupyter-server-ydoc.dist
- python313Packages.pycrdt-websocket
- python313Packages.pycrdt-websocket.dist

  :white_check_mark: 12 packages built:

- lasuite-docs
- lasuite-docs.dist
- open-webui
- open-webui.dist
- python312Packages.jupyter-ydoc
- python312Packages.jupyter-ydoc.dist
- python312Packages.pycrdt
- python312Packages.pycrdt.dist
- python313Packages.jupyter-ydoc
- python313Packages.jupyter-ydoc.dist
- python313Packages.pycrdt
- python313Packages.pycrdt.dist

---
### `aarch64-linux`

  :x: 12 packages failed to build:

- python312Packages.jupyter-collaboration
- python312Packages.jupyter-collaboration.dist
- python312Packages.jupyter-server-ydoc
- python312Packages.jupyter-server-ydoc.dist
- python312Packages.pycrdt-websocket
- python312Packages.pycrdt-websocket.dist
- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist
- python313Packages.jupyter-server-ydoc
- python313Packages.jupyter-server-ydoc.dist
- python313Packages.pycrdt-websocket
- python313Packages.pycrdt-websocket.dist

  :white_check_mark: 10 packages built:

- lasuite-docs
- lasuite-docs.dist
- python312Packages.jupyter-ydoc
- python312Packages.jupyter-ydoc.dist
- python312Packages.pycrdt
- python312Packages.pycrdt.dist
- python313Packages.jupyter-ydoc
- python313Packages.jupyter-ydoc.dist
- python313Packages.pycrdt
- python313Packages.pycrdt.dist

---
### `x86_64-darwin`

  :x: 14 packages failed to build:

- lasuite-docs
- lasuite-docs.dist
- python312Packages.jupyter-collaboration
- python312Packages.jupyter-collaboration.dist
- python312Packages.jupyter-server-ydoc
- python312Packages.jupyter-server-ydoc.dist
- python312Packages.pycrdt-websocket
- python312Packages.pycrdt-websocket.dist
- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist
- python313Packages.jupyter-server-ydoc
- python313Packages.jupyter-server-ydoc.dist
- python313Packages.pycrdt-websocket
- python313Packages.pycrdt-websocket.dist

  :white_check_mark: 8 packages built:

- python312Packages.jupyter-ydoc
- python312Packages.jupyter-ydoc.dist
- python312Packages.pycrdt
- python312Packages.pycrdt.dist
- python313Packages.jupyter-ydoc
- python313Packages.jupyter-ydoc.dist
- python313Packages.pycrdt
- python313Packages.pycrdt.dist

---
### `aarch64-darwin`

  :x: 14 packages failed to build:

- lasuite-docs
- lasuite-docs.dist
- python312Packages.jupyter-collaboration
- python312Packages.jupyter-collaboration.dist
- python312Packages.jupyter-server-ydoc
- python312Packages.jupyter-server-ydoc.dist
- python312Packages.pycrdt-websocket
- python312Packages.pycrdt-websocket.dist
- python313Packages.jupyter-collaboration
- python313Packages.jupyter-collaboration.dist
- python313Packages.jupyter-server-ydoc
- python313Packages.jupyter-server-ydoc.dist
- python313Packages.pycrdt-websocket
- python313Packages.pycrdt-websocket.dist

  :white_check_mark: 8 packages built:

- python312Packages.jupyter-ydoc
- python312Packages.jupyter-ydoc.dist
- python312Packages.pycrdt
- python312Packages.pycrdt.dist
- python313Packages.jupyter-ydoc
- python313Packages.jupyter-ydoc.dist
- python313Packages.pycrdt
- python313Packages.pycrdt.dist

---

Error logs: `x86_64-linux`

python312Packages.pycrdt-websocket
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built pycrdt_websocket-0.16.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pycrdt_websocket-0.16.0-py3-none-any.whl
  - pycrdt-store not installed</pre>

---

Error logs: `aarch64-linux`

python312Packages.pycrdt-websocket
<pre>unpacking source archive /nix/store/pym557910x2zrvfrn01mljir7icz3xdz-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tests/yjs_client_2.js&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built pycrdt_websocket-0.16.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pycrdt_websocket-0.16.0-py3-none-any.whl
  - pycrdt-store not installed</pre>

---

Error logs: `x86_64-darwin`

lasuite-docs
<pre>    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 919, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 879, in _load_backward_compatible
  File &quot;/nix/store/820k18z0c4y59dsczzz423y5ga87c2dj-python3.13-django-configurations-2.5.1/lib/python3.13/site-packages/configurations/importer.py&quot;, line 152, in load_module
    self.spec.loader.exec_module(mod)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1027, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/var/nix/builds/nix-83445-1101498137/source/src/backend/impress/settings.py&quot;, line 915, in &lt;module&gt;
    class Production(Base):
    ...&lt;74 lines&gt;...
        }
  File &quot;/nix/var/nix/builds/nix-83445-1101498137/source/src/backend/impress/settings.py&quot;, line 930, in Production
    gethostbyname(gethostname()),
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^
socket.gaierror: [Errno 8] nodename nor servname provided, or not known</pre>

python312Packages.pycrdt-websocket
<pre>Running phase: unpackPhase
unpacking source archive /nix/store/pym557910x2zrvfrn01mljir7icz3xdz-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tests/yjs_client_2.js&quot;
Running phase: patchPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built pycrdt_websocket-0.16.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pycrdt_websocket-0.16.0-py3-none-any.whl
  - pycrdt-store not installed</pre>

---

Error logs: `aarch64-darwin`

lasuite-docs
<pre>    return _bootstrap._gcd_import(name[level:], package, level)
           ~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1387, in _gcd_import
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1360, in _find_and_load
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 1331, in _find_and_load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 919, in _load_unlocked
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 879, in _load_backward_compatible
  File &quot;/nix/store/6pwy59nlygnfvbdr9bvlnrh58fj7p65q-python3.13-django-configurations-2.5.1/lib/python3.13/site-packages/configurations/importer.py&quot;, line 152, in load_module
    self.spec.loader.exec_module(mod)
    ~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^
  File &quot;&lt;frozen importlib._bootstrap_external&gt;&quot;, line 1027, in exec_module
  File &quot;&lt;frozen importlib._bootstrap&gt;&quot;, line 488, in _call_with_frames_removed
  File &quot;/nix/var/nix/builds/nix-83902-312248219/source/src/backend/impress/settings.py&quot;, line 915, in &lt;module&gt;
    class Production(Base):
    ...&lt;74 lines&gt;...
        }
  File &quot;/nix/var/nix/builds/nix-83902-312248219/source/src/backend/impress/settings.py&quot;, line 930, in Production
    gethostbyname(gethostname()),
    ~~~~~~~~~~~~~^^^^^^^^^^^^^^^
socket.gaierror: [Errno 8] nodename nor servname provided, or not known</pre>

python312Packages.pycrdt-websocket
<pre>unpacking source archive /nix/store/pym557910x2zrvfrn01mljir7icz3xdz-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tests/yjs_client_2.js&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built pycrdt_websocket-0.16.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pycrdt_websocket-0.16.0-py3-none-any.whl
  - pycrdt-store not installed</pre>
