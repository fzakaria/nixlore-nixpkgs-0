From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.visions: 0.8.1 -> 0.8.2
Date: Wed, 15 Jul 2026 23:07:15 +0000
Message-ID: <526434.c4986132016@nixpkgs.nixlore.dev>
In-Reply-To: <526434@nixpkgs.nixlore.dev>
References: <526434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526434#issuecomment-4986132016
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 526434`
Commit: `15c26c48517a05065163bf55d5d6513154febfb6`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- python313Packages.ydata-profiling

  :white_check_mark: 2 packages built:

- python313Packages.visions
- python314Packages.visions

---
### `aarch64-linux`

  :x: 1 package failed to build:

- python313Packages.ydata-profiling

  :white_check_mark: 2 packages built:

- python313Packages.visions
- python314Packages.visions

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- python313Packages.ydata-profiling

  :white_check_mark: 2 packages built:

- python313Packages.visions
- python314Packages.visions

---

python313Packages.ydata-profiling
<pre>adding &#x27;ydata_profiling-4.18.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;ydata_profiling-4.18.1.dist-info/METADATA&#x27;
adding &#x27;ydata_profiling-4.18.1.dist-info/WHEEL&#x27;
adding &#x27;ydata_profiling-4.18.1.dist-info/entry_points.txt&#x27;
adding &#x27;ydata_profiling-4.18.1.dist-info/top_level.txt&#x27;
adding &#x27;ydata_profiling-4.18.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built ydata_profiling-4.18.1-py2.py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/ydata_profiling-4.18.1...OK
Repacking wheel as ./ydata_profiling-4.18.1-py2.py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for ydata_profiling-4.18.1-py2.py3-none-any.whl
  - pandas!=1.4.0,&lt;3.0,&gt;1.5 not satisfied by version 3.0.4
  - visions&lt;0.8.2,&gt;=0.7.5 not satisfied by version 0.8.2</pre>

---

python313Packages.ydata-profiling
<pre>adding &#x27;ydata_profiling-4.18.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;ydata_profiling-4.18.1.dist-info/METADATA&#x27;
adding &#x27;ydata_profiling-4.18.1.dist-info/WHEEL&#x27;
adding &#x27;ydata_profiling-4.18.1.dist-info/entry_points.txt&#x27;
adding &#x27;ydata_profiling-4.18.1.dist-info/top_level.txt&#x27;
adding &#x27;ydata_profiling-4.18.1.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built ydata_profiling-4.18.1-py2.py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/ydata_profiling-4.18.1...OK
Repacking wheel as ./ydata_profiling-4.18.1-py2.py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;pythonRuntimeDepsCheckHook&quot;}
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for ydata_profiling-4.18.1-py2.py3-none-any.whl
  - pandas!=1.4.0,&lt;3.0,&gt;1.5 not satisfied by version 3.0.4
  - visions&lt;0.8.2,&gt;=0.7.5 not satisfied by version 0.8.2</pre>
