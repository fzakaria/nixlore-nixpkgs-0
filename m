From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3Packages.dramatiq-abort: fix tests with dramatiq 2.0
Date: Fri, 29 May 2026 14:00:25 +0000
Message-ID: <525454.c4576032706@nixpkgs.nixlore.dev>
In-Reply-To: <525454@nixpkgs.nixlore.dev>
References: <525454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525454#issuecomment-4576032706
X-GitHub-Login: tebriel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 525454`
Commit: `07262adc82dc48aa0434342b8df17c2406774193`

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
