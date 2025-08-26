From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.rawpy: fix build
Date: Tue, 26 Aug 2025 14:35:35 +0000
Message-ID: <437098.c3224442137@nixpkgs.nixlore.dev>
In-Reply-To: <437098@nixpkgs.nixlore.dev>
References: <437098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437098#issuecomment-3224442137
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 437098`

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/17240584172

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- rclip
- rclip.dist

  :white_check_mark: 4 packages built:

- python312Packages.rawpy
- python312Packages.rawpy.dist
- python313Packages.rawpy
- python313Packages.rawpy.dist

---

Error logs: `x86_64-linux`

rclip
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built rclip-2.0.5-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/rclip-2.0.5...OK
Repacking wheel as ./rclip-2.0.5-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for rclip-2.0.5-py3-none-any.whl
  - open-clip-torch<3.0.0,>=2.24.0 not satisfied by version 3.0.0</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- rclip
- rclip.dist

  :white_check_mark: 4 packages built:

- python312Packages.rawpy
- python312Packages.rawpy.dist
- python313Packages.rawpy
- python313Packages.rawpy.dist

---

Error logs: `aarch64-linux`

rclip
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built rclip-2.0.5-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/rclip-2.0.5...OK
Repacking wheel as ./rclip-2.0.5-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for rclip-2.0.5-py3-none-any.whl
  - open-clip-torch<3.0.0,>=2.24.0 not satisfied by version 3.0.0</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- rclip
- rclip.dist

  :white_check_mark: 4 packages built:

- python312Packages.rawpy
- python312Packages.rawpy.dist
- python313Packages.rawpy
- python313Packages.rawpy.dist

---

Error logs: `x86_64-darwin`

rclip
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built rclip-2.0.5-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-build-rclip-2.0.5.drv-4422-3017211318/source/dist /nix/build/nix-build-rclip-2.0.5.drv-4422-3017211318/source
Unpacking to: unpacked/rclip-2.0.5...OK
Repacking wheel as ./rclip-2.0.5-py3-none-any.whl...OK
/nix/build/nix-build-rclip-2.0.5.drv-4422-3017211318/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for rclip-2.0.5-py3-none-any.whl
  - open-clip-torch<3.0.0,>=2.24.0 not satisfied by version 3.0.0</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- rclip
- rclip.dist

  :white_check_mark: 4 packages built:

- python312Packages.rawpy
- python312Packages.rawpy.dist
- python313Packages.rawpy
- python313Packages.rawpy.dist

---

Error logs: `aarch64-darwin`

rclip
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built rclip-2.0.5-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-build-rclip-2.0.5.drv-2918-981975919/source/dist /nix/build/nix-build-rclip-2.0.5.drv-2918-981975919/source
Unpacking to: unpacked/rclip-2.0.5...OK
Repacking wheel as ./rclip-2.0.5-py3-none-any.whl...OK
/nix/build/nix-build-rclip-2.0.5.drv-2918-981975919/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for rclip-2.0.5-py3-none-any.whl
  - open-clip-torch<3.0.0,>=2.24.0 not satisfied by version 3.0.0</pre>
