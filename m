From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tt-smi: 3.0.30 -> 5.2.0
Date: Fri, 05 Jun 2026 22:12:58 +0000
Message-ID: <528593.c4635984312@nixpkgs.nixlore.dev>
In-Reply-To: <528593@nixpkgs.nixlore.dev>
References: <528593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528593#issuecomment-4635984312
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528593`
Commit: `dc5ca3ad2ba7411d7488d930b7345a25ba729ddd`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.tt-flash
- python314Packages.tt-flash

  :white_check_mark: 7 packages built:

- luwen
- python313Packages.pyluwen
- python314Packages.pyluwen
- tt-burnin
- tt-smi
- tt-system-tools
- tt-topology

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.tt-flash
- python314Packages.tt-flash

  :white_check_mark: 7 packages built:

- luwen
- python313Packages.pyluwen
- python314Packages.pyluwen
- tt-burnin
- tt-smi
- tt-system-tools
- tt-topology

---
### `x86_64-darwin`

  :x: 2 packages failed to build:

- python313Packages.tt-flash
- python314Packages.tt-flash

  :white_check_mark: 5 packages built:

- luwen
- python313Packages.pyluwen
- python314Packages.pyluwen
- tt-burnin
- tt-topology

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.tt-flash
- python314Packages.tt-flash

  :white_check_mark: 5 packages built:

- luwen
- python313Packages.pyluwen
- python314Packages.pyluwen
- tt-burnin
- tt-topology

---

python313Packages.tt-flash
<pre>adding &#x27;tt_flash-3.6.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/licenses/LICENSE_understanding.txt&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/METADATA&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/WHEEL&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/entry_points.txt&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/top_level.txt&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built tt_flash-3.6.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/tt_flash-3.6.0...OK
Repacking wheel as ./tt_flash-3.6.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for tt_flash-3.6.0-py3-none-any.whl
  - tabulate==0.9.0 not satisfied by version 0.10.0</pre>

---

python313Packages.tt-flash
<pre>adding &#x27;tt_flash/data/wormhole/fw_defines.yaml&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/licenses/LICENSE_understanding.txt&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/METADATA&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/WHEEL&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/entry_points.txt&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/top_level.txt&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built tt_flash-3.6.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/tt_flash-3.6.0...OK
Repacking wheel as ./tt_flash-3.6.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for tt_flash-3.6.0-py3-none-any.whl
  - tabulate==0.9.0 not satisfied by version 0.10.0</pre>

---

python313Packages.tt-flash
<pre>adding &#x27;tt_flash/data/wormhole/fw_defines.yaml&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/licenses/LICENSE_understanding.txt&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/METADATA&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/WHEEL&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/entry_points.txt&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/top_level.txt&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-x86_64/wheel
Successfully built tt_flash-3.6.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-82719-3887747866/source/dist /nix/var/nix/builds/nix-82719-3887747866/source
Unpacking to: unpacked/tt_flash-3.6.0...OK
Repacking wheel as ./tt_flash-3.6.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-82719-3887747866/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for tt_flash-3.6.0-py3-none-any.whl
  - tabulate==0.9.0 not satisfied by version 0.10.0</pre>

python314Packages.tt-flash
<pre>adding &#x27;tt_flash/data/wormhole/fw_defines.yaml&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/licenses/LICENSE_understanding.txt&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/METADATA&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/WHEEL&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/entry_points.txt&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/top_level.txt&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-x86_64/wheel
Successfully built tt_flash-3.6.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-85414-176297711/source/dist /nix/var/nix/builds/nix-85414-176297711/source
Unpacking to: unpacked/tt_flash-3.6.0...OK
Repacking wheel as ./tt_flash-3.6.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-85414-176297711/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for tt_flash-3.6.0-py3-none-any.whl
  - tabulate==0.9.0 not satisfied by version 0.10.0</pre>

---

python313Packages.tt-flash
<pre>adding &#x27;tt_flash/data/wormhole/fw_defines.yaml&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/licenses/LICENSE_understanding.txt&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/METADATA&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/WHEEL&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/entry_points.txt&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/top_level.txt&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built tt_flash-3.6.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-78834-226597836/source/dist /nix/var/nix/builds/nix-78834-226597836/source
Unpacking to: unpacked/tt_flash-3.6.0...OK
Repacking wheel as ./tt_flash-3.6.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-78834-226597836/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for tt_flash-3.6.0-py3-none-any.whl
  - tabulate==0.9.0 not satisfied by version 0.10.0</pre>

python314Packages.tt-flash
<pre>adding &#x27;tt_flash/data/wormhole/fw_defines.yaml&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/licenses/LICENSE_understanding.txt&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/METADATA&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/WHEEL&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/entry_points.txt&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/top_level.txt&#x27;
adding &#x27;tt_flash-3.6.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built tt_flash-3.6.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-87277-1796676235/source/dist /nix/var/nix/builds/nix-87277-1796676235/source
Unpacking to: unpacked/tt_flash-3.6.0...OK
Repacking wheel as ./tt_flash-3.6.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-87277-1796676235/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for tt_flash-3.6.0-py3-none-any.whl
  - tabulate==0.9.0 not satisfied by version 0.10.0</pre>
