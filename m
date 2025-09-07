From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.cyclonedx-python-lib: fix build
Date: Sun, 07 Sep 2025 10:05:24 +0000
Message-ID: <440268.c3263637703@nixpkgs.nixlore.dev>
In-Reply-To: <440268@nixpkgs.nixlore.dev>
References: <440268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440268#issuecomment-3263637703
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 440268`
Commit: `f576436295d1a3f35bda992a531e96f5ae648ab8`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- checkov
- checkov.dist
- pip-audit
- pip-audit.dist

  :white_check_mark: 6 packages built:

- cyclonedx-python
- cyclonedx-python.dist
- python312Packages.cyclonedx-python-lib
- python312Packages.cyclonedx-python-lib.dist
- python313Packages.cyclonedx-python-lib
- python313Packages.cyclonedx-python-lib.dist

---

Error logs: `x86_64-linux`

pip-audit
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
Successfully built pip_audit-2.9.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pip_audit-2.9.0-py3-none-any.whl
  - cyclonedx-python-lib&lt;10,&gt;=5 not satisfied by version 11.0.0</pre>
