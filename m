From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.betterproto: 2.0.0b6 -> 2.0.0b7
Date: Sat, 18 Oct 2025 20:16:41 +0000
Message-ID: <453121.c3418789858@nixpkgs.nixlore.dev>
In-Reply-To: <453121@nixpkgs.nixlore.dev>
References: <453121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453121#issuecomment-3418789858
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 453121`
Commit: [`d61350a2d10fbe8fb298dab19bd830db0f963758`](https://github.com/NixOS/nixpkgs/commit/d61350a2d10fbe8fb298dab19bd830db0f963758) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d61350a2d10fbe8fb298dab19bd830db0f963758..pull/453121/head))
Merge: [`61fb02450b05ba618d91c3b07b2a030540061e3c`](https://github.com/NixOS/nixpkgs/commit/61fb02450b05ba618d91c3b07b2a030540061e3c)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18619620807

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python312Packages.sigstore
- python312Packages.sigstore-protobuf-specs
- python312Packages.sigstore-protobuf-specs.dist
- python312Packages.sigstore.dist
- python313Packages.sigstore
- python313Packages.sigstore-protobuf-specs
- python313Packages.sigstore-protobuf-specs.dist
- python313Packages.sigstore.dist

  :white_check_mark: 4 packages built:

- python312Packages.betterproto
- python312Packages.betterproto.dist
- python313Packages.betterproto
- python313Packages.betterproto.dist

---

Error logs: `x86_64-linux`

python312Packages.sigstore-protobuf-specs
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
Successfully built sigstore_protobuf_specs-0.3.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sigstore_protobuf_specs-0.3.2-py3-none-any.whl
  - betterproto==2.0.0b6 not satisfied by version 2.0.0b7</pre>

---
### `aarch64-linux`

  :x: 8 packages failed to build:

- python312Packages.sigstore
- python312Packages.sigstore-protobuf-specs
- python312Packages.sigstore-protobuf-specs.dist
- python312Packages.sigstore.dist
- python313Packages.sigstore
- python313Packages.sigstore-protobuf-specs
- python313Packages.sigstore-protobuf-specs.dist
- python313Packages.sigstore.dist

  :white_check_mark: 4 packages built:

- python312Packages.betterproto
- python312Packages.betterproto.dist
- python313Packages.betterproto
- python313Packages.betterproto.dist

---

Error logs: `aarch64-linux`

python312Packages.sigstore-protobuf-specs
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
Successfully built sigstore_protobuf_specs-0.3.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sigstore_protobuf_specs-0.3.2-py3-none-any.whl
  - betterproto==2.0.0b6 not satisfied by version 2.0.0b7</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- python312Packages.sigstore
- python312Packages.sigstore-protobuf-specs
- python312Packages.sigstore-protobuf-specs.dist
- python312Packages.sigstore.dist
- python313Packages.sigstore
- python313Packages.sigstore-protobuf-specs
- python313Packages.sigstore-protobuf-specs.dist
- python313Packages.sigstore.dist

  :white_check_mark: 4 packages built:

- python312Packages.betterproto
- python312Packages.betterproto.dist
- python313Packages.betterproto
- python313Packages.betterproto.dist

---

Error logs: `x86_64-darwin`

python312Packages.sigstore-protobuf-specs
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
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
Successfully built sigstore_protobuf_specs-0.3.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sigstore_protobuf_specs-0.3.2-py3-none-any.whl
  - betterproto==2.0.0b6 not satisfied by version 2.0.0b7</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 8 packages failed to build:

- python312Packages.sigstore
- python312Packages.sigstore-protobuf-specs
- python312Packages.sigstore-protobuf-specs.dist
- python312Packages.sigstore.dist
- python313Packages.sigstore
- python313Packages.sigstore-protobuf-specs
- python313Packages.sigstore-protobuf-specs.dist
- python313Packages.sigstore.dist

  :white_check_mark: 4 packages built:

- python312Packages.betterproto
- python312Packages.betterproto.dist
- python313Packages.betterproto
- python313Packages.betterproto.dist

---

Error logs: `aarch64-darwin`

python312Packages.sigstore-protobuf-specs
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
Successfully built sigstore_protobuf_specs-0.3.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sigstore_protobuf_specs-0.3.2-py3-none-any.whl
  - betterproto==2.0.0b6 not satisfied by version 2.0.0b7</pre>
