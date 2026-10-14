From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] breezy: avoid runtime dependency on build-time python packages
Date: Wed, 14 Oct 2026 12:01:02 +0000
Message-ID: <568659.c6167851685@nixpkgs.nixlore.dev>
In-Reply-To: <568659@nixpkgs.nixlore.dev>
References: <568659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568659#issuecomment-6167851685
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 568659`
Commit: `c3c0a36e6272b94e46a63ddb9d79fd15cf726b24`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python314Packages.silver-platter
- python313Packages.silver-platter

  ✅ 15 packages built:

- breezy
- nix-prefetch-bzr
- devpi-client
- flatpak-builder
- nix-prefetch-scripts
- nix-update-source
- python314Packages.breezy
- python314Packages.check-manifest
- silver-platter
- vcs2l
- luarocks-packages-updater
- cabal2nix
- python313Packages.breezy
- python313Packages.check-manifest
- hydra

---

python314Packages.silver-platter
<pre>patching script interpreter paths in /nix/store/xflm5xd9iib72034gw48lrf2vljs4drn-python3.14-silver-platter-0.8.4-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: silver_platter
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;silver-platter&#x27; derivation has version &#x27;0.8.4&#x27; but .dist-info/METADATA specifies version &#x27;0.5.48&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>

python313Packages.silver-platter
<pre>patching script interpreter paths in /nix/store/b74hrmx2iply9hx4w2dada7vfwyxacg1-python3.13-silver-platter-0.8.4-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: silver_platter
Running phase: pythonMetadataCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonMetadataCheckPhase&quot; }
Executing pythonMetadataCheckPhase
The &#x27;silver-platter&#x27; derivation has version &#x27;0.8.4&#x27; but .dist-info/METADATA specifies version &#x27;0.5.48&#x27;.
This usually means that the wrong version is hardcoded in pyproject.toml or setup.{py,cfg}.
Use the pyprojectVersionPatchHook or patch the version manually so that the project metadata matches the derivation&#x27;s version.</pre>
