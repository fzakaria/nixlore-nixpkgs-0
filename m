From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.manim: 0.19.1 -> 0.19.2
Date: Sun, 01 Feb 2026 19:59:21 +0000
Message-ID: <485998.c3831876309@nixpkgs.nixlore.dev>
In-Reply-To: <485998@nixpkgs.nixlore.dev>
References: <485998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485998#issuecomment-3831876309
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 485998`
Commit: `68cbe69ea775b03638ef54539e2e485864bee5c4`

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- git-sim
- git-sim.dist
- manim
- manim-slides
- manim-slides.dist
- manim.dist

  :white_check_mark: 4 packages built:

- python313Packages.manim
- python313Packages.manim.dist
- python314Packages.manim
- python314Packages.manim.dist

---

Error logs: `aarch64-linux`

manim
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built manim-0.19.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/manim-0.19.2...OK
Repacking wheel as ./manim-0.19.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for manim-0.19.2-py3-none-any.whl
  - av&gt;=15.0 not satisfied by version 13.1.0</pre>
