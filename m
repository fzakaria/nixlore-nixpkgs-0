From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.azure-mgmt-common: migrate to pyproject
Date: Fri, 05 Jun 2026 08:49:32 +0000
Message-ID: <528248.c4629748439@nixpkgs.nixlore.dev>
In-Reply-To: <528248@nixpkgs.nixlore.dev>
References: <528248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528248#issuecomment-4629748439
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 528248`
Commit: [`170a5615332e72bb22d7eaefaff8f501970cee33`](https://github.com/NixOS/nixpkgs/commit/170a5615332e72bb22d7eaefaff8f501970cee33) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/170a5615332e72bb22d7eaefaff8f501970cee33..pull/528248/head))
Merge: [`abba2f740d33237f847daaa3085671d1f0a8c3e9`](https://github.com/NixOS/nixpkgs/commit/abba2f740d33237f847daaa3085671d1f0a8c3e9)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/27001275955

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- azure-cli-extensions.cloud-service
- azure-cli-extensions.cloud-service.dist
- barman
- barman.dist

  :white_check_mark: 26 packages built:

- aks-mcp-server
- azure-cli
- azure-cli.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- prowler
- prowler.dist
- python313Packages.azure-mgmt-common
- python313Packages.azure-mgmt-common.dist
- python313Packages.azure-mgmt-compute
- python313Packages.azure-mgmt-compute.dist
- python313Packages.azure-mgmt-resource
- python313Packages.azure-mgmt-resource.dist
- python313Packages.azure-mgmt-storage
- python313Packages.azure-mgmt-storage.dist
- python314Packages.azure-mgmt-common
- python314Packages.azure-mgmt-common.dist
- python314Packages.azure-mgmt-compute
- python314Packages.azure-mgmt-compute.dist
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
= 1 failed, 3009 passed, 1 skipped, 13 deselected, 126 warnings in 88.33s (0:01:28) =</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- azure-cli-extensions.cloud-service
- azure-cli-extensions.cloud-service.dist
- barman
- barman.dist

  :white_check_mark: 25 packages built:

- aks-mcp-server
- azure-cli
- azure-cli.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- prowler
- prowler.dist
- python313Packages.azure-mgmt-common
- python313Packages.azure-mgmt-common.dist
- python313Packages.azure-mgmt-compute
- python313Packages.azure-mgmt-compute.dist
- python313Packages.azure-mgmt-resource
- python313Packages.azure-mgmt-resource.dist
- python313Packages.azure-mgmt-storage
- python313Packages.azure-mgmt-storage.dist
- python314Packages.azure-mgmt-common
- python314Packages.azure-mgmt-common.dist
- python314Packages.azure-mgmt-compute
- python314Packages.azure-mgmt-compute.dist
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
=== 1 failed, 3009 passed, 1 skipped, 13 deselected, 126 warnings in 57.53s ====</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- azure-cli-extensions.cloud-service
- azure-cli-extensions.cloud-service.dist
- barman
- barman.dist

  :white_check_mark: 24 packages built:

- aks-mcp-server
- azure-cli
- azure-cli.dist
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- python313Packages.azure-mgmt-common
- python313Packages.azure-mgmt-common.dist
- python313Packages.azure-mgmt-compute
- python313Packages.azure-mgmt-compute.dist
- python313Packages.azure-mgmt-resource
- python313Packages.azure-mgmt-resource.dist
- python313Packages.azure-mgmt-storage
- python313Packages.azure-mgmt-storage.dist
- python314Packages.azure-mgmt-common
- python314Packages.azure-mgmt-common.dist
- python314Packages.azure-mgmt-compute
- python314Packages.azure-mgmt-compute.dist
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
  /nix/build/nix-6190-1714491727/source/barman/cloud.py:1126: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    tf.extractall(path=dst)

tests/test_cloud.py::TestCloudTarUploader::test_add[None]
tests/test_cloud.py::TestCloudTarUploader::test_add[bz2]
tests/test_cloud.py::TestCloudTarUploader::test_add[gz]
tests/test_cloud.py::TestCloudTarUploader::test_add[snappy]
tests/test_cloud.py::TestCloudTarUploader::test_add[lz4]
  /nix/build/nix-6190-1714491727/source/tests/test_cloud.py:4507: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    tf.extractall(path=dest_path)

tests/test_server.py: 18 warnings
  /nix/build/nix-6190-1714491727/source/barman/server.py:3308: DeprecationWarning: &#x27;maxsplit&#x27; is passed as positional argument
    checksum, path = re.split(r&quot; [* ]&quot;, line, 1)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_fs.py::TestUnixLocalCommand::test_get_path_device_number - barman.exceptions.FsOperationFailed: Failed to get file mode for /nix/build...
= 1 failed, 3008 passed, 1 skipped, 14 deselected, 126 warnings in 233.53s (0:03:53) =</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- azure-cli-extensions.cloud-service
- azure-cli-extensions.cloud-service.dist
- barman
- barman.dist
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist

  :white_check_mark: 24 packages built:

- aks-mcp-server
- azure-cli
- azure-cli.dist
- pgadmin4
- pgadmin4.dist
- prowler
- prowler.dist
- python313Packages.azure-mgmt-common
- python313Packages.azure-mgmt-common.dist
- python313Packages.azure-mgmt-compute
- python313Packages.azure-mgmt-compute.dist
- python313Packages.azure-mgmt-resource
- python313Packages.azure-mgmt-resource.dist
- python313Packages.azure-mgmt-storage
- python313Packages.azure-mgmt-storage.dist
- python314Packages.azure-mgmt-common
- python314Packages.azure-mgmt-common.dist
- python314Packages.azure-mgmt-compute
- python314Packages.azure-mgmt-compute.dist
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
  /nix/build/nix-5193-3417494872/source/barman/cloud.py:1126: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    tf.extractall(path=dst)

tests/test_cloud.py::TestCloudTarUploader::test_add[None]
tests/test_cloud.py::TestCloudTarUploader::test_add[bz2]
tests/test_cloud.py::TestCloudTarUploader::test_add[gz]
tests/test_cloud.py::TestCloudTarUploader::test_add[snappy]
tests/test_cloud.py::TestCloudTarUploader::test_add[lz4]
  /nix/build/nix-5193-3417494872/source/tests/test_cloud.py:4507: DeprecationWarning: Python 3.14 will, by default, filter extracted tar archives and reject files or modify their metadata. Use the filter argument to control this behavior.
    tf.extractall(path=dest_path)

tests/test_server.py: 18 warnings
  /nix/build/nix-5193-3417494872/source/barman/server.py:3308: DeprecationWarning: &#x27;maxsplit&#x27; is passed as positional argument
    checksum, path = re.split(r&quot; [* ]&quot;, line, 1)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_fs.py::TestUnixLocalCommand::test_get_path_device_number - barman.exceptions.FsOperationFailed: Failed to get file mode for /nix/build...
= 1 failed, 3008 passed, 1 skipped, 14 deselected, 126 warnings in 72.01s (0:01:12) =</pre>

pgadmin4-desktopmode
<pre>➤ YN0000: │ /nix/build/nix-5193-3417494875/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: CHANGELOG.md
➤ YN0000: │ /nix/build/nix-5193-3417494875/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: LICENSE
➤ YN0000: │ /nix/build/nix-5193-3417494875/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: README.md
➤ YN0000: │ /nix/build/nix-5193-3417494875/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/bundle.js
➤ YN0000: │ /nix/build/nix-5193-3417494875/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/bundle.js.map
➤ YN0000: │ /nix/build/nix-5193-3417494875/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/index.d.ts
➤ YN0000: │ /nix/build/nix-5193-3417494875/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/index.js
➤ YN0000: │ /nix/build/nix-5193-3417494875/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/index.js.map
➤ YN0000: │ /nix/build/nix-5193-3417494875/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/styles.css
➤ YN0000: │ /nix/build/nix-5193-3417494875/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: lib/styles.css.map
➤ YN0000: │ /nix/build/nix-5193-3417494875/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: package.json
➤ YN0000: │ /nix/build/nix-5193-3417494875/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: Package archive generated in /nix/build/nix-5193-3417494875/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4/package.tgz
➤ YN0000: │ /nix/build/nix-5193-3417494875/source/web/.yarn/checkouts/8ddaa7bed99c8329e39b8ff37ba156f7fc8e85d4 STDOUT ➤ YN0000: Done in 0s 91ms
(node:22230) Warning: File descriptor 18 closed but not opened in unmanaged mode
(Use `node --trace-warnings ...` to show where the warning was created)
➤ YN0000: └ Completed in 9s 392ms
➤ YN0000: ┌ Link step
➤ 8;;https://yarnpkg.com/advanced/error-codes#yn0001---exceptionYN00018;;: │ Error: While persisting /nix/build/nix-5193-3417494875/source/web/.yarn/cache/@testing-library-dom-npm-10.4.1-928d6cd2a7-19ce048012.zip/node_modules/@testing-library/dom/ -&gt; /nix/build/nix-5193-3417494875/source/web/node_modules/@testing-library/dom EBADF: bad file descriptor, write
➤ YN0000: └ Completed in 4s 874ms
➤ YN0000: · Failed with errors in 14s 637ms</pre>
