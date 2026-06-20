From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dramatiq: 2.0.1 -> 2.1.0
Date: Sat, 20 Jun 2026 05:42:36 +0000
Message-ID: <524033.c4756625544@nixpkgs.nixlore.dev>
In-Reply-To: <524033@nixpkgs.nixlore.dev>
References: <524033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524033#issuecomment-4756625544
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 524033`
Commit: `4edd6965970ef9eb62cdfa1cba221e0e937e4445`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- fittrackee

  :white_check_mark: 12 packages built:

- authentik
- canaille
- python313Packages.dramatiq
- python313Packages.dramatiq-abort
- python313Packages.dramatiq-eager-broker
- python313Packages.flask-dramatiq
- python313Packages.periodiq
- python314Packages.dramatiq
- python314Packages.dramatiq-abort
- python314Packages.dramatiq-eager-broker
- python314Packages.flask-dramatiq
- python314Packages.periodiq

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
  - dramatiq&lt;2.0.0,&gt;=1.15.0 not satisfied by version 2.1.0
  - staticmap3&lt;0.2.0,&gt;=0.1.0 not satisfied by version 0.2.0</pre>
