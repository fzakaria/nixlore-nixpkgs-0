From: "jopejoe1" <jopejoe1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-rapidjson: 1.21 -> 1.22
Date: Wed, 22 Oct 2025 11:40:49 +0000
Message-ID: <454319.r3365402711@nixpkgs.nixlore.dev>
In-Reply-To: <454319@nixpkgs.nixlore.dev>
References: <454319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454319#pullrequestreview-3365402711
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Build failure of `python313Packages.clarifai` seems unrelated with this updated and more likely something to do with the recent staging-next merge.

## `nixpkgs-review` result for [#454319](https://github.com/NixOS/nixpkgs/pull/454319)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 454319`
Commit: [`e2c4571eefa1d97e71e7f789b435ec79338a6f7d`](https://github.com/NixOS/nixpkgs/commit/e2c4571eefa1d97e71e7f789b435ec79338a6f7d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e2c4571eefa1d97e71e7f789b435ec79338a6f7d..pull/454319/head))
Merge: [`36983bfa816c7c1cc9e0712898288619a5739195`](https://github.com/NixOS/nixpkgs/commit/36983bfa816c7c1cc9e0712898288619a5739195)

Logs: https://github.com/jopejoe1/nixpkgs-review-gha/actions/runs/18713722919

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- python312Packages.clarifai
- python312Packages.clarifai.dist
- python313Packages.clarifai
- python313Packages.clarifai.dist

  :white_check_mark: 14 packages built:

- python312Packages.pyquil
- python312Packages.pyquil.dist
- python312Packages.python-rapidjson
- python312Packages.python-rapidjson.dist
- python312Packages.rpcq
- python312Packages.rpcq.dist
- python312Packages.tritonclient
- python312Packages.tritonclient.dist
- python313Packages.python-rapidjson
- python313Packages.python-rapidjson.dist
- python313Packages.rpcq
- python313Packages.rpcq.dist
- python313Packages.tritonclient
- python313Packages.tritonclient.dist

---

Error logs: `x86_64-linux`

python312Packages.clarifai
<pre>adding &#x27;clarifai/workflows/validate.py&#x27;
adding &#x27;clarifai-11.8.5.dist-info/licenses/LICENSE&#x27;
adding &#x27;clarifai-11.8.5.dist-info/METADATA&#x27;
adding &#x27;clarifai-11.8.5.dist-info/WHEEL&#x27;
adding &#x27;clarifai-11.8.5.dist-info/entry_points.txt&#x27;
adding &#x27;clarifai-11.8.5.dist-info/top_level.txt&#x27;
adding &#x27;clarifai-11.8.5.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built clarifai-11.8.5-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/clarifai-11.8.5...OK
Repacking wheel as ./clarifai-11.8.5-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for clarifai-11.8.5-py3-none-any.whl
  - psutil==7.0.0 not satisfied by version 7.1.0</pre>

---
### `aarch64-linux`

  :x: 4 packages failed to build:

- python312Packages.clarifai
- python312Packages.clarifai.dist
- python313Packages.clarifai
- python313Packages.clarifai.dist

  :white_check_mark: 14 packages built:

- python312Packages.pyquil
- python312Packages.pyquil.dist
- python312Packages.python-rapidjson
- python312Packages.python-rapidjson.dist
- python312Packages.rpcq
- python312Packages.rpcq.dist
- python312Packages.tritonclient
- python312Packages.tritonclient.dist
- python313Packages.python-rapidjson
- python313Packages.python-rapidjson.dist
- python313Packages.rpcq
- python313Packages.rpcq.dist
- python313Packages.tritonclient
- python313Packages.tritonclient.dist

---

Error logs: `aarch64-linux`

python312Packages.clarifai
<pre>adding &#x27;clarifai/workflows/validate.py&#x27;
adding &#x27;clarifai-11.8.5.dist-info/licenses/LICENSE&#x27;
adding &#x27;clarifai-11.8.5.dist-info/METADATA&#x27;
adding &#x27;clarifai-11.8.5.dist-info/WHEEL&#x27;
adding &#x27;clarifai-11.8.5.dist-info/entry_points.txt&#x27;
adding &#x27;clarifai-11.8.5.dist-info/top_level.txt&#x27;
adding &#x27;clarifai-11.8.5.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built clarifai-11.8.5-py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/clarifai-11.8.5...OK
Repacking wheel as ./clarifai-11.8.5-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for clarifai-11.8.5-py3-none-any.whl
  - psutil==7.0.0 not satisfied by version 7.1.0</pre>

---
### `x86_64-darwin` (sandbox = true)

  :white_check_mark: 10 packages built:

- python312Packages.pyquil
- python312Packages.pyquil.dist
- python312Packages.python-rapidjson
- python312Packages.python-rapidjson.dist
- python312Packages.rpcq
- python312Packages.rpcq.dist
- python313Packages.python-rapidjson
- python313Packages.python-rapidjson.dist
- python313Packages.rpcq
- python313Packages.rpcq.dist

---
### `aarch64-darwin` (sandbox = true)

  :white_check_mark: 10 packages built:

- python312Packages.pyquil
- python312Packages.pyquil.dist
- python312Packages.python-rapidjson
- python312Packages.python-rapidjson.dist
- python312Packages.rpcq
- python312Packages.rpcq.dist
- python313Packages.python-rapidjson
- python313Packages.python-rapidjson.dist
- python313Packages.rpcq
- python313Packages.rpcq.dist

Reviewed-by: jopejoe1 <jopejoe1@users.noreply.github.com>
