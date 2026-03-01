From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3.pkgs.pyrate-limiter: 3.9.0 -> 4.0.2
Date: Sun, 01 Mar 2026 21:39:49 +0000
Message-ID: <488256.c3981084157@nixpkgs.nixlore.dev>
In-Reply-To: <488256@nixpkgs.nixlore.dev>
References: <488256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488256#issuecomment-3981084157
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 488256`
Commit: `9e2cb838ae61bc8836e3cea7748c9c823afdc7da`

---
### `x86_64-linux`

  :x: 19 packages failed to build:

- beets (python313Packages.beets)
- beets-minimal (python313Packages.beets-minimal)
- beets-minimal.dist (python313Packages.beets-minimal.dist)
- beets-minimal.doc (python313Packages.beets-minimal.doc)
- beets-minimal.man (python313Packages.beets-minimal.man)
- beets.dist (python313Packages.beets.dist)
- beets.doc (python313Packages.beets.doc)
- beets.man (python313Packages.beets.man)
- cgt-calc
- cgt-calc.dist
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.beets-alternatives
- python313Packages.beets-alternatives.dist
- python313Packages.beets-audible
- python313Packages.beets-audible.dist
- redlist
- redlist.dist
- supergee

  :white_check_mark: 25 packages built:

- lutris
- lutris-free
- lutris-unwrapped
- python313Packages.moddb
- python313Packages.moddb.dist
- python313Packages.psnawp
- python313Packages.psnawp.dist
- python313Packages.pyrate-limiter
- python313Packages.pyrate-limiter.dist
- python313Packages.python-roborock
- python313Packages.python-roborock.dist
- python313Packages.requests-ratelimiter
- python313Packages.requests-ratelimiter.dist
- python314Packages.moddb
- python314Packages.moddb.dist
- python314Packages.psnawp
- python314Packages.psnawp.dist
- python314Packages.pyrate-limiter
- python314Packages.pyrate-limiter.dist
- python314Packages.python-roborock
- python314Packages.python-roborock.dist
- python314Packages.requests-ratelimiter
- python314Packages.requests-ratelimiter.dist
- tests.home-assistant-component-tests.playstation_network
- tests.home-assistant-component-tests.roborock

---
### `x86_64-darwin`

  :x: 18 packages failed to build:

- beets (python313Packages.beets)
- beets-minimal (python313Packages.beets-minimal)
- beets-minimal.dist (python313Packages.beets-minimal.dist)
- beets-minimal.doc (python313Packages.beets-minimal.doc)
- beets-minimal.man (python313Packages.beets-minimal.man)
- beets.dist (python313Packages.beets.dist)
- beets.doc (python313Packages.beets.doc)
- beets.man (python313Packages.beets.man)
- cgt-calc
- cgt-calc.dist
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.beets-alternatives
- python313Packages.beets-alternatives.dist
- python313Packages.beets-audible
- python313Packages.beets-audible.dist
- redlist
- redlist.dist

  :white_check_mark: 20 packages built:

- python313Packages.moddb
- python313Packages.moddb.dist
- python313Packages.psnawp
- python313Packages.psnawp.dist
- python313Packages.pyrate-limiter
- python313Packages.pyrate-limiter.dist
- python313Packages.python-roborock
- python313Packages.python-roborock.dist
- python313Packages.requests-ratelimiter
- python313Packages.requests-ratelimiter.dist
- python314Packages.moddb
- python314Packages.moddb.dist
- python314Packages.psnawp
- python314Packages.psnawp.dist
- python314Packages.pyrate-limiter
- python314Packages.pyrate-limiter.dist
- python314Packages.python-roborock
- python314Packages.python-roborock.dist
- python314Packages.requests-ratelimiter
- python314Packages.requests-ratelimiter.dist

---

Error logs: `x86_64-linux`

cgt-calc
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built cgt_calc-0.0.0-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/cgt_calc-0.0.0...OK
Repacking wheel as ./cgt_calc-0.0.0-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cgt_calc-0.0.0-py3-none-any.whl
  - requests-ratelimiter not installed
  - yfinance&lt;0.3.0,&gt;=0.2.36 not satisfied by version 1.0</pre>

---

Error logs: `x86_64-darwin`

cgt-calc
<pre>Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built cgt_calc-0.0.0-py3-none-any.whl
Finished creating a wheel...
/nix/var/nix/builds/nix-10996-3407939682/source/dist /nix/var/nix/builds/nix-10996-3407939682/source
Unpacking to: unpacked/cgt_calc-0.0.0...OK
Repacking wheel as ./cgt_calc-0.0.0-py3-none-any.whl...OK
/nix/var/nix/builds/nix-10996-3407939682/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for cgt_calc-0.0.0-py3-none-any.whl
  - requests-ratelimiter not installed
  - yfinance&lt;0.3.0,&gt;=0.2.36 not satisfied by version 1.0</pre>
