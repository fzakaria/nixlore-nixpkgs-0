From: "RossSmyth" <RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: Allow users to set nativeInstallCheckInputs and installCheckInputs
Date: Tue, 02 Sep 2025 18:38:51 +0000
Message-ID: <439663.c3246404728@nixpkgs.nixlore.dev>
In-Reply-To: <439663@nixpkgs.nixlore.dev>
References: <439663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439663#issuecomment-3246404728
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 439663`
Commit: [`4241178a620a5a55d32dcfb90a39a24816b6a5ac`](https://github.com/NixOS/nixpkgs/commit/4241178a620a5a55d32dcfb90a39a24816b6a5ac) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/4241178a620a5a55d32dcfb90a39a24816b6a5ac..pull/439663/head))
Merge: [`50ee1f832e636820bbfd392bdb1d410176e68e63`](https://github.com/NixOS/nixpkgs/commit/50ee1f832e636820bbfd392bdb1d410176e68e63)

Logs: https://github.com/RossSmyth/nixpkgs-review-gha/actions/runs/17412511357

---
### `x86_64-linux`

  :x: 10 packages failed to build:

- cfclient
- cfclient.dist
- python312Packages.cflib
- python312Packages.cflib.dist
- python312Packages.fmpy
- python312Packages.fmpy.dist
- python313Packages.cflib
- python313Packages.cflib.dist
- python313Packages.fmpy
- python313Packages.fmpy.dist

  :white_check_mark: 12 packages built:

- github-to-sops
- github-to-sops.dist
- kcc
- kcc.dist
- mike (python313Packages.mike)
- mike.dist (python313Packages.mike.dist)
- nvitop
- nvitop.dist
- python312Packages.mike
- python312Packages.mike.dist
- snakefmt
- snakefmt.dist

---

Error logs: `x86_64-linux`

python312Packages.cflib
<pre>adding &#x27;tools/build/test&#x27;
adding &#x27;tools/build/verify&#x27;
adding &#x27;tools/build-docs/build-docs&#x27;
adding &#x27;cflib-0.1.28.dist-info/METADATA&#x27;
adding &#x27;cflib-0.1.28.dist-info/WHEEL&#x27;
adding &#x27;cflib-0.1.28.dist-info/top_level.txt&#x27;
adding &#x27;cflib-0.1.28.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built cflib-0.1.28-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/cflib-0.1.28...OK
Repacking wheel as ./cflib-0.1.28-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cflib-0.1.28-py3-none-any.whl
  - packaging~=24.2 not satisfied by version 25.0</pre>

---
### `aarch64-linux`

  :x: 6 packages failed to build:

- cfclient
- cfclient.dist
- python312Packages.cflib
- python312Packages.cflib.dist
- python313Packages.cflib
- python313Packages.cflib.dist

  :white_check_mark: 12 packages built:

- github-to-sops
- github-to-sops.dist
- kcc
- kcc.dist
- mike (python313Packages.mike)
- mike.dist (python313Packages.mike.dist)
- nvitop
- nvitop.dist
- python312Packages.mike
- python312Packages.mike.dist
- snakefmt
- snakefmt.dist

---

Error logs: `aarch64-linux`

python312Packages.cflib
<pre>adding &#x27;tools/build/test&#x27;
adding &#x27;tools/build/verify&#x27;
adding &#x27;tools/build-docs/build-docs&#x27;
adding &#x27;cflib-0.1.28.dist-info/METADATA&#x27;
adding &#x27;cflib-0.1.28.dist-info/WHEEL&#x27;
adding &#x27;cflib-0.1.28.dist-info/top_level.txt&#x27;
adding &#x27;cflib-0.1.28.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built cflib-0.1.28-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/cflib-0.1.28...OK
Repacking wheel as ./cflib-0.1.28-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cflib-0.1.28-py3-none-any.whl
  - packaging~=24.2 not satisfied by version 25.0</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- mike (python313Packages.mike)
- mike.dist (python313Packages.mike.dist)

  :white_check_mark: 8 packages built:

- github-to-sops
- github-to-sops.dist
- kcc
- kcc.dist
- python312Packages.mike
- python312Packages.mike.dist
- snakefmt
- snakefmt.dist

---

Error logs: `aarch64-darwin`

mike
<pre>/nix/build/nix-build-python3.13-mike-2.1.3.drv-5669-951703382/source/test/integration/test_serve.py:40: in _check_serve
    self.assertEqual(stdout_start,
E   AssertionError: &#x27;&#x27; != &#x27;Starting server at http://localhost:8888/\nPress Ctrl+C to quit.\n&#x27;
E   + Starting server at http://localhost:8888/
E   + Press Ctrl+C to quit.
=============================== warnings summary ===============================
test/unit/test_commands.py: 39 warnings
test/unit/test_git_utils.py: 8 warnings
  /nix/build/nix-build-python3.13-mike-2.1.3.drv-5669-951703382/source/mike/git_utils.py:396: DeprecationWarning: &#x27;maxsplit&#x27; is passed as positional argument
    strmode, _, _, filename = re.split(r&#x27;\s&#x27;, line.rstrip(), 3)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/integration/test_serve.py::TestServe::test_ahead_remote - AssertionError: &#x27;&#x27; != &#x27;Starting server at http://localhost:8888/\nPress Ctr...
FAILED test/integration/test_serve.py::TestServe::test_behind_remote - AssertionError: &#x27;&#x27; != &#x27;Starting server at http://localhost:8888/\nPress Ctr...
FAILED test/integration/test_serve.py::TestServe::test_diverged_remote - AssertionError: &#x27;&#x27; != &#x27;Starting server at http://localhost:8888/\nPress Ctr...
FAILED test/integration/test_serve.py::TestServe::test_from_subdir - AssertionError: &#x27;&#x27; != &#x27;Starting server at http://localhost:8888/\nPress Ctr...
FAILED test/integration/test_serve.py::TestServe::test_local_empty - AssertionError: &#x27;&#x27; != &#x27;Starting server at http://localhost:8888/\nPress Ctr...
FAILED test/integration/test_serve.py::TestServe::test_serve - AssertionError: &#x27;&#x27; != &#x27;Starting server at http://localhost:8888/\nPress Ctr...
============ 6 failed, 430 passed, 47 warnings in 328.48s (0:05:28) ============</pre>
