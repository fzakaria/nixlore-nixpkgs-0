From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [release-26.05] python3Packages.whenever: 0.10.0 -> 0.10.4
Date: Thu, 13 Aug 2026 17:05:49 +0000
Message-ID: <550544.c5283902676@nixpkgs.nixlore.dev>
In-Reply-To: <550544@nixpkgs.nixlore.dev>
References: <550544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550544#issuecomment-5283902676
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 550544`
Commit: `03b30f1f164500bee89d38049780c817ddc788c1`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python313Packages.osxphotos
- python313Packages.osxphotos.dist
- python314Packages.osxphotos
- python314Packages.osxphotos.dist

  :white_check_mark: 10 packages built:

- prefect (python313Packages.prefect)
- prefect.dist (python313Packages.prefect.dist)
- python313Packages.pyzotero
- python313Packages.pyzotero.dist
- python313Packages.whenever
- python313Packages.whenever.dist
- python314Packages.pyzotero
- python314Packages.pyzotero.dist
- python314Packages.whenever
- python314Packages.whenever.dist

---

Error logs: `x86_64-linux`

python313Packages.osxphotos
<pre>adding &#x27;tests/plugins/env_vars.py&#x27;
adding &#x27;osxphotos-0.75.1.dist-info/METADATA&#x27;
adding &#x27;osxphotos-0.75.1.dist-info/WHEEL&#x27;
adding &#x27;osxphotos-0.75.1.dist-info/entry_points.txt&#x27;
adding &#x27;osxphotos-0.75.1.dist-info/top_level.txt&#x27;
adding &#x27;osxphotos-0.75.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built osxphotos-0.75.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/osxphotos-0.75.1...OK
Repacking wheel as ./osxphotos-0.75.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for osxphotos-0.75.1-py3-none-any.whl
  - psutil not installed
  - whenever&lt;0.9.0,&gt;=0.8.3 not satisfied by version 0.10.4</pre>
