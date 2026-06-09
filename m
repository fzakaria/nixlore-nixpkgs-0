From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3Packages.dramatiq-abort: fix tests with dramatiq 2.0
Date: Tue, 09 Jun 2026 00:52:06 +0000
Message-ID: <525454.c4654945230@nixpkgs.nixlore.dev>
In-Reply-To: <525454@nixpkgs.nixlore.dev>
References: <525454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525454#issuecomment-4654945230
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525454`
Commit: `07262adc82dc48aa0434342b8df17c2406774193`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- fittrackee

  :white_check_mark: 2 packages built:

- python313Packages.dramatiq-abort
- python314Packages.dramatiq-abort

---
### `aarch64-linux`

  :x: 1 package failed to build:

- fittrackee

  :white_check_mark: 2 packages built:

- python313Packages.dramatiq-abort
- python314Packages.dramatiq-abort

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- python314Packages.dramatiq-abort

  :white_check_mark: 1 package built:

- python313Packages.dramatiq-abort

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- python313Packages.dramatiq-abort
- python314Packages.dramatiq-abort

---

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

fittrackee
<pre>Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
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
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for fittrackee-0.11.2-py3-none-any.whl
  - dramatiq&lt;2.0.0,&gt;=1.15.0 not satisfied by version 2.0.1
  - staticmap3&lt;0.2.0,&gt;=0.1.0 not satisfied by version 0.2.0</pre>
