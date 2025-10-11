From: "Sigmanificient" <Sigmanificient@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python313Packages.python-owasp-zap-v2-4: fix build
Date: Sat, 11 Oct 2025 23:39:23 +0000
Message-ID: <451164.c3393737837@nixpkgs.nixlore.dev>
In-Reply-To: <451164@nixpkgs.nixlore.dev>
References: <451164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451164#issuecomment-3393737837
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 451164`
Commit: [`1272cb6b2883fd3b3b82d5b3100d1a5fd6f46f65`](https://github.com/NixOS/nixpkgs/commit/1272cb6b2883fd3b3b82d5b3100d1a5fd6f46f65) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1272cb6b2883fd3b3b82d5b3100d1a5fd6f46f65..pull/451164/head))
Merge: [`91d825dba7bb0bfd2ab655e1bc85beb3e963f47b`](https://github.com/NixOS/nixpkgs/commit/91d825dba7bb0bfd2ab655e1bc85beb3e963f47b)

Logs: https://github.com/Sigmanificient/nixpkgs-review-gha/actions/runs/18436029221

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- faraday-agent-dispatcher
- faraday-agent-dispatcher.dist

  :white_check_mark: 4 packages built:

- python312Packages.python-owasp-zap-v2-4
- python312Packages.python-owasp-zap-v2-4.dist
- python313Packages.python-owasp-zap-v2-4
- python313Packages.python-owasp-zap-v2-4.dist

---

Error logs: `x86_64-linux`

faraday-agent-dispatcher
<pre>adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/licenses/AUTHORS.rst&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/licenses/COPYING&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/METADATA&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/WHEEL&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/entry_points.txt&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/top_level.txt&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built faraday_agent_dispatcher-3.4.2-py2.py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/faraday_agent_dispatcher-3.4.2...OK
Repacking wheel as ./faraday_agent_dispatcher-3.4.2-py2.py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for faraday_agent_dispatcher-3.4.2-py2.py3-none-any.whl
  - python-owasp-zap-v2-4 not installed</pre>

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- faraday-agent-dispatcher
- faraday-agent-dispatcher.dist

  :white_check_mark: 4 packages built:

- python312Packages.python-owasp-zap-v2-4
- python312Packages.python-owasp-zap-v2-4.dist
- python313Packages.python-owasp-zap-v2-4
- python313Packages.python-owasp-zap-v2-4.dist

---

Error logs: `aarch64-linux`

faraday-agent-dispatcher
<pre>adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/licenses/AUTHORS.rst&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/licenses/COPYING&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/METADATA&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/WHEEL&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/entry_points.txt&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/top_level.txt&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/RECORD&#x27;
removing build/bdist.linux-aarch64/wheel
Successfully built faraday_agent_dispatcher-3.4.2-py2.py3-none-any.whl
Finished creating a wheel...
/build/source/dist /build/source
Unpacking to: unpacked/faraday_agent_dispatcher-3.4.2...OK
Repacking wheel as ./faraday_agent_dispatcher-3.4.2-py2.py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for faraday_agent_dispatcher-3.4.2-py2.py3-none-any.whl
  - python-owasp-zap-v2-4 not installed</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- faraday-agent-dispatcher
- faraday-agent-dispatcher.dist

  :white_check_mark: 4 packages built:

- python312Packages.python-owasp-zap-v2-4
- python312Packages.python-owasp-zap-v2-4.dist
- python313Packages.python-owasp-zap-v2-4
- python313Packages.python-owasp-zap-v2-4.dist

---

Error logs: `x86_64-darwin`

faraday-agent-dispatcher
<pre>adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/licenses/AUTHORS.rst&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/licenses/COPYING&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/METADATA&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/WHEEL&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/entry_points.txt&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/top_level.txt&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/RECORD&#x27;
removing build/bdist.macosx-11.3-x86_64/wheel
Successfully built faraday_agent_dispatcher-3.4.2-py2.py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-38212-106729998/source/dist /nix/build/nix-38212-106729998/source
Unpacking to: unpacked/faraday_agent_dispatcher-3.4.2...OK
Repacking wheel as ./faraday_agent_dispatcher-3.4.2-py2.py3-none-any.whl...OK
/nix/build/nix-38212-106729998/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for faraday_agent_dispatcher-3.4.2-py2.py3-none-any.whl
  - python-owasp-zap-v2-4 not installed</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 2 packages failed to build:

- faraday-agent-dispatcher
- faraday-agent-dispatcher.dist

  :white_check_mark: 4 packages built:

- python312Packages.python-owasp-zap-v2-4
- python312Packages.python-owasp-zap-v2-4.dist
- python313Packages.python-owasp-zap-v2-4
- python313Packages.python-owasp-zap-v2-4.dist

---

Error logs: `aarch64-darwin`

faraday-agent-dispatcher
<pre>adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/licenses/AUTHORS.rst&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/licenses/COPYING&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/METADATA&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/WHEEL&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/entry_points.txt&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/top_level.txt&#x27;
adding &#x27;faraday_agent_dispatcher-3.4.2.dist-info/RECORD&#x27;
removing build/bdist.macosx-11.3-arm64/wheel
Successfully built faraday_agent_dispatcher-3.4.2-py2.py3-none-any.whl
Finished creating a wheel...
/nix/build/nix-25845-1526417666/source/dist /nix/build/nix-25845-1526417666/source
Unpacking to: unpacked/faraday_agent_dispatcher-3.4.2...OK
Repacking wheel as ./faraday_agent_dispatcher-3.4.2-py2.py3-none-any.whl...OK
/nix/build/nix-25845-1526417666/source
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for faraday_agent_dispatcher-3.4.2-py2.py3-none-any.whl
  - python-owasp-zap-v2-4 not installed</pre>
