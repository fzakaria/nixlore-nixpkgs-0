From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nvdlib: 0.8.3 -> 0.9.0
Date: Wed, 30 Sep 2026 19:42:41 +0000
Message-ID: <568756.c5918401338@nixpkgs.nixlore.dev>
In-Reply-To: <568756@nixpkgs.nixlore.dev>
References: <568756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568756#issuecomment-5918401338
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 568756`
Commit: `7f81852a8fe4a284cbdeeb739fcd4721b2e9495d`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python313Packages.avidtools
- python314Packages.avidtools

  ✅ 2 packages built:

- python314Packages.nvdlib
- python313Packages.nvdlib

---

python313Packages.avidtools
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built avidtools-0.2.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for avidtools-0.2.1-py3-none-any.whl
  - nvdlib&lt;0.9.0,&gt;=0.8.1 not satisfied by version 0.9.0</pre>
