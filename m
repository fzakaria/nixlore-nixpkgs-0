From: "SuperSandroBot" <SuperSandroBot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.feedgenerator: 2.2.0 -> 2.2.1
Date: Wed, 27 Aug 2025 14:20:30 +0000
Message-ID: <437530.c3228411175@nixpkgs.nixlore.dev>
In-Reply-To: <437530@nixpkgs.nixlore.dev>
References: <437530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437530#issuecomment-3228411175
X-GitHub-Login: SuperSandroBot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 437530`
Commit: [`7d6f95d252d6238d423ae5a96e53aa76d83dd7d5`](https://github.com/NixOS/nixpkgs/commit/7d6f95d252d6238d423ae5a96e53aa76d83dd7d5) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/7d6f95d252d6238d423ae5a96e53aa76d83dd7d5..pull/437530/head))
Merge: [`445a7733d1458ff4e9d1666894957508b0a2d098`](https://github.com/NixOS/nixpkgs/commit/445a7733d1458ff4e9d1666894957508b0a2d098)

Logs: https://github.com/SuperSandro2000/nixpkgs-review-gha/actions/runs/17269024068

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- napari (python312Packages.napari)
- napari.dist (python312Packages.napari.dist)
- python312Packages.napari-npe2
- python312Packages.napari-npe2.dist

  :white_check_mark: 16 packages built:

- mediagoblin
- mediagoblin.dist
- python312Packages.feedgenerator
- python312Packages.feedgenerator.dist
- python312Packages.pelican
- python312Packages.pelican.dist
- python312Packages.pytomlpp
- python312Packages.pytomlpp.dist
- python313Packages.feedgenerator
- python313Packages.feedgenerator.dist
- python313Packages.pelican
- python313Packages.pelican.dist
- python313Packages.pytomlpp
- python313Packages.pytomlpp.dist
- sigal
- sigal.dist

---

Error logs: `x86_64-linux`

python312Packages.napari-npe2
<pre>Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 0.7.9
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built npe2-0.7.9-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for npe2-0.7.9-py3-none-any.whl
  - platformdirs not installed</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- napari (python312Packages.napari)
- napari.dist (python312Packages.napari.dist)
- python312Packages.napari-npe2
- python312Packages.napari-npe2.dist

  :white_check_mark: 16 packages built:

- mediagoblin
- mediagoblin.dist
- python312Packages.feedgenerator
- python312Packages.feedgenerator.dist
- python312Packages.pelican
- python312Packages.pelican.dist
- python312Packages.pytomlpp
- python312Packages.pytomlpp.dist
- python313Packages.feedgenerator
- python313Packages.feedgenerator.dist
- python313Packages.pelican
- python313Packages.pelican.dist
- python313Packages.pytomlpp
- python313Packages.pytomlpp.dist
- sigal
- sigal.dist

---

Error logs: `aarch64-linux`

python312Packages.napari-npe2
<pre>Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Setting SETUPTOOLS_SCM_PRETEND_VERSION to 0.7.9
Including all tracked files automatically
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built npe2-0.7.9-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for npe2-0.7.9-py3-none-any.whl
  - platformdirs not installed</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- mediagoblin
- mediagoblin.dist

  :white_check_mark: 14 packages built:

- python312Packages.feedgenerator
- python312Packages.feedgenerator.dist
- python312Packages.pelican
- python312Packages.pelican.dist
- python312Packages.pytomlpp
- python312Packages.pytomlpp.dist
- python313Packages.feedgenerator
- python313Packages.feedgenerator.dist
- python313Packages.pelican
- python313Packages.pelican.dist
- python313Packages.pytomlpp
- python313Packages.pytomlpp.dist
- sigal
- sigal.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 16 packages built:

- mediagoblin
- mediagoblin.dist
- python312Packages.feedgenerator
- python312Packages.feedgenerator.dist
- python312Packages.pelican
- python312Packages.pelican.dist
- python312Packages.pytomlpp
- python312Packages.pytomlpp.dist
- python313Packages.feedgenerator
- python313Packages.feedgenerator.dist
- python313Packages.pelican
- python313Packages.pelican.dist
- python313Packages.pytomlpp
- python313Packages.pytomlpp.dist
- sigal
- sigal.dist
