From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.whenever: 0.10.5 -> 0.11.0
Date: Wed, 04 Nov 2026 16:05:20 +0000
Message-ID: <582922.c6635511600@nixpkgs.nixlore.dev>
In-Reply-To: <582922@nixpkgs.nixlore.dev>
References: <582922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582922#issuecomment-6635511600
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 582922`
Commit: `28f5c25c84f5b41698ab0df02a84a85d5441873f`

---
### `x86_64-linux`

  ❌ 5 packages failed to build:

- python314Packages.osxphotos
- python313Packages.osxphotos
- python314Packages.prefect
- prefect
- python313Packages.prefect

  ✅ 4 packages built:

- python313Packages.whenever
- python314Packages.whenever
- python313Packages.pyzotero
- python314Packages.pyzotero

---

python314Packages.osxphotos
<pre>adding &#x27;tests/plugins/__init__.py&#x27;
adding &#x27;tests/plugins/env_vars.py&#x27;
adding &#x27;osxphotos-0.76.1.dist-info/METADATA&#x27;
adding &#x27;osxphotos-0.76.1.dist-info/WHEEL&#x27;
adding &#x27;osxphotos-0.76.1.dist-info/entry_points.txt&#x27;
adding &#x27;osxphotos-0.76.1.dist-info/top_level.txt&#x27;
adding &#x27;osxphotos-0.76.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built osxphotos-0.76.1-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/osxphotos-0.76.1...OK
Repacking wheel as ./osxphotos-0.76.1-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for osxphotos-0.76.1-py3-none-any.whl
  - wrapt&lt;2.0.0,&gt;=1.14.1 not satisfied by version 2.2.2</pre>

python314Packages.prefect
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
[ERROR   ] versioningit: NotVCSError: /build/source is not in a Git repository
Successfully built prefect-3.9.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/prefect-3.9.0...OK
Repacking wheel as ./prefect-3.9.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for prefect-3.9.0-py3-none-any.whl
  - whenever&lt;0.11.0,&gt;=0.10.5 not satisfied by version 0.11.0</pre>
