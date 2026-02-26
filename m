From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uv: 0.10.4 -> 0.10.6
Date: Thu, 26 Feb 2026 09:52:09 +0000
Message-ID: <494091.c3965453935@nixpkgs.nixlore.dev>
In-Reply-To: <494091@nixpkgs.nixlore.dev>
References: <494091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494091#issuecomment-3965453935
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 494091`
Commit: `62c9b381236f09517df52e37c3967f76e2602351`

---
### `aarch64-darwin`

  :x: 6 packages failed to build:

- mistral-vibe
- mistral-vibe.dist
- openllm
- openllm.dist
- python313Packages.bentoml
- python313Packages.bentoml.dist

  :white_check_mark: 26 packages built:

- anki
- anki.doc
- anki.lib
- anki.man
- fromager
- fromager.dist
- gcovr
- gcovr.dist
- hatch
- hatch.dist
- ki
- ki.dist
- mnemosyne
- mnemosyne.dist
- prefect (python313Packages.prefect, python314Packages.prefect)
- prefect.dist (python313Packages.prefect.dist, python314Packages.prefect.dist)
- prek
- python313Packages.nox
- python313Packages.nox.dist
- python313Packages.uv
- python313Packages.uv.dist
- python314Packages.nox
- python314Packages.nox.dist
- python314Packages.uv
- python314Packages.uv.dist
- uv

---

Error logs: `aarch64-darwin`

mistral-vibe
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 2.2.1
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built mistral_vibe-2.2.1-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-build-mistral-vibe-2.2.1.drv-0/b/source/dist /nix/var/nix/builds/nix-build-mistral-vibe-2.2.1.drv-0/b/source
Unpacking to: unpacked/mistral_vibe-2.2.1...OK
Repacking wheel as ./mistral_vibe-2.2.1-py3-none-any.whl...OK
/nix/var/nix/builds/nix-build-mistral-vibe-2.2.1.drv-0/b/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mistral_vibe-2.2.1-py3-none-any.whl
  - cryptography&lt;=46.0.3,&gt;=44.0.0 not satisfied by version 46.0.4</pre>

python313Packages.bentoml
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 1.4.33
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built bentoml-1.4.33-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-build-python3.13-bentoml-1.4.33.drv-0/b/source/dist /nix/var/nix/builds/nix-build-python3.13-bentoml-1.4.33.drv-0/b/source
Unpacking to: unpacked/bentoml-1.4.33...OK
Repacking wheel as ./bentoml-1.4.33-py3-none-any.whl...OK
/nix/var/nix/builds/nix-build-python3.13-bentoml-1.4.33.drv-0/b/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for bentoml-1.4.33-py3-none-any.whl
  - aiohttp-asgi-connector not installed</pre>
