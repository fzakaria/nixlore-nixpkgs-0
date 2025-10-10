From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruff: 0.13.1 -> 0.14.0
Date: Fri, 10 Oct 2025 00:37:15 +0000
Message-ID: <450098.c3387879962@nixpkgs.nixlore.dev>
In-Reply-To: <450098@nixpkgs.nixlore.dev>
References: <450098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450098#issuecomment-3387879962
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 450098`
Commit: `d812db8727ebc18def56e7cb7322cc6727acdbd8`

---
### `x86_64-linux`

  :fast_forward: 6 packages marked as broken and skipped:

- python312Packages.spyder
- python312Packages.spyder.dist
- python313Packages.spyder
- python313Packages.spyder.dist
- spyder
- spyder.dist

  :x: 10 packages failed to build:

- docling-serve (python313Packages.docling-serve)
- docling-serve.dist (python313Packages.docling-serve.dist)
- nbqa
- nbqa.dist
- python312Packages.docling-mcp
- python312Packages.docling-mcp.dist
- python312Packages.docling-serve
- python312Packages.docling-serve.dist
- python313Packages.docling-mcp
- python313Packages.docling-mcp.dist

  :white_check_mark: 1 test built:

- nixosTests.simple

  :white_check_mark: 133 packages built:

- atopile (python313Packages.atopile)
- atopile.dist (python313Packages.atopile.dist)
- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- freecad
- home-assistant-component-tests.mcp
- home-assistant-component-tests.mcp_server
- litellm
- litellm.dist
- maigret
- maigret.dist
- marimo (python313Packages.marimo)
- marimo.dist (python313Packages.marimo.dist)
- mcp-nixos
- mcp-nixos.dist
- mcp-proxy
- mcp-proxy.dist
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
- python312Packages.clarifai
- python312Packages.clarifai.dist
- python312Packages.compliance-trestle
- python312Packages.compliance-trestle.dist
- python312Packages.datamodel-code-generator
- python312Packages.datamodel-code-generator.dist
- python312Packages.django-mcp-server
- python312Packages.django-mcp-server.dist
- python312Packages.fastapi-mcp
- python312Packages.fastapi-mcp.dist
- python312Packages.fastmcp
- python312Packages.fastmcp.dist
- python312Packages.gradio
- python312Packages.gradio.dist
- python312Packages.ifcopenshell
- python312Packages.marimo
- python312Packages.marimo.dist
- python312Packages.mcp
- python312Packages.mcp.dist
- python312Packages.mcpadapt
- python312Packages.mcpadapt.dist
- python312Packages.mypy-boto3-builder
- python312Packages.mypy-boto3-builder.dist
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
- python312Packages.smolagents
- python312Packages.smolagents.dist
- python312Packages.txtai
- python312Packages.txtai.dist
- python312Packages.xhtml2pdf
- python312Packages.xhtml2pdf.dist
- python312Packages.xsdata
- python312Packages.xsdata.dist
- python313Packages.clarifai
- python313Packages.clarifai.dist
- python313Packages.compliance-trestle
- python313Packages.compliance-trestle.dist
- python313Packages.datamodel-code-generator
- python313Packages.datamodel-code-generator.dist
- python313Packages.django-mcp-server
- python313Packages.django-mcp-server.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.gradio
- python313Packages.gradio.dist
- python313Packages.ifcopenshell
- python313Packages.mcp
- python313Packages.mcp.dist
- python313Packages.mcpadapt
- python313Packages.mcpadapt.dist
- python313Packages.mypy-boto3-builder
- python313Packages.mypy-boto3-builder.dist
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
- python313Packages.smolagents
- python313Packages.smolagents.dist
- python313Packages.txtai
- python313Packages.txtai.dist
- python313Packages.xhtml2pdf
- python313Packages.xhtml2pdf.dist
- python313Packages.xsdata
- python313Packages.xsdata.dist
- rembg
- rembg.dist
- ruff
- tests.devShellTools.nixos
- tests.testers.lycheeLinkCheck.network
- tests.testers.nixosTest-example
- tests.testers.runNixOSTest-example (tests.testers.runNixOSTest-extendNixOS)
- tests.trivial-builders.references
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim
- vscode-extensions.charliermarsh.ruff
- vunnel
- vunnel.dist

---

Error logs: `x86_64-linux`

nbqa
<pre>            f&quot;{expected_path_2}:cell_1:5:8: F401 [*] `nbqa` imported but unused\n&quot;
        )
&gt;       assert &quot;\n&quot;.join(sorted(out.replace(&quot;\r\n&quot;, &quot;\n&quot;).splitlines())) == &quot;\n&quot;.join(
            sorted(expected_out.splitlines())
        )
E       AssertionError: assert &#x27;&#x27; == &#x27;tests/data/n...ed but unused&#x27;
E
E         - tests/data/notebook_for_testing.ipynb:cell_1:1:8: F401 [*] `os` imported but unused
E         - tests/data/notebook_for_testing.ipynb:cell_1:3:8: F401 [*] `glob` imported but unused
E         - tests/data/notebook_for_testing.ipynb:cell_1:5:8: F401 [*] `nbqa` imported but unused
E         - tests/data/notebook_for_testing.ipynb:cell_4:1:1: E402 Module level import not at top of file
E         - tests/data/notebook_for_testing.ipynb:cell_4:1:20: F401 [*] `random.randint` imported but unused[90...
E
E         ...Full output truncated (9 lines hidden), use &#x27;-vv&#x27; to show

tests/tools/test_ruff_works.py:73: AssertionError
=========================== short test summary info ============================
FAILED tests/tools/test_ruff_works.py::test_ruff_works[/build/source/tests/data/notebook_for_testing.ipynb-/build/source/tests/data/notebook_for_testing_copy.ipynb-/build/source/tests/data/notebook_starting_with_md.ipynb] - AssertionError: assert &#x27;&#x27; == &#x27;tests/data/n...ed but unused&#x27;
FAILED tests/tools/test_ruff_works.py::test_ruff_works[tests/data/notebook_for_testing.ipynb-tests/data/notebook_for_testing_copy.ipynb-tests/data/notebook_starting_with_md.ipynb] - AssertionError: assert &#x27;&#x27; == &#x27;tests/data/n...ed but unused&#x27;
=========== 2 failed, 99 passed, 3 skipped, 14 deselected in 37.49s ============</pre>
