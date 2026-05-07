From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.monarchmoneycommunity: 1.3.0 -> 1.3.2
Date: Thu, 07 May 2026 16:00:50 +0000
Message-ID: <505682.c4398762490@nixpkgs.nixlore.dev>
In-Reply-To: <505682@nixpkgs.nixlore.dev>
References: <505682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505682#issuecomment-4398762490
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 505682`
Commit: [`006833d7c67adbae33dada4fd1125e4e41b864a4`](https://github.com/NixOS/nixpkgs/commit/006833d7c67adbae33dada4fd1125e4e41b864a4) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/006833d7c67adbae33dada4fd1125e4e41b864a4..pull/505682/head))
Merge: [`f5854aa2e3e410046f7acc000599ec0594594e8f`](https://github.com/NixOS/nixpkgs/commit/f5854aa2e3e410046f7acc000599ec0594594e8f)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/25506956535

---
### `x86_64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.home-assistant-component-tests.monarch_money

  :x: 4 packages failed to build:

- python313Packages.typedmonarchmoney
- python313Packages.typedmonarchmoney.dist
- python314Packages.typedmonarchmoney
- python314Packages.typedmonarchmoney.dist

  :white_check_mark: 4 packages built:

- python313Packages.monarchmoneycommunity
- python313Packages.monarchmoneycommunity.dist
- python314Packages.monarchmoneycommunity
- python314Packages.monarchmoneycommunity.dist

---

Error logs: `x86_64-linux`

python313Packages.typedmonarchmoney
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
Successfully built typedmonarchmoney-0.7.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for typedmonarchmoney-0.7.0-py3-none-any.whl
  - monarchmoneycommunity==1.3.0 not satisfied by version 1.3.1</pre>

---
### `aarch64-linux`

  :fast_forward: 1 package marked as broken and skipped:

- tests.home-assistant-component-tests.monarch_money

  :x: 4 packages failed to build:

- python313Packages.typedmonarchmoney
- python313Packages.typedmonarchmoney.dist
- python314Packages.typedmonarchmoney
- python314Packages.typedmonarchmoney.dist

  :white_check_mark: 4 packages built:

- python313Packages.monarchmoneycommunity
- python313Packages.monarchmoneycommunity.dist
- python314Packages.monarchmoneycommunity
- python314Packages.monarchmoneycommunity.dist

---

Error logs: `aarch64-linux`

python313Packages.typedmonarchmoney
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
Successfully built typedmonarchmoney-0.7.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for typedmonarchmoney-0.7.0-py3-none-any.whl
  - monarchmoneycommunity==1.3.0 not satisfied by version 1.3.1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python313Packages.typedmonarchmoney
- python313Packages.typedmonarchmoney.dist
- python314Packages.typedmonarchmoney
- python314Packages.typedmonarchmoney.dist

  :white_check_mark: 4 packages built:

- python313Packages.monarchmoneycommunity
- python313Packages.monarchmoneycommunity.dist
- python314Packages.monarchmoneycommunity
- python314Packages.monarchmoneycommunity.dist

---

Error logs: `aarch64-darwin`

python313Packages.typedmonarchmoney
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
Successfully built typedmonarchmoney-0.7.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for typedmonarchmoney-0.7.0-py3-none-any.whl
  - monarchmoneycommunity==1.3.0 not satisfied by version 1.3.1</pre>
