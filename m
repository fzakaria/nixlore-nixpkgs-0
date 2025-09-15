From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.qtconsole: 5.6.1 -> 5.7.0
Date: Mon, 15 Sep 2025 23:04:31 +0000
Message-ID: <443280.c3294266174@nixpkgs.nixlore.dev>
In-Reply-To: <443280@nixpkgs.nixlore.dev>
References: <443280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443280#issuecomment-3294266174
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 443280`
Commit: [`1d4e7fe6953ab278310abeb3e3c61bc2158b757e`](https://github.com/NixOS/nixpkgs/commit/1d4e7fe6953ab278310abeb3e3c61bc2158b757e) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1d4e7fe6953ab278310abeb3e3c61bc2158b757e..pull/443280/head))
Merge: [`bda767db5c43c36f1c8cacf7d221b06bf27f1629`](https://github.com/NixOS/nixpkgs/commit/bda767db5c43c36f1c8cacf7d221b06bf27f1629)

Logs: https://github.com/GaetanLepage/nixpkgs-review-gha/actions/runs/17748870155

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- python312Packages.spyder
- python312Packages.spyder.dist
- python313Packages.spyder
- python313Packages.spyder.dist
- spyder
- spyder.dist

  :white_check_mark: 13 packages built:

- inkcut
- inkcut.dist
- inkscape-extensions.inkcut
- napari (python312Packages.napari)
- napari.dist (python312Packages.napari.dist)
- python312Packages.napari-console
- python312Packages.napari-console.dist
- python312Packages.qtconsole
- python312Packages.qtconsole.dist
- python313Packages.napari-console
- python313Packages.napari-console.dist
- python313Packages.qtconsole
- python313Packages.qtconsole.dist

---
### `aarch64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- python312Packages.spyder
- python312Packages.spyder.dist
- python313Packages.spyder
- python313Packages.spyder.dist
- spyder
- spyder.dist

  :white_check_mark: 13 packages built:

- inkcut
- inkcut.dist
- inkscape-extensions.inkcut
- napari (python312Packages.napari)
- napari.dist (python312Packages.napari.dist)
- python312Packages.napari-console
- python312Packages.napari-console.dist
- python312Packages.qtconsole
- python312Packages.qtconsole.dist
- python313Packages.napari-console
- python313Packages.napari-console.dist
- python313Packages.qtconsole
- python313Packages.qtconsole.dist

---
### `x86_64-darwin` (sandbox = true)

  :x: 9 packages failed to build:

- inkcut
- inkcut.dist
- inkscape-extensions.inkcut
- python312Packages.napari-console
- python312Packages.napari-console.dist
- python312Packages.qtconsole
- python312Packages.qtconsole.dist
- python313Packages.napari-console
- python313Packages.napari-console.dist

  :white_check_mark: 2 packages built:

- python313Packages.qtconsole
- python313Packages.qtconsole.dist

---

Error logs: `x86_64-darwin`

python312Packages.qtconsole
<pre>Running phase: fixupPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;fixupPhase&quot; }
checking for references to /nix/build/nix-build-python3.12-qtconsole-5.7.0.drv-7299-3038252035/ in /nix/store/cs5s0pclymc5b0yj3gyg1vk5bl0jmfg7-python3.12-qtconsole-5.7.0...
patching script interpreter paths in /nix/store/cs5s0pclymc5b0yj3gyg1vk5bl0jmfg7-python3.12-qtconsole-5.7.0
stripping (with command strip and flags -S) in  /nix/store/cs5s0pclymc5b0yj3gyg1vk5bl0jmfg7-python3.12-qtconsole-5.7.0/lib /nix/store/cs5s0pclymc5b0yj3gyg1vk5bl0jmfg7-python3.12-qtconsole-5.7.0/bin
checking for references to /nix/build/nix-build-python3.12-qtconsole-5.7.0.drv-7299-3038252035/ in /nix/store/blf367gjkkq8410pdf6r4aw4pzv870l8-python3.12-qtconsole-5.7.0-dist...
patching script interpreter paths in /nix/store/blf367gjkkq8410pdf6r4aw4pzv870l8-python3.12-qtconsole-5.7.0-dist
Rewriting #!/nix/store/b6v9c1s74p34vlvhi9yafjyq728wjyqp-python3-3.12.11/bin/python3.12 to #!/nix/store/b6v9c1s74p34vlvhi9yafjyq728wjyqp-python3-3.12.11
wrapping `/nix/store/cs5s0pclymc5b0yj3gyg1vk5bl0jmfg7-python3.12-qtconsole-5.7.0/bin/jupyter-qtconsole&#x27;...
Executing pythonRemoveTestsDir
Finished executing pythonRemoveTestsDir
fixupPhase completed in 48 seconds
Running phase: pythonCatchConflictsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonCatchConflictsPhase&quot; }
Running phase: pythonRemoveBinBytecodePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRemoveBinBytecodePhase&quot; }
Running phase: pythonImportsCheckPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonImportsCheckPhase&quot; }
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: qtconsole</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 3 packages failed to build:

- inkcut
- inkcut.dist
- inkscape-extensions.inkcut

  :white_check_mark: 8 packages built:

- python312Packages.napari-console
- python312Packages.napari-console.dist
- python312Packages.qtconsole
- python312Packages.qtconsole.dist
- python313Packages.napari-console
- python313Packages.napari-console.dist
- python313Packages.qtconsole
- python313Packages.qtconsole.dist
