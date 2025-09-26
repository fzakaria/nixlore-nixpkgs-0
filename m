From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python313Packages.awsiotsdk: 1.24.0 -> 1.25.1
Date: Fri, 26 Sep 2025 10:28:14 +0000
Message-ID: <446302.c3337993634@nixpkgs.nixlore.dev>
In-Reply-To: <446302@nixpkgs.nixlore.dev>
References: <446302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446302#issuecomment-3337993634
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446302`
Commit: `f0cbf1c39932ae520243be30f908e0ad12ef3556`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.pyworxcloud
- python312Packages.pyworxcloud.dist
- python313Packages.pyworxcloud
- python313Packages.pyworxcloud.dist

  :white_check_mark: 9 packages built:

- home-assistant-component-tests.lg_thinq
- python312Packages.awsiotsdk
- python312Packages.awsiotsdk.dist
- python312Packages.thinqconnect
- python312Packages.thinqconnect.dist
- python313Packages.awsiotsdk
- python313Packages.awsiotsdk.dist
- python313Packages.thinqconnect
- python313Packages.thinqconnect.dist

---

Error logs: `x86_64-linux`

python312Packages.pyworxcloud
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
Successfully built pyworxcloud-5.0.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pyworxcloud-5.0.0-py3-none-any.whl
  - awsiotsdk==1.24.0 not satisfied by version 1.25.1</pre>
