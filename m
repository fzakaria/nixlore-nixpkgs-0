From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hishel: 0.1.3 -> 1.1.7
Date: Sat, 13 Dec 2025 09:34:59 +0000
Message-ID: <470393.c3649154643@nixpkgs.nixlore.dev>
In-Reply-To: <470393@nixpkgs.nixlore.dev>
References: <470393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470393#issuecomment-3649154643
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 470393`
Commit: `3e09ea75592df7d58324eabd47b3e515a9b2bae1`

---
### `x86_64-linux`

  :x: 12 packages failed to build:

- pdm
- pdm.dist
- python312Packages.githubkit
- python312Packages.githubkit.dist
- python312Packages.hishel
- python312Packages.hishel.dist
- python313Packages.githubkit
- python313Packages.githubkit.dist
- python313Packages.hishel
- python313Packages.hishel.dist
- spoolman
- spoolman.dist

---

Error logs: `x86_64-linux`

python312Packages.hishel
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
Successfully built hishel-1.1.7-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for hishel-1.1.7-py3-none-any.whl
  - msgpack not installed</pre>
```bash
[...]
       > Successfully built hishel-1.1.7-py3-none-any.whl
       > Finished creating a wheel...
       > Finished executing pypaBuildPhase
       > Running phase: pythonRuntimeDepsCheckHook
       > Executing pythonRuntimeDepsCheck
       > Checking runtime dependencies for hishel-1.1.7-py3-none-any.whl
       >   - msgpack not installed
       For full logs, run:
         nix-store -l /nix/store/ypda5d6b3q0wx7gj6kb35jq50fqlxgfs-python3.13-hishel-1.1.7.drv
```
https://github.com/karpetrosyan/hishel/blob/1.1.7/pyproject.toml#L32
