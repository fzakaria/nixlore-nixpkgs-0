From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mistral-vibe: 2.25.0 -> 3.0.1
Date: Wed, 16 Sep 2026 19:36:32 +0000
Message-ID: <561935.c5703416723@nixpkgs.nixlore.dev>
In-Reply-To: <561935@nixpkgs.nixlore.dev>
References: <561935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561935#issuecomment-5703416723
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 561935`
Commit: `95ecd5875c66d985cd8987e27f05d21cc441e959`

---
### `x86_64-linux`

  ❌ 1 package failed to build:

- mistral-vibe

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- mistral-vibe

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- mistral-vibe

---

mistral-vibe
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 2.25.2
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built mistral_vibe-2.25.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/mistral_vibe-2.25.2...OK
Repacking wheel as ./mistral_vibe-2.25.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mistral_vibe-2.25.2-py3-none-any.whl
  - mistralai-vibe-local-harness not installed</pre>

---

mistral-vibe
<pre>no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 2.25.2
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built mistral_vibe-2.25.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/mistral_vibe-2.25.2...OK
Repacking wheel as ./mistral_vibe-2.25.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mistral_vibe-2.25.2-py3-none-any.whl
  - mistralai-vibe-local-harness not installed</pre>

---

mistral-vibe
<pre>no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 2.25.2
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built mistral_vibe-2.25.2-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-60502-3083893658/source/dist /nix/var/nix/builds/nix-60502-3083893658/source
Unpacking to: unpacked/mistral_vibe-2.25.2...OK
Repacking wheel as ./mistral_vibe-2.25.2-py3-none-any.whl...OK
/nix/var/nix/builds/nix-60502-3083893658/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mistral_vibe-2.25.2-py3-none-any.whl
  - mistralai-vibe-local-harness not installed</pre>
