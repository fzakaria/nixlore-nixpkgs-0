From: "osbm" <osbm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.manim: 0.19.1 -> 0.19.2
Date: Thu, 29 Jan 2026 05:16:01 +0000
Message-ID: <481025.c3815533692@nixpkgs.nixlore.dev>
In-Reply-To: <481025@nixpkgs.nixlore.dev>
References: <481025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481025#issuecomment-3815533692
X-GitHub-Login: osbm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 481025`
Commit: [`13886a4f2466d76a2eac5f1e3a1cfc1e6f19c438`](https://github.com/NixOS/nixpkgs/commit/13886a4f2466d76a2eac5f1e3a1cfc1e6f19c438) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/13886a4f2466d76a2eac5f1e3a1cfc1e6f19c438..pull/481025/head))
Merge: [`f6475a2f54781b31fd30f4e90e51f46127b5a5b8`](https://github.com/NixOS/nixpkgs/commit/f6475a2f54781b31fd30f4e90e51f46127b5a5b8)

Logs: https://github.com/osbm/nixpkgs-review-gha/actions/runs/21466468397

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- git-sim
- git-sim.dist
- manim
- manim-slides
- manim-slides.dist
- manim.dist

---

Error logs: `x86_64-linux`

manim
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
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
Successfully built manim-0.19.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for manim-0.19.2-py3-none-any.whl
  - av&gt;=15.0 not satisfied by version 13.1.0
  - skia-pathops&gt;=0.9.0 not satisfied by version 0.8.0.post2</pre>

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- git-sim
- git-sim.dist
- manim
- manim-slides
- manim-slides.dist
- manim.dist

---

Error logs: `aarch64-linux`

manim
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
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
Successfully built manim-0.19.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for manim-0.19.2-py3-none-any.whl
  - av&gt;=15.0 not satisfied by version 13.1.0
  - skia-pathops&gt;=0.9.0 not satisfied by version 0.8.0.post2</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
