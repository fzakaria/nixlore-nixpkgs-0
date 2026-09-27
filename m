From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pgsrip: 0.1.12 -> 0.2.1; enable tests
Date: Sun, 27 Sep 2026 10:43:49 +0000
Message-ID: <567423.c5855140409@nixpkgs.nixlore.dev>
In-Reply-To: <567423@nixpkgs.nixlore.dev>
References: <567423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567423#issuecomment-5855140409
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#567423](https://github.com/NixOS/nixpkgs/pull/567423)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 567423`
Commit: [`0b365e3f86575fe6b3d21cf4543898cd8df0c4f7`](https://github.com/NixOS/nixpkgs/commit/0b365e3f86575fe6b3d21cf4543898cd8df0c4f7) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0b365e3f86575fe6b3d21cf4543898cd8df0c4f7..pull/567423/head))
Merge: [`9f80ed3d10fa313f2b4de9616bbcee175625046a`](https://github.com/NixOS/nixpkgs/commit/9f80ed3d10fa313f2b4de9616bbcee175625046a)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/36312515788

---
### `x86_64-linux`

  :white_check_mark: 29 packages built:

- cleanit
- cleanit.dist
- fastflix
- fastflix.dist
- flexget
- flexget.dist
- mpvScripts.autosub
- pgsrip
- pgsrip.dist
- python313Packages.cleanit
- python313Packages.cleanit.dist
- python313Packages.knowit
- python313Packages.knowit.dist
- python313Packages.pgsrip
- python313Packages.pgsrip.dist
- python313Packages.subliminal
- python313Packages.subliminal.dist
- python313Packages.trakit
- python313Packages.trakit.dist
- python314Packages.cleanit
- python314Packages.cleanit.dist
- python314Packages.knowit
- python314Packages.knowit.dist
- python314Packages.pgsrip
- python314Packages.pgsrip.dist
- python314Packages.subliminal
- python314Packages.subliminal.dist
- python314Packages.trakit
- python314Packages.trakit.dist

---
### `aarch64-linux`

  :white_check_mark: 29 packages built:

- cleanit
- cleanit.dist
- fastflix
- fastflix.dist
- flexget
- flexget.dist
- mpvScripts.autosub
- pgsrip
- pgsrip.dist
- python313Packages.cleanit
- python313Packages.cleanit.dist
- python313Packages.knowit
- python313Packages.knowit.dist
- python313Packages.pgsrip
- python313Packages.pgsrip.dist
- python313Packages.subliminal
- python313Packages.subliminal.dist
- python313Packages.trakit
- python313Packages.trakit.dist
- python314Packages.cleanit
- python314Packages.cleanit.dist
- python314Packages.knowit
- python314Packages.knowit.dist
- python314Packages.pgsrip
- python314Packages.pgsrip.dist
- python314Packages.subliminal
- python314Packages.subliminal.dist
- python314Packages.trakit
- python314Packages.trakit.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- flexget
- flexget.dist

  :white_check_mark: 25 packages built:

- cleanit
- cleanit.dist
- mpvScripts.autosub
- pgsrip
- pgsrip.dist
- python313Packages.cleanit
- python313Packages.cleanit.dist
- python313Packages.knowit
- python313Packages.knowit.dist
- python313Packages.pgsrip
- python313Packages.pgsrip.dist
- python313Packages.subliminal
- python313Packages.subliminal.dist
- python313Packages.trakit
- python313Packages.trakit.dist
- python314Packages.cleanit
- python314Packages.cleanit.dist
- python314Packages.knowit
- python314Packages.knowit.dist
- python314Packages.pgsrip
- python314Packages.pgsrip.dist
- python314Packages.subliminal
- python314Packages.subliminal.dist
- python314Packages.trakit
- python314Packages.trakit.dist

---

Error logs: `aarch64-darwin`

flexget
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built flexget-3.21.0-py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-9366-3726165743/source/dist /nix/build/nix-9366-3726165743/source
Unpacking to: unpacked/flexget-3.21.0...OK
Repacking wheel as ./flexget-3.21.0-py3-none-any.whl...OK
/nix/build/nix-9366-3726165743/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for flexget-3.21.0-py3-none-any.whl
  - cryptography not installed</pre>
