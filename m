From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aiostream: 0.7.2 -> 0.8.1
Date: Thu, 05 Nov 2026 13:34:17 +0000
Message-ID: <580943.c6659330009@nixpkgs.nixlore.dev>
In-Reply-To: <580943@nixpkgs.nixlore.dev>
References: <580943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580943#issuecomment-6659330009
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 580943`
Commit: `0635940b8760302f4b4624c4d391b14a05e6f5c5`

---
### `x86_64-linux`

  ❌ 4 packages failed to build:

- python314Packages.vdirsyncer
- vdirsyncer
- python313Packages.vdirsyncer
- khal

  ✅ 2 packages built:

- python314Packages.aiostream
- python313Packages.aiostream

---

python314Packages.vdirsyncer
<pre>adding &#x27;vdirsyncer/storage/memory.py&#x27;
adding &#x27;vdirsyncer/storage/singlefile.py&#x27;
adding &#x27;vdirsyncer/sync/__init__.py&#x27;
adding &#x27;vdirsyncer/sync/exceptions.py&#x27;
adding &#x27;vdirsyncer/sync/status.py&#x27;
adding &#x27;vdirsyncer-0.21.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;vdirsyncer-0.21.0.dist-info/METADATA&#x27;
adding &#x27;vdirsyncer-0.21.0.dist-info/WHEEL&#x27;
adding &#x27;vdirsyncer-0.21.0.dist-info/entry_points.txt&#x27;
adding &#x27;vdirsyncer-0.21.0.dist-info/top_level.txt&#x27;
adding &#x27;vdirsyncer-0.21.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built vdirsyncer-0.21.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for vdirsyncer-0.21.0-py3-none-any.whl
  - aiostream&lt;0.8.0,&gt;=0.4.3 not satisfied by version 0.8.1</pre>
