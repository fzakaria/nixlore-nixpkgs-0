From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.azure-mgmt-nspkg: migrate to pyproject
Date: Fri, 05 Jun 2026 14:19:41 +0000
Message-ID: <528389.c4632559705@nixpkgs.nixlore.dev>
In-Reply-To: <528389@nixpkgs.nixlore.dev>
References: <528389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528389#issuecomment-4632559705
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528389`
Commit: [`ce05f1eaaffb6da15d788a6939b549cf1c420bab`](https://github.com/NixOS/nixpkgs/commit/ce05f1eaaffb6da15d788a6939b549cf1c420bab) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/ce05f1eaaffb6da15d788a6939b549cf1c420bab..pull/528389/head))
Merge: [`f054f22bfb652e8df62ce1260683ce197c74be9d`](https://github.com/NixOS/nixpkgs/commit/f054f22bfb652e8df62ce1260683ce197c74be9d)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/27015643167

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- azure-cli-extensions.cloud-service
- azure-cli-extensions.cloud-service.dist

  :white_check_mark: 72 packages built:

- aks-mcp-server
- azure-cli
- azure-cli.dist
- barman
- barman.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- prowler
- prowler.dist
- python313Packages.azure-mgmt-commerce
- python313Packages.azure-mgmt-commerce.dist
- python313Packages.azure-mgmt-common
- python313Packages.azure-mgmt-common.dist
- python313Packages.azure-mgmt-compute
- python313Packages.azure-mgmt-compute.dist
- python313Packages.azure-mgmt-consumption
- python313Packages.azure-mgmt-consumption.dist
- python313Packages.azure-mgmt-datalake-analytics
- python313Packages.azure-mgmt-datalake-analytics.dist
- python313Packages.azure-mgmt-datalake-nspkg
- python313Packages.azure-mgmt-datalake-nspkg.dist
- python313Packages.azure-mgmt-datalake-store
- python313Packages.azure-mgmt-datalake-store.dist
- python313Packages.azure-mgmt-devspaces
- python313Packages.azure-mgmt-devspaces.dist
- python313Packages.azure-mgmt-iothubprovisioningservices
- python313Packages.azure-mgmt-iothubprovisioningservices.dist
- python313Packages.azure-mgmt-machinelearningcompute
- python313Packages.azure-mgmt-machinelearningcompute.dist
- python313Packages.azure-mgmt-managementpartner
- python313Packages.azure-mgmt-managementpartner.dist
- python313Packages.azure-mgmt-notificationhubs
- python313Packages.azure-mgmt-notificationhubs.dist
- python313Packages.azure-mgmt-nspkg
- python313Packages.azure-mgmt-nspkg.dist
- python313Packages.azure-mgmt-resource
- python313Packages.azure-mgmt-resource.dist
- python313Packages.azure-mgmt-storage
- python313Packages.azure-mgmt-storage.dist
- python314Packages.azure-mgmt-commerce
- python314Packages.azure-mgmt-commerce.dist
- python314Packages.azure-mgmt-common
- python314Packages.azure-mgmt-common.dist
- python314Packages.azure-mgmt-compute
- python314Packages.azure-mgmt-compute.dist
- python314Packages.azure-mgmt-consumption
- python314Packages.azure-mgmt-consumption.dist
- python314Packages.azure-mgmt-datalake-analytics
- python314Packages.azure-mgmt-datalake-analytics.dist
- python314Packages.azure-mgmt-datalake-nspkg
- python314Packages.azure-mgmt-datalake-nspkg.dist
- python314Packages.azure-mgmt-datalake-store
- python314Packages.azure-mgmt-datalake-store.dist
- python314Packages.azure-mgmt-devspaces
- python314Packages.azure-mgmt-devspaces.dist
- python314Packages.azure-mgmt-iothubprovisioningservices
- python314Packages.azure-mgmt-iothubprovisioningservices.dist
- python314Packages.azure-mgmt-machinelearningcompute
- python314Packages.azure-mgmt-machinelearningcompute.dist
- python314Packages.azure-mgmt-managementpartner
- python314Packages.azure-mgmt-managementpartner.dist
- python314Packages.azure-mgmt-notificationhubs
- python314Packages.azure-mgmt-notificationhubs.dist
- python314Packages.azure-mgmt-nspkg
- python314Packages.azure-mgmt-nspkg.dist
- python314Packages.azure-mgmt-resource
- python314Packages.azure-mgmt-resource.dist
- python314Packages.azure-mgmt-storage
- python314Packages.azure-mgmt-storage.dist
- vscode-extensions.ms-azuretools.vscode-bicep

---

Error logs: `x86_64-linux`

azure-cli-extensions.cloud-service
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
Executing wheelUnpackPhase
Finished executing wheelUnpackPhase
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
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cloud_service-1.0.1-py3-none-any.whl
  - azure-mgmt-compute~=33.0.0 not satisfied by version 37.1.0
  - azure-mgmt-compute~=33.0.0 not satisfied by version 37.1.0</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- azure-cli-extensions.cloud-service
- azure-cli-extensions.cloud-service.dist
- barman
- barman.dist

  :white_check_mark: 69 packages built:

- aks-mcp-server
- azure-cli
- azure-cli.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- prowler
- prowler.dist
- python313Packages.azure-mgmt-commerce
- python313Packages.azure-mgmt-commerce.dist
- python313Packages.azure-mgmt-common
- python313Packages.azure-mgmt-common.dist
- python313Packages.azure-mgmt-compute
- python313Packages.azure-mgmt-compute.dist
- python313Packages.azure-mgmt-consumption
- python313Packages.azure-mgmt-consumption.dist
- python313Packages.azure-mgmt-datalake-analytics
- python313Packages.azure-mgmt-datalake-analytics.dist
- python313Packages.azure-mgmt-datalake-nspkg
- python313Packages.azure-mgmt-datalake-nspkg.dist
- python313Packages.azure-mgmt-datalake-store
- python313Packages.azure-mgmt-datalake-store.dist
- python313Packages.azure-mgmt-devspaces
- python313Packages.azure-mgmt-devspaces.dist
- python313Packages.azure-mgmt-iothubprovisioningservices
- python313Packages.azure-mgmt-iothubprovisioningservices.dist
- python313Packages.azure-mgmt-machinelearningcompute
- python313Packages.azure-mgmt-machinelearningcompute.dist
- python313Packages.azure-mgmt-managementpartner
- python313Packages.azure-mgmt-managementpartner.dist
- python313Packages.azure-mgmt-notificationhubs
- python313Packages.azure-mgmt-notificationhubs.dist
- python313Packages.azure-mgmt-nspkg
- python313Packages.azure-mgmt-nspkg.dist
- python313Packages.azure-mgmt-resource
- python313Packages.azure-mgmt-resource.dist
- python313Packages.azure-mgmt-storage
- python313Packages.azure-mgmt-storage.dist
- python314Packages.azure-mgmt-commerce
- python314Packages.azure-mgmt-commerce.dist
- python314Packages.azure-mgmt-common
- python314Packages.azure-mgmt-common.dist
- python314Packages.azure-mgmt-compute
- python314Packages.azure-mgmt-compute.dist
- python314Packages.azure-mgmt-consumption
- python314Packages.azure-mgmt-consumption.dist
- python314Packages.azure-mgmt-datalake-analytics
- python314Packages.azure-mgmt-datalake-analytics.dist
- python314Packages.azure-mgmt-datalake-nspkg
- python314Packages.azure-mgmt-datalake-nspkg.dist
- python314Packages.azure-mgmt-datalake-store
- python314Packages.azure-mgmt-datalake-store.dist
- python314Packages.azure-mgmt-devspaces
- python314Packages.azure-mgmt-devspaces.dist
- python314Packages.azure-mgmt-iothubprovisioningservices
- python314Packages.azure-mgmt-iothubprovisioningservices.dist
- python314Packages.azure-mgmt-machinelearningcompute
- python314Packages.azure-mgmt-machinelearningcompute.dist
- python314Packages.azure-mgmt-managementpartner
- python314Packages.azure-mgmt-managementpartner.dist
- python314Packages.azure-mgmt-notificationhubs
- python314Packages.azure-mgmt-notificationhubs.dist
- python314Packages.azure-mgmt-nspkg
- python314Packages.azure-mgmt-nspkg.dist
- python314Packages.azure-mgmt-resource
- python314Packages.azure-mgmt-resource.dist
- python314Packages.azure-mgmt-storage
- python314Packages.azure-mgmt-storage.dist

---

Error logs: `aarch64-linux`

azure-cli-extensions.cloud-service
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
Executing wheelUnpackPhase
Finished executing wheelUnpackPhase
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
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cloud_service-1.0.1-py3-none-any.whl
  - azure-mgmt-compute~=33.0.0 not satisfied by version 37.1.0
  - azure-mgmt-compute~=33.0.0 not satisfied by version 37.1.0</pre>

barman
<pre>tests/test_cloud.py: 10 warnings
  /build/source/barman/cloud.py:1126: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    tf.extractall(path=dst)

tests/test_cloud.py::TestCloudTarUploader::test_add[None]
tests/test_cloud.py::TestCloudTarUploader::test_add[bz2]
tests/test_cloud.py::TestCloudTarUploader::test_add[gz]
tests/test_cloud.py::TestCloudTarUploader::test_add[snappy]
tests/test_cloud.py::TestCloudTarUploader::test_add[lz4]
  /build/source/tests/test_cloud.py:4507: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    tf.extractall(path=dest_path)

tests/test_server.py: 18 warnings
  /build/source/barman/server.py:3308: DeprecationWarning: &#x27;maxsplit&#x27; is passed as positional argument
    checksum, path = re.split(r&quot; [* ]&quot;, line, 1)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_postgres.py::TestPostgresKeepAlive::test_thread_is_always_terminated - AssertionError: assert True is False
=== 1 failed, 3009 passed, 1 skipped, 13 deselected, 126 warnings in 54.70s ====</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- azure-cli-extensions.cloud-service
- azure-cli-extensions.cloud-service.dist
- barman
- barman.dist
- pgadmin4
- pgadmin4.dist

  :white_check_mark: 66 packages built:

- aks-mcp-server
- azure-cli
- azure-cli.dist
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- python313Packages.azure-mgmt-commerce
- python313Packages.azure-mgmt-commerce.dist
- python313Packages.azure-mgmt-common
- python313Packages.azure-mgmt-common.dist
- python313Packages.azure-mgmt-compute
- python313Packages.azure-mgmt-compute.dist
- python313Packages.azure-mgmt-consumption
- python313Packages.azure-mgmt-consumption.dist
- python313Packages.azure-mgmt-datalake-analytics
- python313Packages.azure-mgmt-datalake-analytics.dist
- python313Packages.azure-mgmt-datalake-nspkg
- python313Packages.azure-mgmt-datalake-nspkg.dist
- python313Packages.azure-mgmt-datalake-store
- python313Packages.azure-mgmt-datalake-store.dist
- python313Packages.azure-mgmt-devspaces
- python313Packages.azure-mgmt-devspaces.dist
- python313Packages.azure-mgmt-iothubprovisioningservices
- python313Packages.azure-mgmt-iothubprovisioningservices.dist
- python313Packages.azure-mgmt-machinelearningcompute
- python313Packages.azure-mgmt-machinelearningcompute.dist
- python313Packages.azure-mgmt-managementpartner
- python313Packages.azure-mgmt-managementpartner.dist
- python313Packages.azure-mgmt-notificationhubs
- python313Packages.azure-mgmt-notificationhubs.dist
- python313Packages.azure-mgmt-nspkg
- python313Packages.azure-mgmt-nspkg.dist
- python313Packages.azure-mgmt-resource
- python313Packages.azure-mgmt-resource.dist
- python313Packages.azure-mgmt-storage
- python313Packages.azure-mgmt-storage.dist
- python314Packages.azure-mgmt-commerce
- python314Packages.azure-mgmt-commerce.dist
- python314Packages.azure-mgmt-common
- python314Packages.azure-mgmt-common.dist
- python314Packages.azure-mgmt-compute
- python314Packages.azure-mgmt-compute.dist
- python314Packages.azure-mgmt-consumption
- python314Packages.azure-mgmt-consumption.dist
- python314Packages.azure-mgmt-datalake-analytics
- python314Packages.azure-mgmt-datalake-analytics.dist
- python314Packages.azure-mgmt-datalake-nspkg
- python314Packages.azure-mgmt-datalake-nspkg.dist
- python314Packages.azure-mgmt-datalake-store
- python314Packages.azure-mgmt-datalake-store.dist
- python314Packages.azure-mgmt-devspaces
- python314Packages.azure-mgmt-devspaces.dist
- python314Packages.azure-mgmt-iothubprovisioningservices
- python314Packages.azure-mgmt-iothubprovisioningservices.dist
- python314Packages.azure-mgmt-machinelearningcompute
- python314Packages.azure-mgmt-machinelearningcompute.dist
- python314Packages.azure-mgmt-managementpartner
- python314Packages.azure-mgmt-managementpartner.dist
- python314Packages.azure-mgmt-notificationhubs
- python314Packages.azure-mgmt-notificationhubs.dist
- python314Packages.azure-mgmt-nspkg
- python314Packages.azure-mgmt-nspkg.dist
- python314Packages.azure-mgmt-resource
- python314Packages.azure-mgmt-resource.dist
- python314Packages.azure-mgmt-storage
- python314Packages.azure-mgmt-storage.dist
- vscode-extensions.ms-azuretools.vscode-bicep

---

Error logs: `x86_64-darwin`

azure-cli-extensions.cloud-service
<pre>Sourcing python-namespaces-hook
Sourcing python-catch-conflicts-hook.sh
Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
Executing wheelUnpackPhase
Finished executing wheelUnpackPhase
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
no Makefile or custom buildPhase, doing nothing
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cloud_service-1.0.1-py3-none-any.whl
  - azure-mgmt-compute~=33.0.0 not satisfied by version 37.1.0
  - azure-mgmt-compute~=33.0.0 not satisfied by version 37.1.0</pre>

barman
<pre>tests/test_cloud.py: 10 warnings
  /nix/build/nix-11488-2039140453/source/barman/cloud.py:1126: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    tf.extractall(path=dst)

tests/test_cloud.py::TestCloudTarUploader::test_add[None]
tests/test_cloud.py::TestCloudTarUploader::test_add[bz2]
tests/test_cloud.py::TestCloudTarUploader::test_add[gz]
tests/test_cloud.py::TestCloudTarUploader::test_add[snappy]
tests/test_cloud.py::TestCloudTarUploader::test_add[lz4]
  /nix/build/nix-11488-2039140453/source/tests/test_cloud.py:4507: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    tf.extractall(path=dest_path)

tests/test_server.py: 18 warnings
  /nix/build/nix-11488-2039140453/source/barman/server.py:3308: DeprecationWarning: &#x27;maxsplit&#x27; is passed as positional argument
    checksum, path = re.split(r&quot; [* ]&quot;, line, 1)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_fs.py::TestUnixLocalCommand::test_get_path_device_number - barman.exceptions.FsOperationFailed: Failed to get file mode for /nix/build...
= 1 failed, 3008 passed, 1 skipped, 14 deselected, 126 warnings in 247.97s (0:04:07) =</pre>

pgadmin4
<pre>➤ YN0000: │ /nix/build/nix-11488-2039140477/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: README.md
➤ YN0000: │ /nix/build/nix-11488-2039140477/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/bundle.js
➤ YN0000: │ /nix/build/nix-11488-2039140477/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/bundle.js.map
➤ YN0000: │ /nix/build/nix-11488-2039140477/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/index.d.ts
➤ YN0000: │ /nix/build/nix-11488-2039140477/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/index.js
➤ YN0000: │ /nix/build/nix-11488-2039140477/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/index.js.map
➤ YN0000: │ /nix/build/nix-11488-2039140477/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/styles.css
➤ YN0000: │ /nix/build/nix-11488-2039140477/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/styles.css.map
➤ YN0000: │ /nix/build/nix-11488-2039140477/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: package.json
➤ YN0000: │ /nix/build/nix-11488-2039140477/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: Package archive generated in /nix/build/nix-11488-2039140477/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4/package.tgz
➤ YN0000: │ /nix/build/nix-11488-2039140477/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: Done in 0s 376ms
➤ YN0000: └ Completed in 14s 782ms
➤ YN0000: ┌ Link step
(node:65549) Warning: File descriptor 18 closed but not opened in unmanaged mode
(Use `node --trace-warnings ...` to show where the warning was created)
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0001---exceptionYN00018;;: │ AggregateError: While persisting /nix/build/nix-11488-2039140477/source/web/.yarn/cache/@babel-core-npm-7.29.0-a74bfc561b-5127d2e8e8.zip/node_modules/@babel/core/ -&gt; /nix/build/nix-11488-2039140477/source/web/node_modules/@babel/core EBADF: bad file descriptor, write
    at node:fs:2293:20
    at FSReqCallback.oncomplete (node:fs:185:23)
➤ YN0000: └ Completed in 4s 763ms
➤ YN0000: · Failed with errors in 21s 42ms</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 8 packages failed to build:

- azure-cli-extensions.cloud-service
- azure-cli-extensions.cloud-service.dist
- barman
- barman.dist
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- prowler
- prowler.dist

  :white_check_mark: 66 packages built:

- aks-mcp-server
- azure-cli
- azure-cli.dist
- pgadmin4
- pgadmin4.dist
- python313Packages.azure-mgmt-commerce
- python313Packages.azure-mgmt-commerce.dist
- python313Packages.azure-mgmt-common
- python313Packages.azure-mgmt-common.dist
- python313Packages.azure-mgmt-compute
- python313Packages.azure-mgmt-compute.dist
- python313Packages.azure-mgmt-consumption
- python313Packages.azure-mgmt-consumption.dist
- python313Packages.azure-mgmt-datalake-analytics
- python313Packages.azure-mgmt-datalake-analytics.dist
- python313Packages.azure-mgmt-datalake-nspkg
- python313Packages.azure-mgmt-datalake-nspkg.dist
- python313Packages.azure-mgmt-datalake-store
- python313Packages.azure-mgmt-datalake-store.dist
- python313Packages.azure-mgmt-devspaces
- python313Packages.azure-mgmt-devspaces.dist
- python313Packages.azure-mgmt-iothubprovisioningservices
- python313Packages.azure-mgmt-iothubprovisioningservices.dist
- python313Packages.azure-mgmt-machinelearningcompute
- python313Packages.azure-mgmt-machinelearningcompute.dist
- python313Packages.azure-mgmt-managementpartner
- python313Packages.azure-mgmt-managementpartner.dist
- python313Packages.azure-mgmt-notificationhubs
- python313Packages.azure-mgmt-notificationhubs.dist
- python313Packages.azure-mgmt-nspkg
- python313Packages.azure-mgmt-nspkg.dist
- python313Packages.azure-mgmt-resource
- python313Packages.azure-mgmt-resource.dist
- python313Packages.azure-mgmt-storage
- python313Packages.azure-mgmt-storage.dist
- python314Packages.azure-mgmt-commerce
- python314Packages.azure-mgmt-commerce.dist
- python314Packages.azure-mgmt-common
- python314Packages.azure-mgmt-common.dist
- python314Packages.azure-mgmt-compute
- python314Packages.azure-mgmt-compute.dist
- python314Packages.azure-mgmt-consumption
- python314Packages.azure-mgmt-consumption.dist
- python314Packages.azure-mgmt-datalake-analytics
- python314Packages.azure-mgmt-datalake-analytics.dist
- python314Packages.azure-mgmt-datalake-nspkg
- python314Packages.azure-mgmt-datalake-nspkg.dist
- python314Packages.azure-mgmt-datalake-store
- python314Packages.azure-mgmt-datalake-store.dist
- python314Packages.azure-mgmt-devspaces
- python314Packages.azure-mgmt-devspaces.dist
- python314Packages.azure-mgmt-iothubprovisioningservices
- python314Packages.azure-mgmt-iothubprovisioningservices.dist
- python314Packages.azure-mgmt-machinelearningcompute
- python314Packages.azure-mgmt-machinelearningcompute.dist
- python314Packages.azure-mgmt-managementpartner
- python314Packages.azure-mgmt-managementpartner.dist
- python314Packages.azure-mgmt-notificationhubs
- python314Packages.azure-mgmt-notificationhubs.dist
- python314Packages.azure-mgmt-nspkg
- python314Packages.azure-mgmt-nspkg.dist
- python314Packages.azure-mgmt-resource
- python314Packages.azure-mgmt-resource.dist
- python314Packages.azure-mgmt-storage
- python314Packages.azure-mgmt-storage.dist
- vscode-extensions.ms-azuretools.vscode-bicep

---

Error logs: `aarch64-darwin`

azure-cli-extensions.cloud-service
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
Executing wheelUnpackPhase
Finished executing wheelUnpackPhase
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
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cloud_service-1.0.1-py3-none-any.whl
  - azure-mgmt-compute~=33.0.0 not satisfied by version 37.1.0
  - azure-mgmt-compute~=33.0.0 not satisfied by version 37.1.0</pre>

barman
<pre>tests/test_cloud.py: 10 warnings
  /nix/build/nix-7462-3226560252/source/barman/cloud.py:1126: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    tf.extractall(path=dst)

tests/test_cloud.py::TestCloudTarUploader::test_add[None]
tests/test_cloud.py::TestCloudTarUploader::test_add[bz2]
tests/test_cloud.py::TestCloudTarUploader::test_add[gz]
tests/test_cloud.py::TestCloudTarUploader::test_add[snappy]
tests/test_cloud.py::TestCloudTarUploader::test_add[lz4]
  /nix/build/nix-7462-3226560252/source/tests/test_cloud.py:4507: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    tf.extractall(path=dest_path)

tests/test_server.py: 18 warnings
  /nix/build/nix-7462-3226560252/source/barman/server.py:3308: DeprecationWarning: &#x27;maxsplit&#x27; is passed as positional argument
    checksum, path = re.split(r&quot; [* ]&quot;, line, 1)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_fs.py::TestUnixLocalCommand::test_get_path_device_number - barman.exceptions.FsOperationFailed: Failed to get file mode for /nix/build...
= 1 failed, 3008 passed, 1 skipped, 14 deselected, 126 warnings in 99.32s (0:01:39) =</pre>

pgadmin4-desktopmode
<pre>➤ YN0000: │ /nix/build/nix-7462-3226560266/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: CHANGELOG.md
➤ YN0000: │ /nix/build/nix-7462-3226560266/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: LICENSE
➤ YN0000: │ /nix/build/nix-7462-3226560266/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: README.md
➤ YN0000: │ /nix/build/nix-7462-3226560266/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/bundle.js
➤ YN0000: │ /nix/build/nix-7462-3226560266/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/bundle.js.map
➤ YN0000: │ /nix/build/nix-7462-3226560266/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/index.d.ts
➤ YN0000: │ /nix/build/nix-7462-3226560266/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/index.js
➤ YN0000: │ /nix/build/nix-7462-3226560266/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/index.js.map
➤ YN0000: │ /nix/build/nix-7462-3226560266/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/styles.css
➤ YN0000: │ /nix/build/nix-7462-3226560266/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/styles.css.map
➤ YN0000: │ /nix/build/nix-7462-3226560266/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: package.json
➤ YN0000: │ /nix/build/nix-7462-3226560266/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: Package archive generated in /nix/build/nix-7462-3226560266/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4/package.tgz
➤ YN0000: │ /nix/build/nix-7462-3226560266/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: Done in 0s 79ms
(node:31431) Warning: File descriptor 19 closed but not opened in unmanaged mode
(Use `node --trace-warnings ...` to show where the warning was created)
➤ YN0000: └ Completed in 8s 537ms
➤ YN0000: ┌ Link step
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0001---exceptionYN00018;;: │ Error: While persisting /nix/build/nix-7462-3226560266/source/web/.yarn/cache/autoprefixer-npm-10.4.27-ae1864f4ac-698ad9e234.zip/node_modules/autoprefixer/ -&gt; /nix/build/nix-7462-3226560266/source/web/node_modules/autoprefixer EBADF: bad file descriptor, close
➤ YN0000: └ Completed in 4s 876ms
➤ YN0000: · Failed with errors in 13s 706ms</pre>
