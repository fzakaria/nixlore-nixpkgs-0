From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.reflex: 0.8.6 -> 0.8.7
Date: Mon, 25 Aug 2025 17:15:57 +0000
Message-ID: <436707.c3221091317@nixpkgs.nixlore.dev>
In-Reply-To: <436707@nixpkgs.nixlore.dev>
References: <436707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436707#issuecomment-3221091317
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 436707 --extra-nixpkgs-config '{  }'`
Commit: `f220a3ee983370ac266c3d21a330c6bb61ca927d`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- uv-sort
- uv-sort.dist

  :white_check_mark: 32 packages built:

- devpi-client
- devpi-client.dist
- python312Packages.getjump
- python312Packages.getjump.dist
- python312Packages.pypitoken
- python312Packages.pypitoken.dist
- python312Packages.reflex
- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python312Packages.reflex-hosting-cli
- python312Packages.reflex-hosting-cli.dist
- python312Packages.reflex.dist
- python312Packages.returns
- python312Packages.returns.dist
- python312Packages.uv-dynamic-versioning
- python312Packages.uv-dynamic-versioning.dist
- python313Packages.getjump
- python313Packages.getjump.dist
- python313Packages.pypitoken
- python313Packages.pypitoken.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex-hosting-cli
- python313Packages.reflex-hosting-cli.dist
- python313Packages.reflex.dist
- python313Packages.returns
- python313Packages.returns.dist
- python313Packages.uv-dynamic-versioning
- python313Packages.uv-dynamic-versioning.dist
- vunnel
- vunnel.dist

---

Error logs: `x86_64-linux`

uv-sort
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
no configure script, doing nothing
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built uv_sort-0.6.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { "action": "setPhase", "phase": "pythonRuntimeDepsCheckHook" }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for uv_sort-0.6.0-py3-none-any.whl
  - packaging~=24.1 not satisfied by version 25.0</pre>
