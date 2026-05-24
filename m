From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dramatiq-abort: fix tests with dramatiq 2.0
Date: Sun, 24 May 2026 03:05:29 +0000
Message-ID: <523523.c4527233180@nixpkgs.nixlore.dev>
In-Reply-To: <523523@nixpkgs.nixlore.dev>
References: <523523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523523#issuecomment-4527233180
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 523523`
Commit: [`2fe6e3c43a0940488606255a20105c65f25face4`](https://github.com/NixOS/nixpkgs/commit/2fe6e3c43a0940488606255a20105c65f25face4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2fe6e3c43a0940488606255a20105c65f25face4..pull/523523/head))
Merge: [`e2c4737f55850f596c631018bf9d45ac0a4838d1`](https://github.com/NixOS/nixpkgs/commit/e2c4737f55850f596c631018bf9d45ac0a4838d1)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/26350186050

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- fittrackee
- fittrackee.dist

  :white_check_mark: 4 packages built:

- python313Packages.dramatiq-abort
- python313Packages.dramatiq-abort.dist
- python314Packages.dramatiq-abort
- python314Packages.dramatiq-abort.dist

---

Error logs: `x86_64-linux`

fittrackee
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built fittrackee-0.11.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/fittrackee-0.11.2...OK
Repacking wheel as ./fittrackee-0.11.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for fittrackee-0.11.2-py3-none-any.whl
  - dramatiq&lt;2.0.0,&gt;=1.15.0 not satisfied by version 2.0.1
  - staticmap3&lt;0.2.0,&gt;=0.1.0 not satisfied by version 0.2.0</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- fittrackee
- fittrackee.dist

  :white_check_mark: 4 packages built:

- python313Packages.dramatiq-abort
- python313Packages.dramatiq-abort.dist
- python314Packages.dramatiq-abort
- python314Packages.dramatiq-abort.dist

---

Error logs: `aarch64-linux`

fittrackee
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built fittrackee-0.11.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/fittrackee-0.11.2...OK
Repacking wheel as ./fittrackee-0.11.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for fittrackee-0.11.2-py3-none-any.whl
  - dramatiq&lt;2.0.0,&gt;=1.15.0 not satisfied by version 2.0.1
  - staticmap3&lt;0.2.0,&gt;=0.1.0 not satisfied by version 0.2.0</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python314Packages.dramatiq-abort
- python314Packages.dramatiq-abort.dist

  :white_check_mark: 2 packages built:

- python313Packages.dramatiq-abort
- python313Packages.dramatiq-abort.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 4 packages built:

- python313Packages.dramatiq-abort
- python313Packages.dramatiq-abort.dist
- python314Packages.dramatiq-abort
- python314Packages.dramatiq-abort.dist
