From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pytensor: 3.0.7 -> 3.1.1
Date: Fri, 03 Jul 2026 17:15:48 +0000
Message-ID: <538146.c4878265593@nixpkgs.nixlore.dev>
In-Reply-To: <538146@nixpkgs.nixlore.dev>
References: <538146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538146#issuecomment-4878265593
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 538146`
Commit: `d64d3004496f70e048e0602f98d407786b794b6b`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- python313Packages.bambi
- python313Packages.nutpie
- python313Packages.pymc

  :white_check_mark: 1 package built:

- python313Packages.pytensor

---
### `aarch64-linux`

  :x: 3 packages failed to build:

- python313Packages.bambi
- python313Packages.nutpie
- python313Packages.pymc

  :white_check_mark: 1 package built:

- python313Packages.pytensor

---

python313Packages.pymc
<pre>adding &#x27;pymc/variational/minibatch_rv.py&#x27;
adding &#x27;pymc/variational/operators.py&#x27;
adding &#x27;pymc/variational/opvi.py&#x27;
adding &#x27;pymc/variational/stein.py&#x27;
adding &#x27;pymc/variational/test_functions.py&#x27;
adding &#x27;pymc/variational/updates.py&#x27;
adding &#x27;pymc-6.0.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;pymc-6.0.0.dist-info/METADATA&#x27;
adding &#x27;pymc-6.0.0.dist-info/WHEEL&#x27;
adding &#x27;pymc-6.0.0.dist-info/top_level.txt&#x27;
adding &#x27;pymc-6.0.0.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built pymc-6.0.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pymc-6.0.0-py3-none-any.whl
  - pytensor&lt;3.1,&gt;=3.0.2 not satisfied by version 3.1.1</pre>

---

python313Packages.pymc
<pre>adding &#x27;pymc/variational/inference.py&#x27;
adding &#x27;pymc/variational/minibatch_rv.py&#x27;
adding &#x27;pymc/variational/operators.py&#x27;
adding &#x27;pymc/variational/opvi.py&#x27;
adding &#x27;pymc/variational/stein.py&#x27;
adding &#x27;pymc/variational/test_functions.py&#x27;
adding &#x27;pymc/variational/updates.py&#x27;
adding &#x27;pymc-6.0.0.dist-info/licenses/LICENSE&#x27;
adding &#x27;pymc-6.0.0.dist-info/METADATA&#x27;
adding &#x27;pymc-6.0.0.dist-info/WHEEL&#x27;
adding &#x27;pymc-6.0.0.dist-info/top_level.txt&#x27;
adding &#x27;pymc-6.0.0.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built pymc-6.0.0-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for pymc-6.0.0-py3-none-any.whl
  - pytensor&lt;3.1,&gt;=3.0.2 not satisfied by version 3.1.1</pre>
