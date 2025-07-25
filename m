From: "Bot-wxt1221" <Bot-wxt1221@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python313Packages.rfc3161-client: 1.0.1 -> 1.0.3; python313Packages.sigstore: 3.6.2 -> 3.6.4
Date: Fri, 25 Jul 2025 14:12:00 +0000
Message-ID: <428308.c3117967328@nixpkgs.nixlore.dev>
In-Reply-To: <428308@nixpkgs.nixlore.dev>
References: <428308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428308#issuecomment-3117967328
X-GitHub-Login: Bot-wxt1221
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# [nixpkgs-reviewd](https://github.com/Bot-wxt1221/nixpkgs-reviewd) workflow finished

**Status and logs**: https://github.com/Bot-wxt1221/nixpkgs-reviewd/actions/runs/16522880719

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428308`
Commit: `595ba238a1dfa20d4b951128c8c9a2eaae873bf4`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.sigstore
- python312Packages.sigstore.dist
- python313Packages.sigstore
- python313Packages.sigstore.dist

  :white_check_mark: 4 packages built:

- python312Packages.rfc3161-client
- python312Packages.rfc3161-client.dist
- python313Packages.rfc3161-client
- python313Packages.rfc3161-client.dist

---

Error logs: `x86_64-linux`

python312Packages.sigstore
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built sigstore-3.6.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/sigstore-3.6.2...OK
Repacking wheel as ./sigstore-3.6.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sigstore-3.6.2-py3-none-any.whl
  - cryptography<45,>=42 not satisfied by version 45.0.4</pre>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428308`
Commit: `595ba238a1dfa20d4b951128c8c9a2eaae873bf4`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python312Packages.sigstore
- python312Packages.sigstore.dist
- python313Packages.sigstore
- python313Packages.sigstore.dist

  :white_check_mark: 4 packages built:

- python312Packages.rfc3161-client
- python312Packages.rfc3161-client.dist
- python313Packages.rfc3161-client
- python313Packages.rfc3161-client.dist

---

Error logs: `aarch64-darwin`

python312Packages.sigstore
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built sigstore-3.6.2-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-build-python3.12-sigstore-python-3.6.2.drv-43262-1199563702/source/dist /nix/var/nix/builds/nix-build-python3.12-sigstore-python-3.6.2.drv-43262-1199563702/source
Unpacking to: unpacked/sigstore-3.6.2...OK
Repacking wheel as ./sigstore-3.6.2-py3-none-any.whl...OK
/nix/var/nix/builds/nix-build-python3.12-sigstore-python-3.6.2.drv-43262-1199563702/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sigstore-3.6.2-py3-none-any.whl
  - cryptography<45,>=42 not satisfied by version 45.0.4</pre>

python313Packages.sigstore
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built sigstore-3.6.2-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-build-python3.13-sigstore-python-3.6.2.drv-43262-1199563703/source/dist /nix/var/nix/builds/nix-build-python3.13-sigstore-python-3.6.2.drv-43262-1199563703/source
Unpacking to: unpacked/sigstore-3.6.2...OK
Repacking wheel as ./sigstore-3.6.2-py3-none-any.whl...OK
/nix/var/nix/builds/nix-build-python3.13-sigstore-python-3.6.2.drv-43262-1199563703/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sigstore-3.6.2-py3-none-any.whl
  - cryptography<45,>=42 not satisfied by version 45.0.4</pre>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428308`
Commit: `595ba238a1dfa20d4b951128c8c9a2eaae873bf4`

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- python312Packages.sigstore
- python312Packages.sigstore.dist
- python313Packages.sigstore
- python313Packages.sigstore.dist

  :white_check_mark: 4 packages built:

- python312Packages.rfc3161-client
- python312Packages.rfc3161-client.dist
- python313Packages.rfc3161-client
- python313Packages.rfc3161-client.dist

---

Error logs: `x86_64-darwin`

python312Packages.sigstore
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built sigstore-3.6.2-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-build-python3.12-sigstore-python-3.6.2.drv-58750-1445717245/source/dist /nix/var/nix/builds/nix-build-python3.12-sigstore-python-3.6.2.drv-58750-1445717245/source
Unpacking to: unpacked/sigstore-3.6.2...OK
Repacking wheel as ./sigstore-3.6.2-py3-none-any.whl...OK
/nix/var/nix/builds/nix-build-python3.12-sigstore-python-3.6.2.drv-58750-1445717245/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sigstore-3.6.2-py3-none-any.whl
  - cryptography<45,>=42 not satisfied by version 45.0.4</pre>

python313Packages.sigstore
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built sigstore-3.6.2-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-build-python3.13-sigstore-python-3.6.2.drv-58750-1445717244/source/dist /nix/var/nix/builds/nix-build-python3.13-sigstore-python-3.6.2.drv-58750-1445717244/source
Unpacking to: unpacked/sigstore-3.6.2...OK
Repacking wheel as ./sigstore-3.6.2-py3-none-any.whl...OK
/nix/var/nix/builds/nix-build-python3.13-sigstore-python-3.6.2.drv-58750-1445717244/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sigstore-3.6.2-py3-none-any.whl
  - cryptography<45,>=42 not satisfied by version 45.0.4</pre>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428308`
Commit: `595ba238a1dfa20d4b951128c8c9a2eaae873bf4`

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.sigstore
- python312Packages.sigstore.dist
- python313Packages.sigstore
- python313Packages.sigstore.dist

  :white_check_mark: 4 packages built:

- python312Packages.rfc3161-client
- python312Packages.rfc3161-client.dist
- python313Packages.rfc3161-client
- python313Packages.rfc3161-client.dist

---

Error logs: `aarch64-linux`

python312Packages.sigstore
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built sigstore-3.6.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/sigstore-3.6.2...OK
Repacking wheel as ./sigstore-3.6.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sigstore-3.6.2-py3-none-any.whl
  - cryptography<45,>=42 not satisfied by version 45.0.4</pre>
