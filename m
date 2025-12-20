From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libtmux: 0.47.0 -> 0.53.0
Date: Sat, 20 Dec 2025 14:56:41 +0000
Message-ID: <467208.c3677879220@nixpkgs.nixlore.dev>
In-Reply-To: <467208@nixpkgs.nixlore.dev>
References: <467208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467208#issuecomment-3677879220
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This breaks `tmuxp`, someone should probably update both packages in a single PR, feel free to ping me.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 467208`
Commit: `334cd326b9eb90220212314aa85bbbf5d34e80a3`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- tmuxp
- tmuxp.dist

  :white_check_mark: 10 packages built:

- arsenal
- arsenal.dist
- python312Packages.libtmux
- python312Packages.libtmux.dist
- python312Packages.presenterm-export
- python312Packages.presenterm-export.dist
- python313Packages.libtmux
- python313Packages.libtmux.dist
- python313Packages.presenterm-export
- python313Packages.presenterm-export.dist

---

Error logs: `x86_64-linux`

tmuxp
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
Successfully built tmuxp-1.56.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for tmuxp-1.56.0-py3-none-any.whl
  - libtmux~=0.47.0 not satisfied by version 0.53.0</pre>
