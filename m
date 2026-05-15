From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.arviz: 0.23.4 -> 1.1.0
Date: Fri, 15 May 2026 17:01:08 +0000
Message-ID: <496016.c4461694533@nixpkgs.nixlore.dev>
In-Reply-To: <496016@nixpkgs.nixlore.dev>
References: <496016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496016#issuecomment-4461694533
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 496016`
Commit: `f87cee814a2e483338b596f6b43cf8db1d6aa9d7`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.bambi
- python313Packages.bambi.dist

  :white_check_mark: 26 packages built:

- python313Packages.arviz
- python313Packages.arviz-base
- python313Packages.arviz-base.dist
- python313Packages.arviz-plots
- python313Packages.arviz-plots.dist
- python313Packages.arviz-stats
- python313Packages.arviz-stats.dist
- python313Packages.arviz.dist
- python313Packages.corner
- python313Packages.corner.dist
- python313Packages.nutpie
- python313Packages.nutpie.dist
- python313Packages.pymc
- python313Packages.pymc.dist
- python313Packages.pytensor
- python313Packages.pytensor.dist
- python314Packages.arviz
- python314Packages.arviz-base
- python314Packages.arviz-base.dist
- python314Packages.arviz-plots
- python314Packages.arviz-plots.dist
- python314Packages.arviz-stats
- python314Packages.arviz-stats.dist
- python314Packages.arviz.dist
- python314Packages.corner
- python314Packages.corner.dist

---

Error logs: `x86_64-linux`

python313Packages.bambi
<pre>adding &#x27;bambi/terms/utils.py&#x27;
adding &#x27;bambi-0.17.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;bambi-0.17.2.dist-info/METADATA&#x27;
adding &#x27;bambi-0.17.2.dist-info/WHEEL&#x27;
adding &#x27;bambi-0.17.2.dist-info/top_level.txt&#x27;
adding &#x27;bambi-0.17.2.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built bambi-0.17.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/bambi-0.17.2...OK
Repacking wheel as ./bambi-0.17.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for bambi-0.17.2-py3-none-any.whl
  - arviz-plots&lt;1,&gt;=0.8.0 not satisfied by version 1.1.0
  - pymc&lt;6,&gt;=5.27.0 not satisfied by version 6.0.0</pre>
