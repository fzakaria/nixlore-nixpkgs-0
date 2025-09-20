From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.cyclonedx-python-lib: 11.0.0 -> 11.1.0
Date: Sat, 20 Sep 2025 08:07:40 +0000
Message-ID: <443931.c3314755935@nixpkgs.nixlore.dev>
In-Reply-To: <443931@nixpkgs.nixlore.dev>
References: <443931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443931#issuecomment-3314755935
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 443931`
Commit: `98e63169d3f1c3bfebcbbd03785e5144882f27e2`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- pip-audit
- pip-audit.dist

  :white_check_mark: 6 packages built:

- cyclonedx-python
- cyclonedx-python.dist
- python312Packages.cyclonedx-python-lib
- python312Packages.cyclonedx-python-lib.dist
- python313Packages.cyclonedx-python-lib
- python313Packages.cyclonedx-python-lib.dist

---

Error logs: `x86_64-linux`

pip-audit
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built pip_audit-2.9.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pip_audit-2.9.0-py3-none-any.whl
  - cyclonedx-python-lib<10,>=5 not satisfied by version 11.1.0</pre>
