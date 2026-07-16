From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.databricks-sdk: 0.119.0 -> 0.121.0
Date: Thu, 16 Jul 2026 14:55:51 +0000
Message-ID: <542556.c4993344450@nixpkgs.nixlore.dev>
In-Reply-To: <542556@nixpkgs.nixlore.dev>
References: <542556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542556#issuecomment-4993344450
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 542556`
Commit: `1cb22c69681dca6a984743955fdbfd104ffeb6fc`

---
### `x86_64-linux`

  :x: 11 packages failed to build:

- mlflow-server
- python313Packages.daft
- python313Packages.mlflow
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.sagemaker-mlflow
- python314Packages.daft
- python314Packages.mlflow
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.sagemaker-mlflow

  :white_check_mark: 6 packages built:

- python313Packages.databricks-sdk
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python314Packages.databricks-sdk
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing

---
### `aarch64-linux`

  :x: 11 packages failed to build:

- mlflow-server
- python313Packages.daft
- python313Packages.mlflow
- python313Packages.mmcv
- python313Packages.mmengine
- python313Packages.sagemaker-mlflow
- python314Packages.daft
- python314Packages.mlflow
- python314Packages.mmcv
- python314Packages.mmengine
- python314Packages.sagemaker-mlflow

  :white_check_mark: 6 packages built:

- python313Packages.databricks-sdk
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python314Packages.databricks-sdk
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing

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

  :white_check_mark: 8 packages built:

- python313Packages.databricks-sdk
- python313Packages.mlflow-skinny
- python313Packages.mlflow-tracing
- python313Packages.sagemaker-mlflow
- python314Packages.databricks-sdk
- python314Packages.mlflow-skinny
- python314Packages.mlflow-tracing
- python314Packages.sagemaker-mlflow

---

Error logs: `aarch64-darwin`

mlflow-server
<pre>Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
Executing wheelUnpackPhase
Finished executing wheelUnpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
/nix/var/nix/builds/nix-9787-906098693/dist /nix/var/nix/builds/nix-9787-906098693
Unpacking to: unpacked/mlflow-3.14.0...OK
Repacking wheel as ./mlflow-3.14.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-9787-906098693
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mlflow-3.14.0-py3-none-any.whl
  - pandas&lt;3 not satisfied by version 3.0.4</pre>

python313Packages.mlflow
<pre>Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
Executing wheelUnpackPhase
Finished executing wheelUnpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
/nix/var/nix/builds/nix-46998-1875114795/dist /nix/var/nix/builds/nix-46998-1875114795
Unpacking to: unpacked/mlflow-3.14.0...OK
Repacking wheel as ./mlflow-3.14.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-46998-1875114795
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mlflow-3.14.0-py3-none-any.whl
  - pandas&lt;3 not satisfied by version 3.0.4</pre>

python314Packages.mlflow
<pre>Using pythonImportsCheckPhase
Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
Executing wheelUnpackPhase
Finished executing wheelUnpackPhase
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
no Makefile or custom buildPhase, doing nothing
/nix/var/nix/builds/nix-9809-1772858120/dist /nix/var/nix/builds/nix-9809-1772858120
Unpacking to: unpacked/mlflow-3.14.0...OK
Repacking wheel as ./mlflow-3.14.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-9809-1772858120
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for mlflow-3.14.0-py3-none-any.whl
  - pandas&lt;3 not satisfied by version 3.0.4</pre>
