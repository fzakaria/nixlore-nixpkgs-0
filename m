From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.qcs-sdk-python: 0.21.22 -> 0.26.0
Date: Tue, 17 Mar 2026 04:09:09 +0000
Message-ID: <500086.c4072202495@nixpkgs.nixlore.dev>
In-Reply-To: <500086@nixpkgs.nixlore.dev>
References: <500086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500086#issuecomment-4072202495
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 500086`
Commit: `ffd2f32338a1d9ed5a50a4790e06af2440f4b1f4`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python313Packages.pyquil
- python313Packages.pyquil.dist
- python314Packages.pyquil
- python314Packages.pyquil.dist
- python314Packages.qcs-sdk-python
- python314Packages.qcs-sdk-python.dist

  :white_check_mark: 6 packages built:

- python313Packages.qcs-sdk-python
- python313Packages.qcs-sdk-python.dist
- python313Packages.quil
- python313Packages.quil.dist
- python314Packages.quil
- python314Packages.quil.dist

---

Error logs: `x86_64-linux`

python313Packages.pyquil
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built pyquil-4.17.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/pyquil-4.17.0...OK
Repacking wheel as ./pyquil-4.17.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pyquil-4.17.0-py3-none-any.whl
  - quil&lt;0.18,&gt;=0.15.3 not satisfied by version 0.35.0</pre>
