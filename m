From: "drawbu" <drawbu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Package.atom: 0.11.0 -> 0.12.1; fix build failure
Date: Fri, 02 Jan 2026 22:07:33 +0000
Message-ID: <476378.c3706303594@nixpkgs.nixlore.dev>
In-Reply-To: <476378@nixpkgs.nixlore.dev>
References: <476378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476378#issuecomment-3706303594
X-GitHub-Login: drawbu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476378`
Commit: [`dc1e0ee99fb69adc6b7666162b87dbd75f2f6a3e`](https://github.com/NixOS/nixpkgs/commit/dc1e0ee99fb69adc6b7666162b87dbd75f2f6a3e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dc1e0ee99fb69adc6b7666162b87dbd75f2f6a3e..pull/476378/head))
Merge: [`b1b6b3b812e13ffe7d66b28ca54e8d721276f32a`](https://github.com/NixOS/nixpkgs/commit/b1b6b3b812e13ffe7d66b28ca54e8d721276f32a)

Logs: https://github.com/drawbu/nixpkgs-review-gha/actions/runs/20667243214

---
### `x86_64-linux`

  :white_check_mark: 15 packages built:

- inkcut
- inkcut.dist
- inkscape-extensions.inkcut
- python313Packages.atom
- python313Packages.atom.dist
- python313Packages.enaml
- python313Packages.enaml.dist
- python313Packages.enamlx
- python313Packages.enamlx.dist
- python314Packages.atom
- python314Packages.atom.dist
- python314Packages.enaml
- python314Packages.enaml.dist
- python314Packages.enamlx
- python314Packages.enamlx.dist

---
### `aarch64-linux`

  :white_check_mark: 15 packages built:

- inkcut
- inkcut.dist
- inkscape-extensions.inkcut
- python313Packages.atom
- python313Packages.atom.dist
- python313Packages.enaml
- python313Packages.enaml.dist
- python313Packages.enamlx
- python313Packages.enamlx.dist
- python314Packages.atom
- python314Packages.atom.dist
- python314Packages.enaml
- python314Packages.enaml.dist
- python314Packages.enamlx
- python314Packages.enamlx.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- inkcut
- inkcut.dist
- inkscape-extensions.inkcut

  :white_check_mark: 12 packages built:

- python313Packages.atom
- python313Packages.atom.dist
- python313Packages.enaml
- python313Packages.enaml.dist
- python313Packages.enamlx
- python313Packages.enamlx.dist
- python314Packages.atom
- python314Packages.atom.dist
- python314Packages.enaml
- python314Packages.enaml.dist
- python314Packages.enamlx
- python314Packages.enamlx.dist

---
### `aarch64-darwin` (sandbox = true)

  :x: 7 packages failed to build:

- inkcut
- inkcut.dist
- inkscape-extensions.inkcut
- python314Packages.enaml
- python314Packages.enaml.dist
- python314Packages.enamlx
- python314Packages.enamlx.dist

  :white_check_mark: 8 packages built:

- python313Packages.atom
- python313Packages.atom.dist
- python313Packages.enaml
- python313Packages.enaml.dist
- python313Packages.enamlx
- python313Packages.enamlx.dist
- python314Packages.atom
- python314Packages.atom.dist

---

Error logs: `aarch64-darwin`

python314Packages.enaml
<pre>Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for enaml-0.19.0-cp314-cp314-macosx_14_0_arm64.whl
Finished executing pythonRuntimeDepsCheck
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }
Executing pypaInstallPhase
Successfully installed enaml-0.19.0-cp314-cp314-macosx_14_0_arm64.whl
Finished executing pypaInstallPhase
Running phase: pythonOutputDistPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonOutputDistPhase&quot; }
Executing pythonOutputDistPhase
Finished executing pythonOutputDistPhase
Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-10271-3761778703/ in /nix/store/fgf40jaii9hayh3w68bzf063q4h9kpm5-python3.14-enaml-0.19.0...
patching script interpreter paths in /nix/store/fgf40jaii9hayh3w68bzf063q4h9kpm5-python3.14-enaml-0.19.0
stripping (with command strip and flags -S) in  /nix/store/fgf40jaii9hayh3w68bzf063q4h9kpm5-python3.14-enaml-0.19.0/lib /nix/store/fgf40jaii9hayh3w68bzf063q4h9kpm5-python3.14-enaml-0.19.0/bin</pre>
