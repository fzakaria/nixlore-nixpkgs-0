From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensordict: 0.9.1 -> 0.10.0
Date: Mon, 08 Sep 2025 12:26:42 +0000
Message-ID: <441191.c3266060101@nixpkgs.nixlore.dev>
In-Reply-To: <441191@nixpkgs.nixlore.dev>
References: <441191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441191#issuecomment-3266060101
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 441191`
Commit: [`d07dfa15ca836e701273fb2b0eeb779533215002`](https://github.com/NixOS/nixpkgs/commit/d07dfa15ca836e701273fb2b0eeb779533215002) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/d07dfa15ca836e701273fb2b0eeb779533215002..pull/441191/head))
Merge: [`52edef2848a8a4267c92245877ec6798f09791bf`](https://github.com/NixOS/nixpkgs/commit/52edef2848a8a4267c92245877ec6798f09791bf)

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/17550375471

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- python312Packages.tensordict
- python312Packages.tensordict.dist
- python312Packages.torchrl
- python312Packages.torchrl.dist
- python313Packages.tensordict
- python313Packages.tensordict.dist

---

Error logs: `x86_64-linux`

python312Packages.tensordict
<pre>setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tutorials/src/.gitkeep&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 0.10.0
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

ERROR Missing dependencies:
	pybind11[global]
	pybind11_global==2.13.6</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.tensordict
- python312Packages.tensordict.dist
- python313Packages.tensordict
- python313Packages.tensordict.dist

---

Error logs: `aarch64-linux`

python312Packages.tensordict
<pre>setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tutorials/src/.gitkeep&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 0.10.0
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

ERROR Missing dependencies:
	pybind11[global]
	pybind11_global==2.13.6</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin` (sandbox = true)

  :x: 4 packages failed to build:

- python312Packages.tensordict
- python312Packages.tensordict.dist
- python313Packages.tensordict
- python313Packages.tensordict.dist

---

Error logs: `aarch64-darwin`

python312Packages.tensordict
<pre>setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/tutorials/src/.gitkeep&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 0.10.0
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

ERROR Missing dependencies:
	pybind11[global]
	pybind11_global==2.13.6</pre>
