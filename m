From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libtmux: 0.61.0 -> 0.62.0
Date: Wed, 15 Jul 2026 13:48:48 +0000
Message-ID: <542167.c4981322661@nixpkgs.nixlore.dev>
In-Reply-To: <542167@nixpkgs.nixlore.dev>
References: <542167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542167#issuecomment-4981322661
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 542167`
Commit: `278fe210fbf4bca503d17b42bc05952b0cd46f9a`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- tmuxp

  :white_check_mark: 6 packages built:

- arsenal
- python313Packages.libtmux
- python313Packages.presenterm-export
- python314Packages.libtmux
- python314Packages.presenterm-export
- tmuxPlugins.tmux-window-name

---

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
Successfully built tmuxp-1.74.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for tmuxp-1.74.0-py3-none-any.whl
  - libtmux~=0.61.0 not satisfied by version 0.62.0</pre>
