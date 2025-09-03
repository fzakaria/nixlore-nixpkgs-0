From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.bumps: use pyproject, add missing deps, unbreak
Date: Wed, 03 Sep 2025 21:25:04 +0000
Message-ID: <439969.c3250860740@nixpkgs.nixlore.dev>
In-Reply-To: <439969@nixpkgs.nixlore.dev>
References: <439969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439969#issuecomment-3250860740
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439969 --extra-nixpkgs-config '{  }'`
Commit: `3f07b746d1e404dbe2808624157ae44c01a9cea3`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.sasmodels
- python312Packages.sasmodels.dist
- python313Packages.sasmodels
- python313Packages.sasmodels.dist

  :white_check_mark: 4 packages built:

- python312Packages.bumps
- python312Packages.bumps.dist
- python313Packages.bumps
- python313Packages.bumps.dist

---

Error logs: `x86_64-linux`

python312Packages.sasmodels
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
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

Traceback (most recent call last):
  File &quot;/nix/store/fchziciizl7dmxlh4xdzqhfp0giklq6y-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_impl.py&quot;, line 402, in _call_hook
    raise BackendUnavailable(
pyproject_hooks._impl.BackendUnavailable: Cannot import &#x27;hatchling.build&#x27;

ERROR Backend &#x27;hatchling.build&#x27; is not available.</pre>

python313Packages.sasmodels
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

Traceback (most recent call last):
  File &quot;/nix/store/nrl3lkmlqsxf2v2wk50kffbk1v8zl8vv-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_impl.py&quot;, line 402, in _call_hook
    raise BackendUnavailable(
    ...&lt;4 lines&gt;...
    )
pyproject_hooks._impl.BackendUnavailable: Cannot import &#x27;hatchling.build&#x27;

ERROR Backend &#x27;hatchling.build&#x27; is not available.</pre>
