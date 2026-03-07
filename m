From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] charls: 2.4.2 -> 2.4.3
Date: Sat, 07 Mar 2026 10:04:09 +0000
Message-ID: <496357.c4016154171@nixpkgs.nixlore.dev>
In-Reply-To: <496357@nixpkgs.nixlore.dev>
References: <496357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496357#issuecomment-4016154171
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 496357`
Commit: `bdd52ca582637a7bd85f8c589d27c7f8b9a76697`

---
### `aarch64-darwin`

  :fast_forward: 4 packages marked as broken and skipped:

- python313Packages.highdicom
- python313Packages.highdicom.dist
- python314Packages.highdicom
- python314Packages.highdicom.dist

  :x: 4 packages failed to build:

- python313Packages.nexusformat
- python313Packages.nexusformat.dist
- python314Packages.nexusformat
- python314Packages.nexusformat.dist

  :white_check_mark: 26 packages built:

- charls
- copyparty
- copyparty-full-buggy
- copyparty-full-buggy.dist
- copyparty-most
- copyparty-most.dist
- copyparty.dist
- nixpkgs-manual
- python313Packages.fabio
- python313Packages.fabio.dist
- python313Packages.hdf5plugin
- python313Packages.hdf5plugin.dist
- python313Packages.pillow-jpls
- python313Packages.pillow-jpls.dist
- python313Packages.pyjpegls
- python313Packages.pyjpegls.dist
- python314Packages.fabio
- python314Packages.fabio.dist
- python314Packages.hdf5plugin
- python314Packages.hdf5plugin.dist
- python314Packages.pillow-jpls
- python314Packages.pillow-jpls.dist
- python314Packages.pyjpegls
- python314Packages.pyjpegls.dist
- silx
- silx.dist

---

Error logs: `aarch64-darwin`

python313Packages.nexusformat
<pre>adding &#x27;nexusformat/scripts/nxduplicate.py&#x27;
adding &#x27;nexusformat/scripts/nxinspect.py&#x27;
adding &#x27;nexusformat/scripts/nxstack.py&#x27;
adding &#x27;nexusformat-2.0.0.dist-info/licenses/COPYING&#x27;
adding &#x27;nexusformat-2.0.0.dist-info/METADATA&#x27;
adding &#x27;nexusformat-2.0.0.dist-info/WHEEL&#x27;
adding &#x27;nexusformat-2.0.0.dist-info/entry_points.txt&#x27;
adding &#x27;nexusformat-2.0.0.dist-info/pbr.json&#x27;
adding &#x27;nexusformat-2.0.0.dist-info/top_level.txt&#x27;
adding &#x27;nexusformat-2.0.0.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built nexusformat-2.0.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for nexusformat-2.0.0-py3-none-any.whl
  - colored not installed
  - python-dateutil not installed</pre>
