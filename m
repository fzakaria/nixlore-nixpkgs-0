From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skops: Disable tests throwing a deprecation warning
Date: Wed, 15 Jul 2026 02:48:57 +0000
Message-ID: <542005.c4976364955@nixpkgs.nixlore.dev>
In-Reply-To: <542005@nixpkgs.nixlore.dev>
References: <542005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542005#issuecomment-4976364955
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 542005 --checkout commit`
Commit: `179fd56002df5c25bc437571743e5061a0acda86`

---
### `aarch64-darwin`

  :x: 7 packages failed to build:

- mlflow-server
- python313Packages.mlflow
- python313Packages.mmcv
- python313Packages.mmengine
- python314Packages.mlflow
- python314Packages.mmcv
- python314Packages.mmengine

  :white_check_mark: 4 packages built:

- python313Packages.sagemaker-mlflow
- python313Packages.skops
- python314Packages.sagemaker-mlflow
- python314Packages.skops

---

Error logs: `aarch64-darwin`

mlflow-server
<pre>Finished executing wheelUnpackPhase
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
/nix/var/nix/b/2cb46f137d8038fb5icffq1706/dist /nix/var/nix/b/2cb46f137d8038fb5icffq1706
Unpacking to: unpacked/mlflow-3.14.0...OK
Repacking wheel as ./mlflow-3.14.0-py3-none-any.whl...OK
/nix/var/nix/b/2cb46f137d8038fb5icffq1706
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mlflow-3.14.0-py3-none-any.whl
  - pandas&lt;3 not satisfied by version 3.0.4</pre>

python313Packages.mlflow
<pre>Finished executing wheelUnpackPhase
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
/nix/var/nix/b/4cxmz4iw8jpsahgsyl6vsj6v82/dist /nix/var/nix/b/4cxmz4iw8jpsahgsyl6vsj6v82
Unpacking to: unpacked/mlflow-3.14.0...OK
Repacking wheel as ./mlflow-3.14.0-py3-none-any.whl...OK
/nix/var/nix/b/4cxmz4iw8jpsahgsyl6vsj6v82
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mlflow-3.14.0-py3-none-any.whl
  - pandas&lt;3 not satisfied by version 3.0.4</pre>

python314Packages.mlflow
<pre>Finished executing wheelUnpackPhase
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
/nix/var/nix/b/6zsk4qydrnddwk5hm413iy135y/dist /nix/var/nix/b/6zsk4qydrnddwk5hm413iy135y
Unpacking to: unpacked/mlflow-3.14.0...OK
Repacking wheel as ./mlflow-3.14.0-py3-none-any.whl...OK
/nix/var/nix/b/6zsk4qydrnddwk5hm413iy135y
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mlflow-3.14.0-py3-none-any.whl
  - pandas&lt;3 not satisfied by version 3.0.4</pre>
