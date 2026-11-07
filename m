From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.hdf5plugin: unbreak by propagating zfp' through c-blosc2
Date: Sat, 07 Nov 2026 21:16:36 +0000
Message-ID: <584682.c6713123173@nixpkgs.nixlore.dev>
In-Reply-To: <584682@nixpkgs.nixlore.dev>
References: <584682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584682#issuecomment-6713123173
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 584682 --extra-nixpkgs-config '{  }'`
Commit: `dfdbcd251781ea54bd8832ca71bea926fbf373a8`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.nexusformat
- python313Packages.nexusformat.dist
- python314Packages.nexusformat
- python314Packages.nexusformat.dist

  :white_check_mark: 10 packages built:

- python313Packages.fabio
- python313Packages.fabio.dist
- python313Packages.hdf5plugin
- python313Packages.hdf5plugin.dist
- python314Packages.fabio
- python314Packages.fabio.dist
- python314Packages.hdf5plugin
- python314Packages.hdf5plugin.dist
- silx
- silx.dist

---

Error logs: `x86_64-linux`

python313Packages.nexusformat
<pre>adding &#x27;nexusformat/scripts/nxdir.py&#x27;
adding &#x27;nexusformat/scripts/nxduplicate.py&#x27;
adding &#x27;nexusformat/scripts/nxinspect.py&#x27;
adding &#x27;nexusformat/scripts/nxstack.py&#x27;
adding &#x27;nexusformat-2.0.3.dist-info/licenses/COPYING&#x27;
adding &#x27;nexusformat-2.0.3.dist-info/METADATA&#x27;
adding &#x27;nexusformat-2.0.3.dist-info/WHEEL&#x27;
adding &#x27;nexusformat-2.0.3.dist-info/entry_points.txt&#x27;
adding &#x27;nexusformat-2.0.3.dist-info/pbr.json&#x27;
adding &#x27;nexusformat-2.0.3.dist-info/top_level.txt&#x27;
adding &#x27;nexusformat-2.0.3.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built nexusformat-2.0.3-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for nexusformat-2.0.3-py3-none-any.whl
  - chardet not installed</pre>
