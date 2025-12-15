From: "daspk04" <daspk04@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.fastcan: init at 0.5.0
Date: Mon, 15 Dec 2025 19:26:54 +0000
Message-ID: <471049.c3657241599@nixpkgs.nixlore.dev>
In-Reply-To: <471049@nixpkgs.nixlore.dev>
References: <471049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471049#issuecomment-3657241599
X-GitHub-Login: daspk04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 471049`
Commit: [`58fd35119e6504f8dd453d9373b0958a08d25e0b`](https://github.com/NixOS/nixpkgs/commit/58fd35119e6504f8dd453d9373b0958a08d25e0b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/58fd35119e6504f8dd453d9373b0958a08d25e0b..pull/471049/head))
Merge: [`6063285cfb5b916a297fcfd82685bc04e5e1bb94`](https://github.com/NixOS/nixpkgs/commit/6063285cfb5b916a297fcfd82685bc04e5e1bb94)

Logs: https://github.com/daspk04/nixpkgs-review-gha/actions/runs/20242668302

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.fastcan
- python312Packages.fastcan.dist
- python313Packages.fastcan
- python313Packages.fastcan.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.fastcan
- python312Packages.fastcan.dist
- python313Packages.fastcan
- python313Packages.fastcan.dist

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python312Packages.fastcan
- python312Packages.fastcan.dist
- python313Packages.fastcan
- python313Packages.fastcan.dist

---

Error logs: `x86_64-darwin`

python312Packages.fastcan
<pre>checking for references to /nix/build/nix-7025-1783842512/ in /nix/store/i13wp7vabyv0i3m420c9nk8iy3qsgvlg-python3.12-fastcan-0.5.0-dist...
patching script interpreter paths in /nix/store/i13wp7vabyv0i3m420c9nk8iy3qsgvlg-python3.12-fastcan-0.5.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: fastcan
pythonImportsCheckPhase completed in 46 seconds
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
/nix/store/nq5a7s4z5bkzk653mx94s9n8jnsl9s64-stdenv-darwin/setup: line 267: cd: /build: No such file or directory</pre>

python313Packages.fastcan
<pre>checking for references to /nix/build/nix-7025-1783842511/ in /nix/store/2kr8bypysw61xj7j7lyxjrm4b6slz6ds-python3.13-fastcan-0.5.0-dist...
patching script interpreter paths in /nix/store/2kr8bypysw61xj7j7lyxjrm4b6slz6ds-python3.13-fastcan-0.5.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: fastcan
pythonImportsCheckPhase completed in 47 seconds
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
/nix/store/nq5a7s4z5bkzk653mx94s9n8jnsl9s64-stdenv-darwin/setup: line 267: cd: /build: No such file or directory</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- python312Packages.fastcan
- python312Packages.fastcan.dist
- python313Packages.fastcan
- python313Packages.fastcan.dist

---

Error logs: `aarch64-darwin`

python312Packages.fastcan
<pre>stripping (with command strip and flags -S) in  /nix/store/434i7qw02qccfmc2lfkbm3v0ganhpkp6-python3.12-fastcan-0.5.0/lib
checking for references to /nix/build/nix-10317-728624005/ in /nix/store/7py5rn8113zsxwycqcmp107n66594qry-python3.12-fastcan-0.5.0-dist...
patching script interpreter paths in /nix/store/7py5rn8113zsxwycqcmp107n66594qry-python3.12-fastcan-0.5.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: fastcan
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
/nix/store/dnjd7b7v5vyd8g152ziivp2jaz56bb5l-stdenv-darwin/setup: line 267: cd: /build: No such file or directory</pre>

python313Packages.fastcan
<pre>stripping (with command strip and flags -S) in  /nix/store/8lwprjp01hbvm8f9nyrmhhnnxl8bvmgi-python3.13-fastcan-0.5.0/lib
checking for references to /nix/build/nix-10317-728624006/ in /nix/store/12q6lfzxnd99m3d5yg0skwamxdwpzm0k-python3.13-fastcan-0.5.0-dist...
patching script interpreter paths in /nix/store/12q6lfzxnd99m3d5yg0skwamxdwpzm0k-python3.13-fastcan-0.5.0-dist
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
Running phase: installCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installCheckPhase&quot; }
no Makefile or custom installCheckPhase, doing nothing
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: fastcan
Running phase: pytestCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pytestCheckPhase&quot; }
Executing pytestCheckPhase
/nix/store/dnjd7b7v5vyd8g152ziivp2jaz56bb5l-stdenv-darwin/setup: line 267: cd: /build: No such file or directory</pre>
