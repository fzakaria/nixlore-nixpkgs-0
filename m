From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dataclass-wizard: 0.39.1 -> 1.0.0
Date: Sat, 08 Aug 2026 16:34:00 +0000
Message-ID: <538110.c5227023266@nixpkgs.nixlore.dev>
In-Reply-To: <538110@nixpkgs.nixlore.dev>
References: <538110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538110#issuecomment-5227023266
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 538110`
Commit: `c79b92db542b3ffe45887175882910ca38b7026f`

---
### `x86_64-linux`

  :x: 11 packages failed to build:

- python313Packages.todoist-api-python
- python313Packages.todoist-api-python.dist
- python313Packages.yardstick
- python313Packages.yardstick.dist
- python314Packages.todoist-api-python
- python314Packages.todoist-api-python.dist
- python314Packages.yardstick
- python314Packages.yardstick.dist
- tests.home-assistant-components.todoist
- vunnel
- vunnel.dist

  :white_check_mark: 10 packages built:

- dataclass-wizard
- dataclass-wizard.dist
- python313Packages.dataclass-wizard
- python313Packages.dataclass-wizard.dist
- python313Packages.presenterm-export
- python313Packages.presenterm-export.dist
- python314Packages.dataclass-wizard
- python314Packages.dataclass-wizard.dist
- python314Packages.presenterm-export
- python314Packages.presenterm-export.dist

---

Error logs: `x86_64-linux`

python313Packages.todoist-api-python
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
Successfully built todoist_api_python-3.2.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for todoist_api_python-3.2.1-py3-none-any.whl
  - dataclass-wizard&lt;1.0,&gt;=0.35.0 not satisfied by version 1.0.0</pre>

python313Packages.yardstick
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting UV_DYNAMIC_VERSIONING_BYPASS to 0.16.2
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built yardstick-0.16.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for yardstick-0.16.2-py3-none-any.whl
  - dataclass-wizard&lt;1.0.0,&gt;=0.30.1 not satisfied by version 1.0.0</pre>
