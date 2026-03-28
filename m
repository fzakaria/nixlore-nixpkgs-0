From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] {klayout, python3Packages.klayout, python3Packages.kfactory, python3Packages.gdsfactory}: update
Date: Sat, 28 Mar 2026 13:57:20 +0000
Message-ID: <504362.c4148118655@nixpkgs.nixlore.dev>
In-Reply-To: <504362@nixpkgs.nixlore.dev>
References: <504362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504362#issuecomment-4148118655
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 504362`
Commit: `36b76a15a8760919da4f1f57026b0c0a047f2a31`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.gdsfactory
- python313Packages.gdsfactory.dist
- python313Packages.kfactory
- python313Packages.kfactory.dist

  :white_check_mark: 9 packages built:

- klayout
- lctime
- lctime.dist
- librelane
- librelane.dist
- python313Packages.klayout
- python313Packages.klayout.dist
- python314Packages.klayout
- python314Packages.klayout.dist

---

Error logs: `x86_64-linux`

python313Packages.kfactory
<pre>adding &#x27;kfactory/widgets/interactive.py&#x27;
adding &#x27;kfactory-2.3.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;kfactory-2.3.0.dist-info/METADATA&#x27;
adding &#x27;kfactory-2.3.0.dist-info/WHEEL&#x27;
adding &#x27;kfactory-2.3.0.dist-info/entry_points.txt&#x27;
adding &#x27;kfactory-2.3.0.dist-info/top_level.txt&#x27;
adding &#x27;kfactory-2.3.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built kfactory-2.3.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/kfactory-2.3.0...OK
Repacking wheel as ./kfactory-2.3.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for kfactory-2.3.0-py3-none-any.whl
  - typer&lt;0.22,&gt;=0.21 not satisfied by version 0.24.0</pre>
