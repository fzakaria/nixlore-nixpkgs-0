From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] asciinema: 2.4.0 -> 3.2.0; asciinema_3 -> asciinema
Date: Thu, 07 May 2026 16:43:28 +0000
Message-ID: <517748.c4399112459@nixpkgs.nixlore.dev>
In-Reply-To: <517748@nixpkgs.nixlore.dev>
References: <517748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517748#issuecomment-4399112459
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 517748`
Commit: [`91e5dc49bfbaff732e55f1b2af12e20f5d9e2966`](https://github.com/NixOS/nixpkgs/commit/91e5dc49bfbaff732e55f1b2af12e20f5d9e2966) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/91e5dc49bfbaff732e55f1b2af12e20f5d9e2966..pull/517748/head))
Merge: [`590c73d05ac21e9fa9feec421f008912e725be85`](https://github.com/NixOS/nixpkgs/commit/590c73d05ac21e9fa9feec421f008912e725be85)

Logs: https://github.com/phanirithvij/nixpkgs-review-gha/actions/runs/25508671212

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- asciinema-automation
- asciinema-automation.dist

  :white_check_mark: 1 package built:

- svg-term

---

Error logs: `x86_64-linux`

asciinema-automation
<pre>adding &#x27;asciinema_automation/__main__.py&#x27;
adding &#x27;asciinema_automation/cli.py&#x27;
adding &#x27;asciinema_automation/instruction.py&#x27;
adding &#x27;asciinema_automation/parse.py&#x27;
adding &#x27;asciinema_automation/script.py&#x27;
adding &#x27;asciinema_automation-0.2.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;asciinema_automation-0.2.2.dist-info/METADATA&#x27;
adding &#x27;asciinema_automation-0.2.2.dist-info/WHEEL&#x27;
adding &#x27;asciinema_automation-0.2.2.dist-info/entry_points.txt&#x27;
adding &#x27;asciinema_automation-0.2.2.dist-info/top_level.txt&#x27;
adding &#x27;asciinema_automation-0.2.2.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built asciinema_automation-0.2.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for asciinema_automation-0.2.2-py3-none-any.whl
  - asciinema not installed</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- asciinema-automation
- asciinema-automation.dist

  :white_check_mark: 1 package built:

- svg-term

---

Error logs: `aarch64-linux`

asciinema-automation
<pre>adding &#x27;asciinema_automation/__main__.py&#x27;
adding &#x27;asciinema_automation/cli.py&#x27;
adding &#x27;asciinema_automation/instruction.py&#x27;
adding &#x27;asciinema_automation/parse.py&#x27;
adding &#x27;asciinema_automation/script.py&#x27;
adding &#x27;asciinema_automation-0.2.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;asciinema_automation-0.2.2.dist-info/METADATA&#x27;
adding &#x27;asciinema_automation-0.2.2.dist-info/WHEEL&#x27;
adding &#x27;asciinema_automation-0.2.2.dist-info/entry_points.txt&#x27;
adding &#x27;asciinema_automation-0.2.2.dist-info/top_level.txt&#x27;
adding &#x27;asciinema_automation-0.2.2.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built asciinema_automation-0.2.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for asciinema_automation-0.2.2-py3-none-any.whl
  - asciinema not installed</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- asciinema-automation
- asciinema-automation.dist

  :white_check_mark: 1 package built:

- svg-term

---

Error logs: `x86_64-darwin`

asciinema-automation
<pre>adding &#x27;asciinema_automation/__main__.py&#x27;
adding &#x27;asciinema_automation/cli.py&#x27;
adding &#x27;asciinema_automation/instruction.py&#x27;
adding &#x27;asciinema_automation/parse.py&#x27;
adding &#x27;asciinema_automation/script.py&#x27;
adding &#x27;asciinema_automation-0.2.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;asciinema_automation-0.2.2.dist-info/METADATA&#x27;
adding &#x27;asciinema_automation-0.2.2.dist-info/WHEEL&#x27;
adding &#x27;asciinema_automation-0.2.2.dist-info/entry_points.txt&#x27;
adding &#x27;asciinema_automation-0.2.2.dist-info/top_level.txt&#x27;
adding &#x27;asciinema_automation-0.2.2.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-x86_64/wheel
Successfully built asciinema_automation-0.2.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for asciinema_automation-0.2.2-py3-none-any.whl
  - asciinema not installed</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- asciinema-automation
- asciinema-automation.dist

  :white_check_mark: 1 package built:

- svg-term

---

Error logs: `aarch64-darwin`

asciinema-automation
<pre>adding &#x27;asciinema_automation/__main__.py&#x27;
adding &#x27;asciinema_automation/cli.py&#x27;
adding &#x27;asciinema_automation/instruction.py&#x27;
adding &#x27;asciinema_automation/parse.py&#x27;
adding &#x27;asciinema_automation/script.py&#x27;
adding &#x27;asciinema_automation-0.2.2.dist-info/licenses/LICENSE&#x27;
adding &#x27;asciinema_automation-0.2.2.dist-info/METADATA&#x27;
adding &#x27;asciinema_automation-0.2.2.dist-info/WHEEL&#x27;
adding &#x27;asciinema_automation-0.2.2.dist-info/entry_points.txt&#x27;
adding &#x27;asciinema_automation-0.2.2.dist-info/top_level.txt&#x27;
adding &#x27;asciinema_automation-0.2.2.dist-info/RECORD&#x27;
removing build/bdist.macosx-14.0-arm64/wheel
Successfully built asciinema_automation-0.2.2-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for asciinema_automation-0.2.2-py3-none-any.whl
  - asciinema not installed</pre>
