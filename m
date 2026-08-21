From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.pyluwen: 0.8.5 -> 0.9.0
Date: Fri, 21 Aug 2026 19:51:55 +0000
Message-ID: <554963.c5374637863@nixpkgs.nixlore.dev>
In-Reply-To: <554963@nixpkgs.nixlore.dev>
References: <554963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554963#issuecomment-5374637863
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 554963`
Commit: `94e6da094c2f13ed5a7082282630b6f97186055c`

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- python313Packages.tt-flash
- python314Packages.tt-flash
- tt-topology

  :white_check_mark: 4 packages built:

- python313Packages.pyluwen
- python314Packages.pyluwen
- tt-smi
- tt-system-tools

---

python313Packages.tt-flash
<pre>adding &#x27;tt_flash-3.10.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;tt_flash-3.10.0.dist-info/licenses/LICENSE_understanding.txt&#x27;
adding &#x27;tt_flash-3.10.0.dist-info/METADATA&#x27;
adding &#x27;tt_flash-3.10.0.dist-info/WHEEL&#x27;
adding &#x27;tt_flash-3.10.0.dist-info/entry_points.txt&#x27;
adding &#x27;tt_flash-3.10.0.dist-info/top_level.txt&#x27;
adding &#x27;tt_flash-3.10.0.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built tt_flash-3.10.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/tt_flash-3.10.0...OK
Repacking wheel as ./tt_flash-3.10.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for tt_flash-3.10.0-py3-none-any.whl
  - pyluwen~=0.8.0 not satisfied by version 0.9.0</pre>

tt-topology
<pre>adding &#x27;tt_topology-1.2.20.dist-info/licenses/LICENSE&#x27;
adding &#x27;tt_topology-1.2.20.dist-info/licenses/LICENSE_understanding.txt&#x27;
adding &#x27;tt_topology-1.2.20.dist-info/METADATA&#x27;
adding &#x27;tt_topology-1.2.20.dist-info/WHEEL&#x27;
adding &#x27;tt_topology-1.2.20.dist-info/entry_points.txt&#x27;
adding &#x27;tt_topology-1.2.20.dist-info/top_level.txt&#x27;
adding &#x27;tt_topology-1.2.20.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built tt_topology-1.2.20-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/tt_topology-1.2.20...OK
Repacking wheel as ./tt_topology-1.2.20-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for tt_topology-1.2.20-py3-none-any.whl
  - pyluwen~=0.8.5 not satisfied by version 0.9.0</pre>
