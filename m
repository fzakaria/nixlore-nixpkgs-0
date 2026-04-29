From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fli: init at 0.8.4
Date: Wed, 29 Apr 2026 21:20:48 +0000
Message-ID: <509495.c4347593098@nixpkgs.nixlore.dev>
In-Reply-To: <509495@nixpkgs.nixlore.dev>
References: <509495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509495#issuecomment-4347593098
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 509495`
Commit: `0c3df06508aa2ab717c6e950da291b03d802798e`

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- fli (python313Packages.fli)
- fli.dist (python313Packages.fli.dist)
- python314Packages.fli
- python314Packages.fli.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- fli (python313Packages.fli)
- fli.dist (python313Packages.fli.dist)
- python314Packages.fli
- python314Packages.fli.dist

---
### `x86_64-darwin`

  :x: 4 packages failed to build:

- fli (python313Packages.fli)
- fli.dist (python313Packages.fli.dist)
- python314Packages.fli
- python314Packages.fli.dist

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- fli (python313Packages.fli)
- fli.dist (python313Packages.fli.dist)
- python314Packages.fli
- python314Packages.fli.dist

---

Error logs: `x86_64-darwin`

fli
<pre>Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built flights-0.8.4-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for flights-0.8.4-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed flights-0.8.4-py3-none-any.whl
Shell  not supported.
Shell  not supported.
Shell  not supported.
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/x34jwr4ddsj2llskpk2645zdwg33sjgh-python3.13-flights-0.8.4/share/bash-completion/completions/fli.bash&#x27; does not exist or has zero size</pre>

python314Packages.fli
<pre>Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built flights-0.8.4-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for flights-0.8.4-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed flights-0.8.4-py3-none-any.whl
Shell  not supported.
Shell  not supported.
Shell  not supported.
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/50jxr44250mif0kq2bazdniwz8d0c236-python3.14-flights-0.8.4/share/bash-completion/completions/fli.bash&#x27; does not exist or has zero size</pre>

---

Error logs: `aarch64-darwin`

fli
<pre>Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built flights-0.8.4-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for flights-0.8.4-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed flights-0.8.4-py3-none-any.whl
Shell  not supported.
Shell  not supported.
Shell  not supported.
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/sk3yjcqv7wpsgsalmmdlfnpf97q1xsj7-python3.13-flights-0.8.4/share/bash-completion/completions/fli.bash&#x27; does not exist or has zero size</pre>

python314Packages.fli
<pre>Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built flights-0.8.4-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for flights-0.8.4-py3-none-any.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
Executing pypaInstallPhase
Successfully installed flights-0.8.4-py3-none-any.whl
Shell  not supported.
Shell  not supported.
Shell  not supported.
ERROR: installShellCompletion: installShellCompletion: installed shell completion file `/nix/store/ail8f79zkdplnqpyx65m92abvgpn7cqw-python3.14-flights-0.8.4/share/bash-completion/completions/fli.bash&#x27; does not exist or has zero size</pre>
