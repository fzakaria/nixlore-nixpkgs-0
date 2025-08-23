From: "karstx" <karstx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cynthion: make udev rules accessible
Date: Sat, 23 Aug 2025 07:09:57 +0000
Message-ID: <436000.r3147252474@nixpkgs.nixlore.dev>
In-Reply-To: <436000@nixpkgs.nixlore.dev>
References: <436000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436000#pullrequestreview-3147252474
X-GitHub-Login: karstx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436000`
Commit: `ef5ed0e16fcd685f5df53e8674787549ea7b3188`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python312Packages.cynthion
- python312Packages.cynthion.dist

  :white_check_mark: 2 packages built:

- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python312Packages.cynthion
- python312Packages.cynthion.dist

  :white_check_mark: 2 packages built:

- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- python312Packages.cynthion
- python312Packages.cynthion.dist

  :white_check_mark: 2 packages built:

- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python312Packages.cynthion
- python312Packages.cynthion.dist

  :white_check_mark: 2 packages built:

- cynthion (python313Packages.cynthion)
- cynthion.dist (python313Packages.cynthion.dist)

---

Error logs: `x86_64-linux`

python312Packages.cynthion
<pre>copying src/commands/cynthion_info.py -> build/lib/cynthion/commands
copying src/commands/cynthion_run.py -> build/lib/cynthion/commands
copying src/commands/cli.py -> build/lib/cynthion/commands
creating build/lib/cynthion/gateware
copying src/gateware/__init__.py -> build/lib/cynthion/gateware
creating build/lib/cynthion/interfaces
copying src/interfaces/led.py -> build/lib/cynthion/interfaces
copying src/interfaces/gpio.py -> build/lib/cynthion/interfaces
copying src/interfaces/__init__.py -> build/lib/cynthion/interfaces
creating build/lib/cynthion/selftest
copying src/selftest/registers.py -> build/lib/cynthion/selftest
copying src/selftest/gateware.py -> build/lib/cynthion/selftest
copying src/selftest/__init__.py -> build/lib/cynthion/selftest
copying src/selftest/host.py -> build/lib/cynthion/selftest
creating build/lib/cynthion/gateware/analyzer
copying src/gateware/analyzer/top.py -> build/lib/cynthion/gateware/analyzer
copying src/gateware/analyzer/analyzer.py -> build/lib/cynthion/gateware/analyzer
copying src/gateware/analyzer/fifo.py -> build/lib/cynthion/gateware/analyzer
creating build/lib/cynthion/gateware/selftest
copying src/gateware/selftest/top.py -> build/lib/cynthion/</pre>

---

Error logs: `aarch64-linux`

python312Packages.cynthion
<pre>copying src/commands/cli.py -> build/lib/cynthion/commands
copying src/commands/util.py -> build/lib/cynthion/commands
creating build/lib/cynthion/boards
copying src/boards/cynthion_moondancer.py -> build/lib/cynthion/boards
copying src/boards/__init__.py -> build/lib/cynthion/boards
creating build/lib/cynthion/selftest
copying src/selftest/gateware.py -> build/lib/cynthion/selftest
copying src/selftest/__init__.py -> build/lib/cynthion/selftest
copying src/selftest/registers.py -> build/lib/cynthion/selftest
copying src/selftest/host.py -> build/lib/cynthion/selftest
creating build/lib/cynthion/interfaces
copying src/interfaces/led.py -> build/lib/cynthion/interfaces
copying src/interfaces/__init__.py -> build/lib/cynthion/interfaces
copying src/interfaces/gpio.py -> build/lib/cynthion/interfaces
creating build/lib/cynthion/gateware/facedancer
copying src/gateware/facedancer/advertiser.py -> build/lib/cynthion/gateware/facedancer
copying src/gateware/facedancer/top.py -> build/lib/cynthion/gateware/facedancer
copying src/gateware/facedancer/info.py -> build/lib/cynthion/gateware/facedancer
creating build/lib/cynthion/gateware/selftest
copying src/gateware/selftest/top.py -> bui</pre>

---

Error logs: `x86_64-darwin`

python312Packages.cynthion
<pre>adding 'cynthion-0.2.2.dist-info/top_level.txt'
adding 'cynthion-0.2.2.dist-info/RECORD'
removing build/bdist.macosx-11.3-x86_64/wheel
Successfully built cynthion-0.2.2-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-build-python3.12-cynthion-0.2.2.drv-1/source/cynthion/python/dist /nix/var/nix/builds/nix-build-python3.12-cynthion-0.2.2.drv-1/source/cynthion/python
Unpacking to: unpacked/cynthion-0.2.2...OK
Repacking wheel as ./cynthion-0.2.2-py3-none-any.whl...OK
/nix/var/nix/builds/nix-build-python3.12-cynthion-0.2.2.drv-1/source/cynthion/python
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cynthion-0.2.2-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed cynthion-0.2.2-py3-none-any.whl
cp: cannot stat '/nix/store/h5jhm38h9n3clcsbr78wjw9nb8k0xlvk-python3.12-cynthion-0.2.2/lib/python3.13/site-packages/cynthion/assets/54-cynthion.rules': No such file or directory</pre>

---

Error logs: `aarch64-darwin`

python312Packages.cynthion
<pre>adding 'cynthion-0.2.2.dist-info/top_level.txt'
adding 'cynthion-0.2.2.dist-info/RECORD'
removing build/bdist.macosx-11.3-arm64/wheel
Successfully built cynthion-0.2.2-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-build-python3.12-cynthion-0.2.2.drv-0/source/cynthion/python/dist /nix/var/nix/builds/nix-build-python3.12-cynthion-0.2.2.drv-0/source/cynthion/python
Unpacking to: unpacked/cynthion-0.2.2...OK
Repacking wheel as ./cynthion-0.2.2-py3-none-any.whl...OK
/nix/var/nix/builds/nix-build-python3.12-cynthion-0.2.2.drv-0/source/cynthion/python
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cynthion-0.2.2-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { "action": "setPhase", "phase": "installPhase" }
Executing pypaInstallPhase
Successfully installed cynthion-0.2.2-py3-none-any.whl
cp: cannot stat '/nix/store/lgjqawiqwvykzsvrh37fz6krhls2414w-python3.12-cynthion-0.2.2/lib/python3.13/site-packages/cynthion/assets/54-cynthion.rules': No such file or directory</pre>

---

You should also add `udevCheckHook` to the `nativeBuildInputs`
