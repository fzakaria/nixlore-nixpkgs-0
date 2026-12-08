From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pdm: 2.27.0 -> 2.29.8
Date: Tue, 08 Dec 2026 18:48:27 +0000
Message-ID: <599524.c7527445222@nixpkgs.nixlore.dev>
In-Reply-To: <599524@nixpkgs.nixlore.dev>
References: <599524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599524#issuecomment-7527445222
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599524`
Commit: `21165c8811cf3f12d548b53bb7ddccdca1886c98`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python314Packages.githubkit
- python313Packages.githubkit

  ✅ 14 packages built:

- poetry
- pdm
- poetryPlugins.poeblix
- poetryPlugins.poetry-plugin-up
- poetryPlugins.poetry-plugin-migrate
- poetryPlugins.poetry-plugin-export
- python313Packages.pbs-installer
- poetryPlugins.poetry-plugin-shell
- python313Packages.unearth
- python314Packages.pbs-installer
- python314Packages.unearth
- python313Packages.hishel
- ggshield
- python314Packages.hishel

---

python314Packages.githubkit
<pre>unpacking source archive /nix/store/q51z2g8ds207195s2ixhsbi73gcad05q-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/uv.lock&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built githubkit-0.17.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for githubkit-0.17.0-py3-none-any.whl
  - hishel&lt;=2.0.0,&gt;=1.4.0 not satisfied by version 2.1.0</pre>
