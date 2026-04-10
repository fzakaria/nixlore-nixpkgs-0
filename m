From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.types-lxml: 2026.01.01 -> 2026.02.16, add dependency
Date: Fri, 10 Apr 2026 11:37:14 +0000
Message-ID: <507572.c4223477121@nixpkgs.nixlore.dev>
In-Reply-To: <507572@nixpkgs.nixlore.dev>
References: <507572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507572#issuecomment-4223477121
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 507572`
Commit: `1e498183075562ba4ea4b1a7d3e4383f960fc5f8`

---
### `x86_64-linux`

  :x: 16 packages failed to build:

- iocsearcher (python313Packages.iocsearcher)
- iocsearcher.dist (python313Packages.iocsearcher.dist)
- python313Packages.docx2python
- python313Packages.docx2python.dist
- python313Packages.pytest-revealtype-injector
- python313Packages.pytest-revealtype-injector.dist
- python313Packages.types-lxml
- python313Packages.types-lxml.dist
- python314Packages.docx2python
- python314Packages.docx2python.dist
- python314Packages.iocsearcher
- python314Packages.iocsearcher.dist
- python314Packages.pytest-revealtype-injector
- python314Packages.pytest-revealtype-injector.dist
- python314Packages.types-lxml
- python314Packages.types-lxml.dist

---

Error logs: `x86_64-linux`

python313Packages.pytest-revealtype-injector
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
Successfully built pytest_revealtype_injector-0.9.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pytest_revealtype_injector-0.9.0-py3-none-any.whl
  - pytest not installed</pre>
