From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.groq: 0.37.1 -> 1.0.0
Date: Sat, 27 Dec 2025 23:21:00 +0000
Message-ID: <474663.c3694290332@nixpkgs.nixlore.dev>
In-Reply-To: <474663@nixpkgs.nixlore.dev>
References: <474663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474663#issuecomment-3694290332
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 474663`
Commit: `1edc1199610e472313b9c802a643417c5fb11333`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python312Packages.langchain-groq
- python312Packages.langchain-groq.dist
- python313Packages.langchain-groq
- python313Packages.langchain-groq.dist

  :white_check_mark: 30 packages built:

- lacus
- lacus.dist
- python312Packages.groq
- python312Packages.groq.dist
- python312Packages.lacuscore
- python312Packages.lacuscore.dist
- python312Packages.llm-groq
- python312Packages.llm-groq.dist
- python312Packages.markitdown
- python312Packages.markitdown.dist
- python312Packages.pypasser
- python312Packages.pypasser.dist
- python312Packages.speechrecognition
- python312Packages.speechrecognition.dist
- python312Packages.tami4edgeapi
- python312Packages.tami4edgeapi.dist
- python313Packages.groq
- python313Packages.groq.dist
- python313Packages.lacuscore
- python313Packages.lacuscore.dist
- python313Packages.llm-groq
- python313Packages.llm-groq.dist
- python313Packages.markitdown
- python313Packages.markitdown.dist
- python313Packages.pypasser
- python313Packages.pypasser.dist
- python313Packages.speechrecognition
- python313Packages.speechrecognition.dist
- python313Packages.tami4edgeapi
- python313Packages.tami4edgeapi.dist

---

Error logs: `aarch64-darwin`

python312Packages.langchain-groq
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built langchain_groq-1.1.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-build-python3.12-langchain-groq-1.1.0.drv-0/b/source/libs/partners/groq/dist /nix/var/nix/builds/nix-build-python3.12-langchain-groq-1.1.0.drv-0/b/source/libs/partners/groq
Unpacking to: unpacked/langchain_groq-1.1.0...OK
Repacking wheel as ./langchain_groq-1.1.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-build-python3.12-langchain-groq-1.1.0.drv-0/b/source/libs/partners/groq
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for langchain_groq-1.1.0-py3-none-any.whl
  - groq&lt;1.0.0,&gt;=0.30.0 not satisfied by version 1.0.0</pre>

python313Packages.langchain-groq
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built langchain_groq-1.1.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-build-python3.13-langchain-groq-1.1.0.drv-0/b/source/libs/partners/groq/dist /nix/var/nix/builds/nix-build-python3.13-langchain-groq-1.1.0.drv-0/b/source/libs/partners/groq
Unpacking to: unpacked/langchain_groq-1.1.0...OK
Repacking wheel as ./langchain_groq-1.1.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-build-python3.13-langchain-groq-1.1.0.drv-0/b/source/libs/partners/groq
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for langchain_groq-1.1.0-py3-none-any.whl
  - groq&lt;1.0.0,&gt;=0.30.0 not satisfied by version 1.0.0</pre>
