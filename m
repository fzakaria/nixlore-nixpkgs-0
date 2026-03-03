From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3.pkgs.pyrate-limiter: 3.9.0 -> 4.0.2
Date: Tue, 03 Mar 2026 21:36:47 +0000
Message-ID: <488256.c3993686479@nixpkgs.nixlore.dev>
In-Reply-To: <488256@nixpkgs.nixlore.dev>
References: <488256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488256#issuecomment-3993686479
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 488256`
Commit: `4b167ae1fd06a0aeb9596261aa76b783e37c0f96`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.beets-audible
- python313Packages.beets-audible.dist

  :white_check_mark: 46 packages built:

- beets (python313Packages.beets)
- beets-minimal (python313Packages.beets-minimal)
- beets-minimal.dist (python313Packages.beets-minimal.dist)
- beets.dist (python313Packages.beets.dist)
- cgt-calc
- cgt-calc.dist
- fava-investor (python313Packages.fava-investor)
- fava-investor.dist (python313Packages.fava-investor.dist)
- lutris
- lutris-free
- lutris-unwrapped
- python313Packages.beetcamp
- python313Packages.beetcamp.dist
- python313Packages.beets-alternatives
- python313Packages.beets-alternatives.dist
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
- python313Packages.yfinance
- python313Packages.yfinance.dist
- python314Packages.fava-investor
- python314Packages.fava-investor.dist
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
- python314Packages.yfinance
- python314Packages.yfinance.dist
- redlist
- redlist.dist
- supergee
- tests.home-assistant-component-tests.playstation_network
- tests.home-assistant-component-tests.roborock

---

Error logs: `x86_64-linux`

python313Packages.beets-audible
<pre>Running phase: updateAutotoolsGnuConfigScriptsPhase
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

Traceback (most recent call last):
  File &quot;/nix/store/r4285bvfn3pdjrz2qv1s3yir5rjb3fmi-python3.13-pyproject-hooks-1.2.0/lib/python3.13/site-packages/pyproject_hooks/_impl.py&quot;, line 402, in _call_hook
    raise BackendUnavailable(
    ...&lt;4 lines&gt;...
    )
pyproject_hooks._impl.BackendUnavailable: Cannot import &#x27;uv_build&#x27;

ERROR Backend &#x27;uv_build&#x27; is not available.</pre>
