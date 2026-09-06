From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.griffelib: 2.2.0 -> 2.3.0
Date: Sun, 06 Sep 2026 23:45:14 +0000
Message-ID: <560722.c5563112452@nixpkgs.nixlore.dev>
In-Reply-To: <560722@nixpkgs.nixlore.dev>
References: <560722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560722#issuecomment-5563112452
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 560722`
Commit: `6df5502a2dff006c940f4cfec1a295dc2ebb2e5b`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.openai-agents
- python314Packages.openai-agents

  :white_check_mark: 22 packages built:

- adscan
- ha-mcp
- home-assistant-custom-components.ha_mcp_tools
- lasuite-docs
- mcp-nixos
- music-assistant
- oterm
- pdf-mcp
- python313Packages.fastmcp
- python313Packages.griffecli
- python313Packages.griffelib
- python313Packages.ha-mcp
- python313Packages.pydantic-ai-slim
- python313Packages.pylitterbot
- python314Packages.fastmcp
- python314Packages.fastmcp-slim
- python314Packages.griffecli
- python314Packages.griffelib
- python314Packages.ha-mcp
- python314Packages.pydantic-ai-slim
- python314Packages.pylitterbot
- tests.home-assistant-components.litterrobot

---

python313Packages.openai-agents
<pre>unpacking source archive /nix/store/v6gsl7i69xc7160n1rrvfxw2hwq8wgcx-openai_agents-0.18.1.tar.gz
source root is openai_agents-0.18.1
setting SOURCE_DATE_EPOCH to timestamp 1580601600 of file &quot;openai_agents-0.18.1/uv.lock&quot;
Running phase: patchPhase
Running phase: updateAutotoolsGnuConfigScriptsPhase
Running phase: configurePhase
no configure script, doing nothing
Running phase: buildPhase
Executing pypaBuildPhase
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built openai_agents-0.18.1-py3-none-any.whl
Finished creating a wheel...
Finished executing pypaBuildPhase
Running phase: pythonRuntimeDepsCheckHook
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for openai_agents-0.18.1-py3-none-any.whl
  - websockets not installed</pre>
