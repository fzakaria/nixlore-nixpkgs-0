From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qcs-sdk-python: 0.26.0 -> 0.26.1
Date: Mon, 18 May 2026 05:55:30 +0000
Message-ID: <518161.c4474791727@nixpkgs.nixlore.dev>
In-Reply-To: <518161@nixpkgs.nixlore.dev>
References: <518161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518161#issuecomment-4474791727
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 518161`
Commit: `a1322cc9ef7e80cf9f435972e689656c89887e04`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- python313Packages.pyquil
- python314Packages.pyquil
- python314Packages.qcs-sdk-python

  :white_check_mark: 1 package built:

- python313Packages.qcs-sdk-python

---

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
