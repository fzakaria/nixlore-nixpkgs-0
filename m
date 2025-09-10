From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensordict: 0.9.1 -> 0.10.0
Date: Wed, 10 Sep 2025 14:05:26 +0000
Message-ID: <441191.c3275136274@nixpkgs.nixlore.dev>
In-Reply-To: <441191@nixpkgs.nixlore.dev>
References: <441191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441191#issuecomment-3275136274
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 441191`
Commit: `31ded7c926545cff039e0fc75089b87b9dde2b02`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python312Packages.torchrl
- python312Packages.torchrl.dist

  :white_check_mark: 4 packages built:

- python312Packages.tensordict
- python312Packages.tensordict.dist
- python313Packages.tensordict
- python313Packages.tensordict.dist

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- python312Packages.tensordict
- python312Packages.tensordict.dist
- python313Packages.tensordict
- python313Packages.tensordict.dist

---
### `aarch64-darwin`

  :white_check_mark: 4 packages built:

- python312Packages.tensordict
- python312Packages.tensordict.dist
- python313Packages.tensordict
- python313Packages.tensordict.dist

---

Error logs: `x86_64-linux`

python312Packages.torchrl
<pre>INFO:wheel:adding &#x27;torchrl/trainers/helpers/logger.py&#x27;
INFO:wheel:adding &#x27;torchrl/trainers/helpers/losses.py&#x27;
INFO:wheel:adding &#x27;torchrl/trainers/helpers/models.py&#x27;
INFO:wheel:adding &#x27;torchrl/trainers/helpers/replay_buffer.py&#x27;
INFO:wheel:adding &#x27;torchrl/trainers/helpers/trainers.py&#x27;
INFO:wheel:adding &#x27;torchrl-0.9.2.dist-info/licenses/LICENSE&#x27;
INFO:wheel:adding &#x27;torchrl-0.9.2.dist-info/METADATA&#x27;
INFO:wheel:adding &#x27;torchrl-0.9.2.dist-info/WHEEL&#x27;
INFO:wheel:adding &#x27;torchrl-0.9.2.dist-info/top_level.txt&#x27;
INFO:wheel:adding &#x27;torchrl-0.9.2.dist-info/RECORD&#x27;
INFO:root:removing build/bdist.linux-x86_64/wheel
Successfully built torchrl-0.9.2-cp312-cp312-linux_x86_64.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
buildPhase completed in 1 minutes 27 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for torchrl-0.9.2-cp312-cp312-linux_x86_64.whl
  - tensordict&lt;0.10.0,&gt;=0.9.0 not satisfied by version 0.10.0</pre>
