From: "pbsbot" <pbsbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.textual-image: 0.13.2 -> 0.14.1
Date: Wed, 07 Oct 2026 19:49:17 +0000
Message-ID: <570272.c6045598501@nixpkgs.nixlore.dev>
In-Reply-To: <570272@nixpkgs.nixlore.dev>
References: <570272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570272#issuecomment-6045598501
X-GitHub-Login: pbsbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 570272`
Commit: `e1ec30da90e99733616075ae59f87f8d7232942f`

---
### `x86_64-linux`

  ❌ 3 packages failed to build:

- jiratui
- python314Packages.sendspin
- python313Packages.sendspin

  ✅ 4 packages built:

- python314Packages.textual-image
- python313Packages.textual-image
- rclip
- oterm

---

Error logs: `x86_64-linux`

jiratui
<pre>no configure script, doing nothing
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built jiratui-1.12.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/jiratui-1.12.0...OK
Repacking wheel as ./jiratui-1.12.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for jiratui-1.12.0-py3-none-any.whl
  - textual-image&lt;0.14.0,&gt;=0.13.2 not satisfied by version 0.14.1</pre>

python314Packages.sendspin
<pre>adding &#x27;sendspin/tui/app.py&#x27;
adding &#x27;sendspin/tui/artwork.py&#x27;
adding &#x27;sendspin/tui/keyboard.py&#x27;
adding &#x27;sendspin/tui/ui.py&#x27;
adding &#x27;sendspin/tui/visualizer.py&#x27;
adding &#x27;sendspin-7.5.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;sendspin-7.5.0.dist-info/METADATA&#x27;
adding &#x27;sendspin-7.5.0.dist-info/WHEEL&#x27;
adding &#x27;sendspin-7.5.0.dist-info/entry_points.txt&#x27;
adding &#x27;sendspin-7.5.0.dist-info/top_level.txt&#x27;
adding &#x27;sendspin-7.5.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built sendspin-7.5.0-cp314-cp314-linux_x86_64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sendspin-7.5.0-cp314-cp314-linux_x86_64.whl
  - aiosendspin~=6.0.1 not satisfied by version 9.1.1</pre>

python313Packages.sendspin
<pre>adding &#x27;sendspin/tui/app.py&#x27;
adding &#x27;sendspin/tui/artwork.py&#x27;
adding &#x27;sendspin/tui/keyboard.py&#x27;
adding &#x27;sendspin/tui/ui.py&#x27;
adding &#x27;sendspin/tui/visualizer.py&#x27;
adding &#x27;sendspin-7.5.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;sendspin-7.5.0.dist-info/METADATA&#x27;
adding &#x27;sendspin-7.5.0.dist-info/WHEEL&#x27;
adding &#x27;sendspin-7.5.0.dist-info/entry_points.txt&#x27;
adding &#x27;sendspin-7.5.0.dist-info/top_level.txt&#x27;
adding &#x27;sendspin-7.5.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built sendspin-7.5.0-cp313-cp313-linux_x86_64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for sendspin-7.5.0-cp313-cp313-linux_x86_64.whl
  - aiosendspin~=6.0.1 not satisfied by version 9.1.1</pre>
