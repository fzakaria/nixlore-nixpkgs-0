From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ratarmountcore: disable test that needs sample files from the test directory
Date: Thu, 06 Nov 2025 20:25:44 +0000
Message-ID: <459245.c3499262090@nixpkgs.nixlore.dev>
In-Reply-To: <459245@nixpkgs.nixlore.dev>
References: <459245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459245#issuecomment-3499262090
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 459245`
Commit: `5a309d8b1c6d9b3a7df8375e58e3ccf704d1dc34`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python312Packages.ratarmount
- python312Packages.ratarmount.dist
- ratarmount (python313Packages.ratarmount)
- ratarmount.dist (python313Packages.ratarmount.dist)

  :white_check_mark: 4 packages built:

- python312Packages.ratarmountcore
- python312Packages.ratarmountcore.dist
- python313Packages.ratarmountcore
- python313Packages.ratarmountcore.dist

---

Error logs: `aarch64-darwin`

python312Packages.ratarmount
<pre>adding &#x27;ratarmount/version.py&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/METADATA&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/WHEEL&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/entry_points.txt&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/top_level.txt&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/RECORD&#x27;
removing build/bdist.macosx-11.3-arm64/wheel
Successfully built ratarmount-1.1.2-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-build-python3.12-ratarmount-1.1.2.drv-0/b/ratarmount-1.1.2/dist /nix/var/nix/builds/nix-build-python3.12-ratarmount-1.1.2.drv-0/b/ratarmount-1.1.2
Unpacking to: unpacked/ratarmount-1.1.2...OK
Repacking wheel as ./ratarmount-1.1.2-py3-none-any.whl...OK
/nix/var/nix/builds/nix-build-python3.12-ratarmount-1.1.2.drv-0/b/ratarmount-1.1.2
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for ratarmount-1.1.2-py3-none-any.whl
  - mfusepy not installed</pre>

ratarmount
<pre>adding &#x27;ratarmount/version.py&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/METADATA&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/WHEEL&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/entry_points.txt&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/top_level.txt&#x27;
adding &#x27;ratarmount-1.1.2.dist-info/RECORD&#x27;
removing build/bdist.macosx-11.3-arm64/wheel
Successfully built ratarmount-1.1.2-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-build-python3.13-ratarmount-1.1.2.drv-0/b/ratarmount-1.1.2/dist /nix/var/nix/builds/nix-build-python3.13-ratarmount-1.1.2.drv-0/b/ratarmount-1.1.2
Unpacking to: unpacked/ratarmount-1.1.2...OK
Repacking wheel as ./ratarmount-1.1.2-py3-none-any.whl...OK
/nix/var/nix/builds/nix-build-python3.13-ratarmount-1.1.2.drv-0/b/ratarmount-1.1.2
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for ratarmount-1.1.2-py3-none-any.whl
  - mfusepy not installed</pre>
