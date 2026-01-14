From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.betterproto: disable broken tests on python 3.14
Date: Wed, 14 Jan 2026 01:38:43 +0000
Message-ID: <479901.c3747301344@nixpkgs.nixlore.dev>
In-Reply-To: <479901@nixpkgs.nixlore.dev>
References: <479901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479901#issuecomment-3747301344
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 479901`
Commit: `32535dbdabd2c8b8d5fe2ab9a6d064ea3e258f9c`

---
### `aarch64-darwin`

  :x: 14 packages failed to build:

- python313Packages.kagglehub
- python313Packages.kagglehub.dist
- python313Packages.model-signing
- python313Packages.model-signing.dist
- python313Packages.sigstore
- python313Packages.sigstore.dist
- python313Packages.torchtune
- python313Packages.torchtune.dist
- python314Packages.kagglehub
- python314Packages.kagglehub.dist
- python314Packages.model-signing
- python314Packages.model-signing.dist
- python314Packages.sigstore
- python314Packages.sigstore.dist

  :white_check_mark: 8 packages built:

- python313Packages.betterproto
- python313Packages.betterproto.dist
- python313Packages.sigstore-protobuf-specs
- python313Packages.sigstore-protobuf-specs.dist
- python314Packages.betterproto
- python314Packages.betterproto.dist
- python314Packages.sigstore-protobuf-specs
- python314Packages.sigstore-protobuf-specs.dist

---

Error logs: `aarch64-darwin`

python313Packages.sigstore
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built sigstore-4.0.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-build-python3.13-sigstore-python-4.0.0.drv-0/b/source/dist /nix/var/nix/builds/nix-build-python3.13-sigstore-python-4.0.0.drv-0/b/source
Unpacking to: unpacked/sigstore-4.0.0...OK
Repacking wheel as ./sigstore-4.0.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-build-python3.13-sigstore-python-4.0.0.drv-0/b/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sigstore-4.0.0-py3-none-any.whl
  - sigstore-models==0.0.5 not satisfied by version 0.0.6</pre>

python314Packages.sigstore
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built sigstore-4.0.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-build-python3.14-sigstore-python-4.0.0.drv-0/b/source/dist /nix/var/nix/builds/nix-build-python3.14-sigstore-python-4.0.0.drv-0/b/source
Unpacking to: unpacked/sigstore-4.0.0...OK
Repacking wheel as ./sigstore-4.0.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-build-python3.14-sigstore-python-4.0.0.drv-0/b/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sigstore-4.0.0-py3-none-any.whl
  - sigstore-models==0.0.5 not satisfied by version 0.0.6</pre>
