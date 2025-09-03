From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.cflib: unbreak, relax build dep
Date: Wed, 03 Sep 2025 15:11:03 +0000
Message-ID: <439883.c3249668793@nixpkgs.nixlore.dev>
In-Reply-To: <439883@nixpkgs.nixlore.dev>
References: <439883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439883#issuecomment-3249668793
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 439883 --extra-nixpkgs-config '{  }'`
Commit: `2853952480dc2dfd745de4fef8896a0704f53791`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- cfclient
- cfclient.dist

  :white_check_mark: 4 packages built:

- python312Packages.cflib
- python312Packages.cflib.dist
- python313Packages.cflib
- python313Packages.cflib.dist

---

Error logs: `x86_64-linux`

cfclient
<pre>adding &#x27;cfzmq/__init__.py&#x27;
adding &#x27;cfzmq/__main__.py&#x27;
adding &#x27;cfclient-2025.2.dist-info/METADATA&#x27;
adding &#x27;cfclient-2025.2.dist-info/WHEEL&#x27;
adding &#x27;cfclient-2025.2.dist-info/entry_points.txt&#x27;
adding &#x27;cfclient-2025.2.dist-info/top_level.txt&#x27;
adding &#x27;cfclient-2025.2.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built cfclient-2025.2-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/cfclient-2025.2...OK
Repacking wheel as ./cfclient-2025.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cfclient-2025.2-py3-none-any.whl
  - pyzmq~=26.0 not satisfied by version 27.0.1</pre>
