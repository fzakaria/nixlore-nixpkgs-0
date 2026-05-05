From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hishel: 1.1.8 -> 1.1.10
Date: Tue, 05 May 2026 23:48:43 +0000
Message-ID: <495439.c4384027399@nixpkgs.nixlore.dev>
In-Reply-To: <495439@nixpkgs.nixlore.dev>
References: <495439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495439#issuecomment-4384027399
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 495439`
Commit: `efc1208270723cd1c08d9334cb4167d58fe5a91d`

---
### `x86_64-linux`

  :x: 6 packages failed to build:

- pdm
- pdm.dist
- python313Packages.githubkit
- python313Packages.githubkit.dist
- python314Packages.githubkit
- python314Packages.githubkit.dist

  :white_check_mark: 6 packages built:

- python313Packages.hishel
- python313Packages.hishel.dist
- python314Packages.hishel
- python314Packages.hishel.dist
- spoolman
- spoolman.dist

---

Error logs: `x86_64-linux`

pdm
<pre> - Adding src/pdm/resolver/python.py -&gt; pdm/resolver/python.py
 - Adding src/pdm/resolver/reporters.py -&gt; pdm/resolver/reporters.py
 - Adding src/pdm/resolver/resolvelib.py -&gt; pdm/resolver/resolvelib.py
 - Adding src/pdm/resolver/uv.py -&gt; pdm/resolver/uv.py
 - Adding src/pdm/signals.py -&gt; pdm/signals.py
 - Adding src/pdm/termui.py -&gt; pdm/termui.py
 - Adding src/pdm/utils.py -&gt; pdm/utils.py
 - Adding pdm-2.26.6.dist-info/RECORD -&gt; pdm-2.26.6.dist-info/RECORD
Successfully built pdm-2.26.6-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/pdm-2.26.6...OK
Repacking wheel as ./pdm-2.26.6-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pdm-2.26.6-py3-none-any.whl
  - installer&lt;0.8,&gt;=0.7 not satisfied by version 1.0.0</pre>

python313Packages.githubkit
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/4kmg1xacybiinhbwlv2ygd3wsk40c27r-source
source root is source
setting SOURCE_DATE_EPOCH to timestamp 315619200 of file &quot;source/uv.lock&quot;
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...

ERROR Missing dependencies:
	uv_build&lt;0.10.0,&gt;=0.8.3</pre>
