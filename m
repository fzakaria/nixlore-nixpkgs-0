From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tt-tools-common: 1.4.28 -> 1.4.30
Date: Sun, 12 Oct 2025 05:13:28 +0000
Message-ID: <451234.c3393940870@nixpkgs.nixlore.dev>
In-Reply-To: <451234@nixpkgs.nixlore.dev>
References: <451234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451234#issuecomment-3393940870
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 451234`
Commit: `20cc8cd00962ea1fe18faaf30356ce4ea1afce68`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.tt-smi
- python313Packages.tt-smi.dist

  :white_check_mark: 8 packages built:

- python312Packages.tt-flash
- python312Packages.tt-flash.dist
- python312Packages.tt-tools-common
- python312Packages.tt-tools-common.dist
- python313Packages.tt-flash
- python313Packages.tt-flash.dist
- python313Packages.tt-tools-common
- python313Packages.tt-tools-common.dist

---

Error logs: `x86_64-linux`

python313Packages.tt-smi
<pre>adding &#x27;tt_smi/log.py&#x27;
adding &#x27;tt_smi/tt_smi.py&#x27;
adding &#x27;tt_smi/tt_smi_backend.py&#x27;
adding &#x27;tt_smi/tt_smi_style.css&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/licenses/LICENSE&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/licenses/LICENSE_understanding.txt&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/METADATA&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/WHEEL&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/entry_points.txt&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/top_level.txt&#x27;
adding &#x27;tt_smi-3.0.30.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built tt_smi-3.0.30-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for tt_smi-3.0.30-py3-none-any.whl
  - tt-tools-common==1.4.28 not satisfied by version 1.4.30</pre>
