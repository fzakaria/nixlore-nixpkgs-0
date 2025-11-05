From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llm-fragments-pypi: 0.1.1 -> 0.1.2
Date: Wed, 05 Nov 2025 17:18:09 +0000
Message-ID: <457485.c3492434977@nixpkgs.nixlore.dev>
In-Reply-To: <457485@nixpkgs.nixlore.dev>
References: <457485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457485#issuecomment-3492434977
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 457485`
Commit: `985fb4ecad48e1fe05d0775e1521819f463fe8b9`

---
### `x86_64-linux`

  :x: 8 packages failed to build:

- python312Packages.llm-anthropic
- python312Packages.llm-anthropic.dist
- python312Packages.llm-ollama
- python312Packages.llm-ollama.dist
- python313Packages.llm-anthropic
- python313Packages.llm-anthropic.dist
- python313Packages.llm-ollama
- python313Packages.llm-ollama.dist

  :white_check_mark: 4 packages built:

- python312Packages.llm-fragments-pypi
- python312Packages.llm-fragments-pypi.dist
- python313Packages.llm-fragments-pypi
- python313Packages.llm-fragments-pypi.dist

---

Error logs: `x86_64-linux`

python312Packages.llm-anthropic
<pre>Copying llm_anthropic.egg-info to build/bdist.linux-x86_64/wheel/./llm_anthropic-0.21.1-py3.12.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/llm_anthropic-0.21.1.dist-info/WHEEL
creating &#x27;/build/source/dist/.tmp-7fvdc7q8/llm_anthropic-0.21.1-py3-none-any.whl&#x27; and adding &#x27;build/bdist.linux-x86_64/wheel&#x27; to it
adding &#x27;llm_anthropic.py&#x27;
adding &#x27;llm_anthropic-0.21.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;llm_anthropic-0.21.1.dist-info/METADATA&#x27;
adding &#x27;llm_anthropic-0.21.1.dist-info/WHEEL&#x27;
adding &#x27;llm_anthropic-0.21.1.dist-info/entry_points.txt&#x27;
adding &#x27;llm_anthropic-0.21.1.dist-info/top_level.txt&#x27;
adding &#x27;llm_anthropic-0.21.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built llm_anthropic-0.21.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for llm_anthropic-0.21.1-py3-none-any.whl
  - anthropic&gt;=0.72.0 not satisfied by version 0.62.0</pre>

python312Packages.llm-ollama
<pre>creating build/bdist.linux-x86_64/wheel/llm_ollama-0.15.1.dist-info/WHEEL
creating &#x27;/build/source/dist/.tmp-jhcwxuqg/llm_ollama-0.15.1-py3-none-any.whl&#x27; and adding &#x27;build/bdist.linux-x86_64/wheel&#x27; to it
adding &#x27;llm_ollama/__init__.py&#x27;
adding &#x27;llm_ollama/auth.py&#x27;
adding &#x27;llm_ollama/cache.py&#x27;
adding &#x27;llm_ollama-0.15.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;llm_ollama-0.15.1.dist-info/METADATA&#x27;
adding &#x27;llm_ollama-0.15.1.dist-info/WHEEL&#x27;
adding &#x27;llm_ollama-0.15.1.dist-info/entry_points.txt&#x27;
adding &#x27;llm_ollama-0.15.1.dist-info/top_level.txt&#x27;
adding &#x27;llm_ollama-0.15.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built llm_ollama-0.15.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for llm_ollama-0.15.1-py3-none-any.whl
  - ollama&gt;=0.6.0 not satisfied by version 0.5.3</pre>

python313Packages.llm-anthropic
<pre>Copying llm_anthropic.egg-info to build/bdist.linux-x86_64/wheel/./llm_anthropic-0.21.1-py3.13.egg-info
running install_scripts
creating build/bdist.linux-x86_64/wheel/llm_anthropic-0.21.1.dist-info/WHEEL
creating &#x27;/build/source/dist/.tmp-jl4nwew0/llm_anthropic-0.21.1-py3-none-any.whl&#x27; and adding &#x27;build/bdist.linux-x86_64/wheel&#x27; to it
adding &#x27;llm_anthropic.py&#x27;
adding &#x27;llm_anthropic-0.21.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;llm_anthropic-0.21.1.dist-info/METADATA&#x27;
adding &#x27;llm_anthropic-0.21.1.dist-info/WHEEL&#x27;
adding &#x27;llm_anthropic-0.21.1.dist-info/entry_points.txt&#x27;
adding &#x27;llm_anthropic-0.21.1.dist-info/top_level.txt&#x27;
adding &#x27;llm_anthropic-0.21.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built llm_anthropic-0.21.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for llm_anthropic-0.21.1-py3-none-any.whl
  - anthropic&gt;=0.72.0 not satisfied by version 0.62.0</pre>

python313Packages.llm-ollama
<pre>creating build/bdist.linux-x86_64/wheel/llm_ollama-0.15.1.dist-info/WHEEL
creating &#x27;/build/source/dist/.tmp-vuxr0tqn/llm_ollama-0.15.1-py3-none-any.whl&#x27; and adding &#x27;build/bdist.linux-x86_64/wheel&#x27; to it
adding &#x27;llm_ollama/__init__.py&#x27;
adding &#x27;llm_ollama/auth.py&#x27;
adding &#x27;llm_ollama/cache.py&#x27;
adding &#x27;llm_ollama-0.15.1.dist-info/licenses/LICENSE&#x27;
adding &#x27;llm_ollama-0.15.1.dist-info/METADATA&#x27;
adding &#x27;llm_ollama-0.15.1.dist-info/WHEEL&#x27;
adding &#x27;llm_ollama-0.15.1.dist-info/entry_points.txt&#x27;
adding &#x27;llm_ollama-0.15.1.dist-info/top_level.txt&#x27;
adding &#x27;llm_ollama-0.15.1.dist-info/RECORD&#x27;
removing build/bdist.linux-x86_64/wheel
Successfully built llm_ollama-0.15.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for llm_ollama-0.15.1-py3-none-any.whl
  - ollama&gt;=0.6.0 not satisfied by version 0.5.3</pre>
