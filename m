From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cynthion: make udev rules accessible
Date: Sat, 23 Aug 2025 18:01:04 +0000
Message-ID: <436000.r3148619341@nixpkgs.nixlore.dev>
In-Reply-To: <436000@nixpkgs.nixlore.dev>
References: <436000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436000#pullrequestreview-3148619341
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436000`
Commit: `ca8fbbe3a36c0ad54ec0b047f5747b9841e43ead`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python312Packages.cynthion
- python312Packages.cynthion.dist

  :white_check_mark: 10 packages built:

- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
- python312Packages.luna-soc
- python312Packages.luna-soc.dist
- python312Packages.luna-usb
- python312Packages.luna-usb.dist
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python312Packages.cynthion
- python312Packages.cynthion.dist

  :white_check_mark: 10 packages built:

- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
- python312Packages.luna-soc
- python312Packages.luna-soc.dist
- python312Packages.luna-usb
- python312Packages.luna-usb.dist
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- python312Packages.cynthion
- python312Packages.cynthion.dist

  :white_check_mark: 10 packages built:

- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
- python312Packages.luna-soc
- python312Packages.luna-soc.dist
- python312Packages.luna-usb
- python312Packages.luna-usb.dist
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python312Packages.cynthion
- python312Packages.cynthion.dist

  :white_check_mark: 10 packages built:

- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)
- python312Packages.luna-soc
- python312Packages.luna-soc.dist
- python312Packages.luna-usb
- python312Packages.luna-usb.dist
- python313Packages.luna-soc
- python313Packages.luna-soc.dist
- python313Packages.luna-usb
- python313Packages.luna-usb.dist

---

Error logs: `x86_64-linux`

python312Packages.cynthion
<pre>adding 'cynthion-0.2.3.dist-info/top_level.txt'
adding 'cynthion-0.2.3.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
Successfully built cynthion-0.2.3-py3-none-any.whl
Finished creating a wheel...
/build/source/cynthion/python/dist /build/source/cynthion/python
Unpacking to: unpacked/cynthion-0.2.3...OK
Repacking wheel as ./cynthion-0.2.3-py3-none-any.whl...OK
/build/source/cynthion/python
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {"action":"setPhase","phase":"pythonRuntimeDepsCheckHook"}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cynthion-0.2.3-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix {"action":"setPhase","phase":"installPhase"}
Executing pypaInstallPhase
Successfully installed cynthion-0.2.3-py3-none-any.whl
cp: cannot stat '/nix/store/i0iiy40s6ky6v23f6gy9ppy5ahxxsnna-python3.12-cynthion-0.2.3/lib/python3.13/site-packages/cynthion/assets/54-cynthion.rules': No such file or directory</pre>

---

Error logs: `aarch64-linux`

python312Packages.cynthion
<pre>adding 'cynthion-0.2.3.dist-info/WHEEL'
adding 'cynthion-0.2.3.dist-info/entry_points.txt'
adding 'cynthion-0.2.3.dist-info/top_level.txt'
adding 'cynthion-0.2.3.dist-info/RECORD'
removing build/bdist.linux-aarch64/wheel
Successfully built cynthion-0.2.3-py3-none-any.whl
Finished creating a wheel...
/build/source/cynthion/python/dist /build/source/cynthion/python
Unpacking to: unpacked/cynthion-0.2.3...OK
Repacking wheel as ./cynthion-0.2.3-py3-none-any.whl...OK
/build/source/cynthion/python
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cynthion-0.2.3-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed cynthion-0.2.3-py3-none-any.whl
cp: cannot stat '/nix/store/bmcj78wsk0fvcy8q9c0mh9dhsahi338r-python3.12-cynthion-0.2.3/lib/python3.13/site-packages/cynthion/assets/54-cynthion.rules': No such file or directory</pre>

---

Error logs: `x86_64-darwin`

python312Packages.cynthion
<pre>adding 'cynthion-0.2.3.dist-info/top_level.txt'
adding 'cynthion-0.2.3.dist-info/RECORD'
removing build/bdist.macosx-11.3-x86_64/wheel
Successfully built cynthion-0.2.3-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-build-python3.12-cynthion-0.2.3.drv-1/source/cynthion/python/dist /nix/var/nix/builds/nix-build-python3.12-cynthion-0.2.3.drv-1/source/cynthion/python
Unpacking to: unpacked/cynthion-0.2.3...OK
Repacking wheel as ./cynthion-0.2.3-py3-none-any.whl...OK
/nix/var/nix/builds/nix-build-python3.12-cynthion-0.2.3.drv-1/source/cynthion/python
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cynthion-0.2.3-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed cynthion-0.2.3-py3-none-any.whl
cp: cannot stat '/nix/store/9mz4rjal260w7j4mmmsaliscvl67d1kv-python3.12-cynthion-0.2.3/lib/python3.13/site-packages/cynthion/assets/54-cynthion.rules': No such file or directory</pre>

---

Error logs: `aarch64-darwin`

python312Packages.cynthion
<pre>adding 'cynthion-0.2.3.dist-info/top_level.txt'
adding 'cynthion-0.2.3.dist-info/RECORD'
removing build/bdist.macosx-11.3-arm64/wheel
Successfully built cynthion-0.2.3-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-build-python3.12-cynthion-0.2.3.drv-0/source/cynthion/python/dist /nix/var/nix/builds/nix-build-python3.12-cynthion-0.2.3.drv-0/source/cynthion/python
Unpacking to: unpacked/cynthion-0.2.3...OK
Repacking wheel as ./cynthion-0.2.3-py3-none-any.whl...OK
/nix/var/nix/builds/nix-build-python3.12-cynthion-0.2.3.drv-0/source/cynthion/python
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cynthion-0.2.3-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed cynthion-0.2.3-py3-none-any.whl
cp: cannot stat '/nix/store/73n12f974hdbqic84pvspj8bb4f4f2i7-python3.12-cynthion-0.2.3/lib/python3.13/site-packages/cynthion/assets/54-cynthion.rules': No such file or directory</pre>
