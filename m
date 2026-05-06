From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.tt-flash: cleanup
Date: Wed, 06 May 2026 15:32:20 +0000
Message-ID: <517344.c4389638777@nixpkgs.nixlore.dev>
In-Reply-To: <517344@nixpkgs.nixlore.dev>
References: <517344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517344#issuecomment-4389638777
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 517344`
Commit: `80b6c4a63991ae47cd14b96178f05e3bbf4f49f9`

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- python313Packages.tt-flash
- python314Packages.tt-flash

---

Error logs: `aarch64-linux`

python313Packages.tt-flash
<pre>adding &#x27;tt_flash-3.6.5.dist-info/licenses/LICENSE_understanding.txt&#x27;
adding &#x27;tt_flash-3.6.5.dist-info/METADATA&#x27;
adding &#x27;tt_flash-3.6.5.dist-info/WHEEL&#x27;
adding &#x27;tt_flash-3.6.5.dist-info/entry_points.txt&#x27;
adding &#x27;tt_flash-3.6.5.dist-info/top_level.txt&#x27;
adding &#x27;tt_flash-3.6.5.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built tt_flash-3.6.5-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/tt_flash-3.6.5...OK
Repacking wheel as ./tt_flash-3.6.5-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for tt_flash-3.6.5-py3-none-any.whl
  - pyluwen~=0.8.0 not satisfied by version 0.7.11
  - tabulate==0.9.0 not satisfied by version 0.10.0</pre>
