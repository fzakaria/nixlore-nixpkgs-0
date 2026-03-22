From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.apprise: 1.9.8 -> 1.9.9
Date: Sun, 22 Mar 2026 19:49:25 +0000
Message-ID: <502104.c4106868883@nixpkgs.nixlore.dev>
In-Reply-To: <502104@nixpkgs.nixlore.dev>
References: <502104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502104#issuecomment-4106868883
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 502104`
Commit: [`7a5ad4f7dc27daca6e78791b935797dcb1e80a4c`](https://github.com/NixOS/nixpkgs/commit/7a5ad4f7dc27daca6e78791b935797dcb1e80a4c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7a5ad4f7dc27daca6e78791b935797dcb1e80a4c..pull/502104/head))
Merge: [`0413a8b615d438f4665a8ab253e472bea62c5f18`](https://github.com/NixOS/nixpkgs/commit/0413a8b615d438f4665a8ab253e472bea62c5f18)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/23410751296

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- prefect (python313Packages.prefect, python314Packages.prefect)
- prefect.dist (python313Packages.prefect.dist, python314Packages.prefect.dist)

  :white_check_mark: 21 packages built:

- apprise (python313Packages.apprise)
- apprise.dist (python313Packages.apprise.dist)
- borgmatic
- borgmatic.dist
- changedetection-io
- changedetection-io.dist
- healthchecks
- mealie
- mealie.dist
- moonraker
- nemorosa
- nemorosa.dist
- pinchflat
- prometheus-borgmatic-exporter
- prometheus-borgmatic-exporter.dist
- python314Packages.apprise
- python314Packages.apprise.dist
- sabnzbd
- tests.home-assistant-component-tests.apprise
- unifi-protect-backup
- unifi-protect-backup.dist

---

Error logs: `x86_64-linux`

prefect
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built prefect-3.5.0-py3-none-any.whl
Finished creating a wheel...
/build/prefect-3.5.0/dist /build/prefect-3.5.0
Unpacking to: unpacked/prefect-3.5.0...OK
Repacking wheel as ./prefect-3.5.0-py3-none-any.whl...OK
/build/prefect-3.5.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for prefect-3.5.0-py3-none-any.whl
  - pytz&lt;2026,&gt;=2021.1 not satisfied by version 2026.1.post1</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- prefect (python313Packages.prefect, python314Packages.prefect)
- prefect.dist (python313Packages.prefect.dist, python314Packages.prefect.dist)

  :white_check_mark: 21 packages built:

- apprise (python313Packages.apprise)
- apprise.dist (python313Packages.apprise.dist)
- borgmatic
- borgmatic.dist
- changedetection-io
- changedetection-io.dist
- healthchecks
- mealie
- mealie.dist
- moonraker
- nemorosa
- nemorosa.dist
- pinchflat
- prometheus-borgmatic-exporter
- prometheus-borgmatic-exporter.dist
- python314Packages.apprise
- python314Packages.apprise.dist
- sabnzbd
- tests.home-assistant-component-tests.apprise
- unifi-protect-backup
- unifi-protect-backup.dist

---

Error logs: `aarch64-linux`

prefect
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built prefect-3.5.0-py3-none-any.whl
Finished creating a wheel...
/build/prefect-3.5.0/dist /build/prefect-3.5.0
Unpacking to: unpacked/prefect-3.5.0...OK
Repacking wheel as ./prefect-3.5.0-py3-none-any.whl...OK
/build/prefect-3.5.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for prefect-3.5.0-py3-none-any.whl
  - pytz&lt;2026,&gt;=2021.1 not satisfied by version 2026.1.post1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 6 packages failed to build:

- moonraker
- pinchflat
- prefect (python313Packages.prefect, python314Packages.prefect)
- prefect.dist (python313Packages.prefect.dist, python314Packages.prefect.dist)
- prometheus-borgmatic-exporter
- prometheus-borgmatic-exporter.dist

  :white_check_mark: 15 packages built:

- apprise (python313Packages.apprise)
- apprise.dist (python313Packages.apprise.dist)
- borgmatic
- borgmatic.dist
- changedetection-io
- changedetection-io.dist
- healthchecks
- mealie
- mealie.dist
- nemorosa
- nemorosa.dist
- python314Packages.apprise
- python314Packages.apprise.dist
- unifi-protect-backup
- unifi-protect-backup.dist

---

Error logs: `aarch64-darwin`

pinchflat
<pre>    (public_key 1.20.2) pubkey_os_cacerts.erl:301: :pubkey_os_cacerts.conv_error_reason(:no_cacerts_found)
    (public_key 1.20.2) pubkey_os_cacerts.erl:56: :pubkey_os_cacerts.get/0
    (esbuild 0.10.0) lib/esbuild/npm_registry.ex:101: Esbuild.NpmRegistry.do_fetch/1
    (esbuild 0.10.0) lib/esbuild/npm_registry.ex:67: Esbuild.NpmRegistry.fetch_file!/2
    (esbuild 0.10.0) lib/esbuild/npm_registry.ex:46: Esbuild.NpmRegistry.fetch_package!/2
    (esbuild 0.10.0) lib/esbuild.ex:241: Esbuild.install/0
    (elixir 1.18.4) lib/task/supervised.ex:101: Task.Supervised.invoke_mfa/2
Function: #Function&lt;1.110144940/0 in Esbuild.install&gt;
    Args: []

19:46:15.869 [debug] Downloading esbuild from https://registry.npmjs.org/@esbuild/darwin-arm64/0.17.11
** (ErlangError) Erlang error: :enoent
    :erlang.open_port({:spawn_executable, ~c&quot;/nix/build/nix-6635-1221533152/source/_build/esbuild-darwin-arm64&quot;}, [:use_stdio, :stderr_to_stdout, {:env, [{~c&quot;NODE_PATH&quot;, ~c&quot;/nix/build/nix-6635-1221533152/source/deps&quot;}]}, {:cd, &quot;/nix/build/nix-6635-1221533152/source/assets&quot;}, :exit_status, :binary, :hide, {:args, [&quot;js/app.js&quot;, &quot;--bundle&quot;, &quot;--target=es2017&quot;, &quot;--outdir=../priv/static/assets&quot;, &quot;--external:/fonts/*&quot;, &quot;--external:/images/*&quot;, &quot;--minify&quot;]}])
    (elixir 1.18.4) lib/system.ex:1131: System.do_cmd/3
    (esbuild 0.10.0) lib/esbuild.ex:184: Esbuild.run/2
    (esbuild 0.10.0) lib/mix/tasks/esbuild.ex:56: Mix.Tasks.Esbuild.install_and_run/1
    (mix 1.18.4) lib/mix/task.ex:495: anonymous fn/3 in Mix.Task.run_task/5
    (elixir 1.18.4) lib/enum.ex:987: Enum.&quot;-each/2-lists^foreach/1-0-&quot;/2
    (mix 1.18.4) lib/mix/task.ex:495: anonymous fn/3 in Mix.Task.run_task/5
    (mix 1.18.4) lib/mix/cli.ex:107: Mix.CLI.run_task/2</pre>

prefect
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built prefect-3.5.0-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-6635-1221533153/prefect-3.5.0/dist /nix/build/nix-6635-1221533153/prefect-3.5.0
Unpacking to: unpacked/prefect-3.5.0...OK
Repacking wheel as ./prefect-3.5.0-py3-none-any.whl...OK
/nix/build/nix-6635-1221533153/prefect-3.5.0
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for prefect-3.5.0-py3-none-any.whl
  - pytz&lt;2026,&gt;=2021.1 not satisfied by version 2026.1.post1</pre>

prometheus-borgmatic-exporter
<pre>      )
    File &quot;/nix/store/k8j8686a9ll9cbvzadra2b22rzsdlp7d-python3.13-waitress-3.0.2/lib/python3.13/site-packages/waitress/server.py&quot;, line 243, in __init__
      self.bind_server_socket()
      ~~~~~~~~~~~~~~~~~~~~~~~^^
    File &quot;/nix/store/k8j8686a9ll9cbvzadra2b22rzsdlp7d-python3.13-waitress-3.0.2/lib/python3.13/site-packages/waitress/server.py&quot;, line 364, in bind_server_socket
      self.bind(sockaddr)
      ~~~~~~~~~^^^^^^^^^^
    File &quot;/nix/store/k8j8686a9ll9cbvzadra2b22rzsdlp7d-python3.13-waitress-3.0.2/lib/python3.13/site-packages/waitress/wasyncore.py&quot;, line 374, in bind
      return self.socket.bind(addr)
             ~~~~~~~~~~~~~~~~^^^^^^
  PermissionError: [Errno 1] Operation not permitted

  Enable tracemalloc to get traceback where the object was allocated.
  See https://docs.pytest.org/en/stable/how-to/capture-warnings.html#resource-warnings for more info.
    warnings.warn(pytest.PytestUnhandledThreadExceptionWarning(msg))

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_http.py::test_metrics_endpoint - requests.exceptions.ConnectionError: HTTPConnectionPool(host=&#x27;localhost&#x27;, p...
=================== 1 failed, 26 passed, 1 warning in 1.51s ====================</pre>
