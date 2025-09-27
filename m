From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.tt-smi: init at 3.0.30
Date: Sat, 27 Sep 2025 16:05:15 +0000
Message-ID: <444714.c3341883639@nixpkgs.nixlore.dev>
In-Reply-To: <444714@nixpkgs.nixlore.dev>
References: <444714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444714#issuecomment-3341883639
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 444714`
Commit: [`b019aacba281147ea3c97f38c8e6310e26c524ee`](https://github.com/NixOS/nixpkgs/commit/b019aacba281147ea3c97f38c8e6310e26c524ee) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b019aacba281147ea3c97f38c8e6310e26c524ee..pull/444714/head))
Merge: [`4d8c5d2a74b8a2b8d9ecf50b733639b491a1f15b`](https://github.com/NixOS/nixpkgs/commit/4d8c5d2a74b8a2b8d9ecf50b733639b491a1f15b)

Logs: https://github.com/qweered/nixpkgs-review-gha/actions/runs/18061854039

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python312Packages.tt-smi
- python312Packages.tt-smi.dist

  :white_check_mark: 14 packages built:

- python312Packages.pyluwen
- python312Packages.pyluwen.dist
- python312Packages.tt-flash
- python312Packages.tt-flash.dist
- python312Packages.tt-tools-common
- python312Packages.tt-tools-common.dist
- python313Packages.pyluwen
- python313Packages.pyluwen.dist
- python313Packages.tt-flash
- python313Packages.tt-flash.dist
- python313Packages.tt-smi
- python313Packages.tt-smi.dist
- python313Packages.tt-tools-common
- python313Packages.tt-tools-common.dist

---

Error logs: `x86_64-linux`

python312Packages.tt-smi
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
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

Traceback (most recent call last):
  File &quot;/nix/store/bzvrg3w5fl6814rw2q4fly92pz53mdq8-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_impl.py&quot;, line 402, in _call_hook
    raise BackendUnavailable(
pyproject_hooks._impl.BackendUnavailable: Cannot import &#x27;setuptools.build_meta&#x27;

ERROR Backend &#x27;setuptools.build_meta&#x27; is not available.</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python312Packages.tt-smi
- python312Packages.tt-smi.dist

  :white_check_mark: 14 packages built:

- python312Packages.pyluwen
- python312Packages.pyluwen.dist
- python312Packages.tt-flash
- python312Packages.tt-flash.dist
- python312Packages.tt-tools-common
- python312Packages.tt-tools-common.dist
- python313Packages.pyluwen
- python313Packages.pyluwen.dist
- python313Packages.tt-flash
- python313Packages.tt-flash.dist
- python313Packages.tt-smi
- python313Packages.tt-smi.dist
- python313Packages.tt-tools-common
- python313Packages.tt-tools-common.dist

---

Error logs: `aarch64-linux`

python312Packages.tt-smi
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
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

Traceback (most recent call last):
  File &quot;/nix/store/253mmg1s69bvmqa186iyjq7zrmlj2npv-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_impl.py&quot;, line 402, in _call_hook
    raise BackendUnavailable(
pyproject_hooks._impl.BackendUnavailable: Cannot import &#x27;setuptools.build_meta&#x27;

ERROR Backend &#x27;setuptools.build_meta&#x27; is not available.</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python312Packages.tt-smi
- python312Packages.tt-smi.dist

  :white_check_mark: 14 packages built:

- python312Packages.pyluwen
- python312Packages.pyluwen.dist
- python312Packages.tt-flash
- python312Packages.tt-flash.dist
- python312Packages.tt-tools-common
- python312Packages.tt-tools-common.dist
- python313Packages.pyluwen
- python313Packages.pyluwen.dist
- python313Packages.tt-flash
- python313Packages.tt-flash.dist
- python313Packages.tt-smi
- python313Packages.tt-smi.dist
- python313Packages.tt-tools-common
- python313Packages.tt-tools-common.dist

---

Error logs: `x86_64-darwin`

python312Packages.tt-smi
<pre>source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tt_smi/tt_smi_style.css&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

Traceback (most recent call last):
  File &quot;/nix/store/fnsf8am5knyivqqz22klw23g5x7s7k3y-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_impl.py&quot;, line 402, in _call_hook
    raise BackendUnavailable(
pyproject_hooks._impl.BackendUnavailable: Cannot import &#x27;setuptools.build_meta&#x27;

ERROR Backend &#x27;setuptools.build_meta&#x27; is not available.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- python312Packages.tt-smi
- python312Packages.tt-smi.dist

  :white_check_mark: 14 packages built:

- python312Packages.pyluwen
- python312Packages.pyluwen.dist
- python312Packages.tt-flash
- python312Packages.tt-flash.dist
- python312Packages.tt-tools-common
- python312Packages.tt-tools-common.dist
- python313Packages.pyluwen
- python313Packages.pyluwen.dist
- python313Packages.tt-flash
- python313Packages.tt-flash.dist
- python313Packages.tt-smi
- python313Packages.tt-smi.dist
- python313Packages.tt-tools-common
- python313Packages.tt-tools-common.dist

---

Error logs: `aarch64-darwin`

python312Packages.tt-smi
<pre>Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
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

Traceback (most recent call last):
  File &quot;/nix/store/r6jvmn45r94rdkl252kh4psafaqglrx3-python3.12-pyproject-hooks-1.2.0/lib/python3.12/site-packages/pyproject_hooks/_impl.py&quot;, line 402, in _call_hook
    raise BackendUnavailable(
pyproject_hooks._impl.BackendUnavailable: Cannot import &#x27;setuptools.build_meta&#x27;

ERROR Backend &#x27;setuptools.build_meta&#x27; is not available.</pre>
