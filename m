From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.niapy: 2.6.1 -> 2.7.1
Date: Tue, 18 Aug 2026 15:37:00 +0000
Message-ID: <553737.c5330494949@nixpkgs.nixlore.dev>
In-Reply-To: <553737@nixpkgs.nixlore.dev>
References: <553737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553737#issuecomment-5330494949
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 553737`
Commit: `169a414a74fca7304e99cbf2067446be8a330fc7`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.niaarm
- python314Packages.niaarm

  :white_check_mark: 8 packages built:

- python313Packages.niaaml
- python313Packages.niaclass
- python313Packages.nianet
- python313Packages.niapy
- python314Packages.niaaml
- python314Packages.niaclass
- python314Packages.nianet
- python314Packages.niapy

---

python313Packages.niaarm
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built niaarm-0.3.14-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/niaarm-0.3.14...OK
Repacking wheel as ./niaarm-0.3.14-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for niaarm-0.3.14-py3-none-any.whl
  - pandas&lt;3.0.0,&gt;=2.1.1 not satisfied by version 3.0.4</pre>
