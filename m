From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skops: Disable tests throwing a deprecation warning
Date: Sat, 18 Jul 2026 23:22:43 +0000
Message-ID: <542005.c5013325169@nixpkgs.nixlore.dev>
In-Reply-To: <542005@nixpkgs.nixlore.dev>
References: <542005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542005#issuecomment-5013325169
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 542005`
Commit: `af7b6e6e83b25f5b656ec05911f5de2529710e58`

---
### `x86_64-linux`

  :x: 7 packages failed to build:

- mlflow-server
- python313Packages.mlflow
- python313Packages.mmcv
- python313Packages.mmengine
- python314Packages.mlflow
- python314Packages.mmcv
- python314Packages.mmengine

  :white_check_mark: 6 packages built:

- python313Packages.sagemaker-mlflow
- python313Packages.skops
- python313Packages.txtai
- python314Packages.sagemaker-mlflow
- python314Packages.skops
- python314Packages.txtai

---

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
/build/dist /build
Unpacking to: unpacked/mlflow-3.14.0...OK
Repacking wheel as ./mlflow-3.14.0-py3-none-any.whl...OK
/build
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mlflow-3.14.0-py3-none-any.whl
  - pandas&lt;3 not satisfied by version 3.0.4</pre>
