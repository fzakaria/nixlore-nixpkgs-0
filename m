From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glances: 4.5.3.2 -> 4.5.4
Date: Wed, 22 Apr 2026 17:11:04 +0000
Message-ID: <512458.c4298389077@nixpkgs.nixlore.dev>
In-Reply-To: <512458@nixpkgs.nixlore.dev>
References: <512458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512458#issuecomment-4298389077
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 512458`
Commit: [`422e4e905000021b0ca2a0555049e11fda344f18`](https://github.com/NixOS/nixpkgs/commit/422e4e905000021b0ca2a0555049e11fda344f18) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/422e4e905000021b0ca2a0555049e11fda344f18..pull/512458/head))
Merge: [`b28238481a0face8d7798eb565365b01c049d711`](https://github.com/NixOS/nixpkgs/commit/b28238481a0face8d7798eb565365b01c049d711)

Logs: https://github.com/MiniHarinn/nixpkgs-review-gha/actions/runs/24791622300

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- glances
- glances.dist

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- glances
- glances.dist

---

Error logs: `aarch64-linux`

glances
<pre>self = &lt;test_plugin_load.TestLoadHelperFunctions object at 0xffffe3be3c50&gt;

    def test_phys_core_returns_int(self):
        &quot;&quot;&quot;Test that phys_core returns an integer.&quot;&quot;&quot;
        cores = phys_core()
&gt;       assert isinstance(cores, int)
E       assert False
E        +  where False = isinstance(None, int)

tests/test_plugin_load.py:235: AssertionError
=============================== warnings summary ===============================
tests/test_webui_template_response.py::test_index_renders_with_installed_jinja2_templates
  /nix/store/cdqd6r55s0xnl79wwdpgrhxd8l6x23r1-python3.13-starlette-0.52.1/lib/python3.13/site-packages/starlette/templating.py:162: DeprecationWarning: The `name` is not the first parameter anymore. The first parameter should be the `Request` instance.
  Replace `TemplateResponse(name, {&quot;request&quot;: request})` by `TemplateResponse(request, name)`.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_plugin_load.py::TestLoadHelperFunctions::test_phys_core_returns_int - assert False
===== 1 failed, 546 passed, 14 skipped, 13 deselected, 1 warning in 47.94s =====</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- glances
- glances.dist

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- glances
- glances.dist
