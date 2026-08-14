From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] python3Packages.whenever: 0.10.4 -> 0.10.5
Date: Fri, 14 Aug 2026 14:44:56 +0000
Message-ID: <552658.c5294635709@nixpkgs.nixlore.dev>
In-Reply-To: <552658@nixpkgs.nixlore.dev>
References: <552658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552658#issuecomment-5294635709
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 552658`
Commit: `2d6708a1fb66613e3da2ee2a9519125c06635396`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.osxphotos
- python314Packages.osxphotos

  :white_check_mark: 5 packages built:

- prefect (python313Packages.prefect)
- python313Packages.pyzotero
- python313Packages.whenever
- python314Packages.pyzotero
- python314Packages.whenever

---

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
  - whenever&lt;0.9.0,&gt;=0.8.3 not satisfied by version 0.10.5</pre>
