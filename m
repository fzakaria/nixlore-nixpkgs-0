From: "RossComputerGuy" <RossComputerGuy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libkrun-tdx: 1.19.0 -> 1.19.2
Date: Wed, 24 Jun 2026 20:49:15 +0000
Message-ID: <535059.c4793492948@nixpkgs.nixlore.dev>
In-Reply-To: <535059@nixpkgs.nixlore.dev>
References: <535059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535059#issuecomment-4793492948
X-GitHub-Login: RossComputerGuy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 535059`
Commit: `4fba7137d0947c9a9f5d44e7be27976513086a91`

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- glances
- snouty

  :white_check_mark: 18 packages built:

- ansible-builder (python313Packages.ansible-builder)
- ansible-navigator
- apx
- apx-gui
- buildah
- cri-o
- crun
- hci
- hercules-ci-agent
- krunvm
- libkrun
- muvm
- out-of-tree
- podman
- podman-desktop
- python314Packages.ansible-builder
- ramalama
- sh4d0wup

---

glances
<pre>self = &lt;test_plugin_load.TestLoadHelperFunctions object at 0xffffee6a3d90&gt;

    def test_phys_core_returns_int(self):
        &quot;&quot;&quot;Test that phys_core returns an integer.&quot;&quot;&quot;
        cores = phys_core()
&gt;       assert isinstance(cores, int)
E       assert False
E        +  where False = isinstance(None, int)

tests/test_plugin_load.py:235: AssertionError
=============================== warnings summary ===============================
tests/test_webui_template_response.py::test_index_renders_with_installed_jinja2_templates
  /nix/store/22i54d7v3dgik2nnda73jals7063dcrq-python3.13-starlette-0.52.1/lib/python3.13/site-packages/starlette/templating.py:162: DeprecationWarning: The `name` is not the first parameter anymore. The first parameter should be the `Request` instance.
  Replace `TemplateResponse(name, {&quot;request&quot;: request})` by `TemplateResponse(request, name)`.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_plugin_load.py::TestLoadHelperFunctions::test_phys_core_returns_int - assert False
= 1 failed, 616 passed, 14 skipped, 16 deselected, 1 warning in 67.39s (0:01:07) =</pre>
