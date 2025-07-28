From: "bryanhonof" <bryanhonof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.mcp: 1.9.4 -> 1.12.2, and fix dependent packages build failures
Date: Mon, 28 Jul 2025 23:44:02 +0000
Message-ID: <428733.c3130139133@nixpkgs.nixlore.dev>
In-Reply-To: <428733@nixpkgs.nixlore.dev>
References: <428733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428733#issuecomment-3130139133
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 428733`
Commit: `eab0bc4ef583480fc0dd5825430258a4b7ab4d19`

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- python312Packages.smolagents
- python312Packages.smolagents.dist
- python313Packages.smolagents
- python313Packages.smolagents.dist

  :white_check_mark: 51 packages built:

- litellm
- litellm.dist
- mcp-proxy
- mcp-proxy.dist
- oterm
- oterm.dist
- private-gpt
- private-gpt.dist
- python312Packages.django-mcp-server
- python312Packages.django-mcp-server.dist
- python312Packages.fastapi-mcp
- python312Packages.fastapi-mcp.dist
- python312Packages.fastmcp
- python312Packages.fastmcp.dist
- python312Packages.gradio
- python312Packages.gradio-client
- python312Packages.gradio-client.dist
- python312Packages.gradio-pdf
- python312Packages.gradio-pdf.dist
- python312Packages.gradio.dist
- python312Packages.mcp
- python312Packages.mcp.dist
- python312Packages.mcpadapt
- python312Packages.mcpadapt.dist
- python312Packages.openai-agents
- python312Packages.openai-agents.dist
- python312Packages.private-gpt
- python312Packages.private-gpt.dist
- python313Packages.django-mcp-server
- python313Packages.django-mcp-server.dist
- python313Packages.fastapi-mcp
- python313Packages.fastapi-mcp.dist
- python313Packages.fastmcp
- python313Packages.fastmcp.dist
- python313Packages.gradio
- python313Packages.gradio-client
- python313Packages.gradio-client.dist
- python313Packages.gradio-pdf
- python313Packages.gradio-pdf.dist
- python313Packages.gradio.dist
- python313Packages.mcp
- python313Packages.mcp.dist
- python313Packages.mcpadapt
- python313Packages.mcpadapt.dist
- python313Packages.openai-agents
- python313Packages.openai-agents.dist
- python313Packages.private-gpt
- python313Packages.private-gpt.dist
- vectorcode
- vectorcode.dist
- vimPlugins.vectorcode-nvim

---

Error logs: `aarch64-darwin`

python312Packages.smolagents
<pre>==================================== ERRORS ====================================
_____________________ ERROR collecting tests/test_types.py _____________________
ImportError while importing test module '/private/tmp/nix-build-python3.12-smolagents-1.20.0.drv-0/source/tests/test_types.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/dm4fl983hky9lxj9bw3l7i0jnb4j408m-python3-3.12.11/lib/python3.12/importlib/__init__.py:90: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/test_types.py:21: in <module>
    from transformers.testing_utils import (
E   ImportError: cannot import name 'require_soundfile' from 'transformers.testing_utils' (/nix/store/4354idkp7aj7snl9gc7lg2av2xc6556y-python3.12-transformers-4.54.0/lib/python3.12/site-packages/transformers/testing_utils.py)
=============================== warnings summary ===============================
tests/test_all_docs.py:107
  /private/tmp/nix-build-python3.12-smolagents-1.20.0.drv-0/source/tests/test_all_docs.py:107: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(100)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_types.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================= 48 deselected, 1 warning, 1 error in 12.91s ==================</pre>

python313Packages.smolagents
<pre>==================================== ERRORS ====================================
_____________________ ERROR collecting tests/test_types.py _____________________
ImportError while importing test module '/private/tmp/nix-build-python3.13-smolagents-1.20.0.drv-0/source/tests/test_types.py'.
Hint: make sure your test modules/packages have valid Python names.
Traceback:
/nix/store/v72ywdz0dd2d6sb3knymx9ww8r6pcqba-python3-3.13.5/lib/python3.13/importlib/__init__.py:88: in import_module
    return _bootstrap._gcd_import(name[level:], package, level)
tests/test_types.py:21: in <module>
    from transformers.testing_utils import (
E   ImportError: cannot import name 'require_soundfile' from 'transformers.testing_utils' (/nix/store/zjg33yhzlsmxw2cm7n4fkkhqgwww7bkn-python3.13-transformers-4.54.0/lib/python3.13/site-packages/transformers/testing_utils.py)
=============================== warnings summary ===============================
tests/test_all_docs.py:107
  /private/tmp/nix-build-python3.13-smolagents-1.20.0.drv-0/source/tests/test_all_docs.py:107: PytestUnknownMarkWarning: Unknown pytest.mark.timeout - is this a typo?  You can register custom marks to avoid this warning - for details, see https://docs.pytest.org/en/stable/how-to/mark.html
    @pytest.mark.timeout(100)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/test_types.py
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
================= 48 deselected, 1 warning, 1 error in 10.63s ==================</pre>
