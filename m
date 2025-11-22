From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.14.5 -> 0.14.6
Date: Sat, 22 Nov 2025 22:01:58 +0000
Message-ID: <464103.c3567082050@nixpkgs.nixlore.dev>
In-Reply-To: <464103@nixpkgs.nixlore.dev>
References: <464103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464103#issuecomment-3567082050
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 464103`
Commit: `adeed7a2971f54262ce8a002e12fe275b828c7f1`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- python312Packages.spyder
- python312Packages.spyder.dist
- python313Packages.spyder
- python313Packages.spyder.dist
- spyder
- spyder.dist

  :x: 14 packages failed to build:

- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- rembg
- rembg.dist

  :white_check_mark: 1 test built:

- nixosTests.simple

  :white_check_mark: 150 packages built:

- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- freecad
- home-assistant-component-tests.mcp
- home-assistant-component-tests.mcp_server
- litellm
- litellm.dist
- luarocks-packages-updater
- luarocks-packages-updater.dist
- maigret
- maigret.dist
- marimo (python313Packages.marimo)
- marimo.dist (python313Packages.marimo.dist)
- mcp-nixos
- mcp-nixos.dist
- mcp-proxy
- mcp-proxy.dist
- nbqa
- nbqa.dist
- nixpkgs-openjdk-updater
- nixpkgs-openjdk-updater.dist
- open-webui
- open-webui.dist
- openapi-python-client
- openapi-python-client.dist
- oterm
- oterm.dist
- powerview
- powerview.dist
- pyhanko-cli
- pyhanko-cli.dist
- python312Packages.clarifai
- python312Packages.clarifai.dist
- python312Packages.compliance-trestle
- python312Packages.compliance-trestle.dist
- python312Packages.datamodel-code-generator
- python312Packages.datamodel-code-generator.dist
- python312Packages.django-mcp-server
- python312Packages.django-mcp-server.dist
- python312Packages.entsoe-apy
- python312Packages.entsoe-apy.dist
- python312Packages.fastapi-mcp
- python312Packages.fastapi-mcp.dist
- python312Packages.fastmcp
- python312Packages.fastmcp.dist
- python312Packages.ifcopenshell
- python312Packages.marimo
- python312Packages.marimo.dist
- python312Packages.mcp
- python312Packages.mcp.dist
- python312Packages.mcpadapt
- python312Packages.mcpadapt.dist
- python312Packages.mypy-boto3-builder
- python312Packages.mypy-boto3-builder.dist
- python312Packages.nixpkgs-plugin-update
- python312Packages.nixpkgs-plugin-update.dist
- python312Packages.openai-agents
- python312Packages.openai-agents.dist
- python312Packages.pyhanko
- python312Packages.pyhanko.dist
- python312Packages.pytest-examples
- python312Packages.pytest-examples.dist
- python312Packages.pytest-ruff
- python312Packages.pytest-ruff.dist
- python312Packages.python-lsp-ruff
- python312Packages.python-lsp-ruff.dist
- python312Packages.reflex
- python312Packages.reflex-chakra
- python312Packages.reflex-chakra.dist
- python312Packages.reflex.dist
- python312Packages.ruff
- python312Packages.ruff.dist
- python312Packages.semgrep
- python312Packages.semgrep.dist
- python312Packages.whispers
- python312Packages.whispers.dist
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- python312Packages.xsdata
- python312Packages.xsdata-pydantic
- python312Packages.xsdata-pydantic.dist
- python312Packages.xsdata.dist
- python313Packages.clarifai
- python313Packages.clarifai.dist
- python313Packages.compliance-trestle
- python313Packages.compliance-trestle.dist
- python313Packages.datamodel-code-generator
- python313Packages.datamodel-code-generator.dist
- python313Packages.django-mcp-server
- python313Packages.django-mcp-server.dist
- python313Packages.entsoe-apy
- python313Packages.entsoe-apy.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.ifcopenshell
- python313Packages.mcp
- python313Packages.mcp.dist
- python313Packages.mcpadapt
- python313Packages.mcpadapt.dist
- python313Packages.mypy-boto3-builder
- python313Packages.mypy-boto3-builder.dist
- python313Packages.nixpkgs-plugin-update
- python313Packages.nixpkgs-plugin-update.dist
- python313Packages.openai-agents
- python313Packages.openai-agents.dist
- python313Packages.pyhanko
- python313Packages.pyhanko.dist
- python313Packages.pytest-examples
- python313Packages.pytest-examples.dist
- python313Packages.pytest-ruff
- python313Packages.pytest-ruff.dist
- python313Packages.python-lsp-ruff
- python313Packages.python-lsp-ruff.dist
- python313Packages.reflex
- python313Packages.reflex-chakra
- python313Packages.reflex-chakra.dist
- python313Packages.reflex.dist
- python313Packages.ruff
- python313Packages.ruff.dist
- semgrep (python313Packages.semgrep)
- semgrep.dist (python313Packages.semgrep.dist)
- whispers (python313Packages.whispers)
- whispers.dist (python313Packages.whispers.dist)
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist
- python313Packages.xsdata
- python313Packages.xsdata-pydantic
- python313Packages.xsdata-pydantic.dist
- python313Packages.xsdata.dist
- route-detect
- route-detect.dist
- ruff
- swaggerhole
- swaggerhole.dist
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- vimPluginsUpdater
- vscode-extensions.charliermarsh.ruff
- vunnel
- vunnel.dist

---

Error logs: `x86_64-linux`

python312Packages.gradio
<pre>js/chatbot -&gt; dist
js/core -&gt; dist
Creating a wheel...
pypa build flags: --no-isolation --outdir dist/ --wheel
* Getting build dependencies for wheel...
* Building wheel...
Successfully built gradio-5.38.2-py3-none-any.whl
Finished creating a wheel...
deleting: gradio/_frontend_code/lite/examples/transformers_basic/run.py
/build/source/dist /build/source
Unpacking to: unpacked/gradio-5.38.2...OK
Repacking wheel as ./gradio-5.38.2-py3-none-any.whl...OK
/build/source
Finished executing pypaBuildPhase
buildPhase completed in 3 minutes 37 seconds
Running phase: pythonRuntimeDepsCheckHook
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;pythonRuntimeDepsCheckHook&quot; }
Executing pythonRuntimeDepsCheck
Checking runtime dependencies for gradio-5.38.2-py3-none-any.whl
  - pillow&lt;12.0,&gt;=8.0 not satisfied by version 12.0.0</pre>
