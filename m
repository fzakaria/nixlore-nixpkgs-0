From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.psnawp: 3.0.0 -> 3.0.1
Date: Mon, 10 Nov 2025 04:14:04 +0000
Message-ID: <457600.c3509320744@nixpkgs.nixlore.dev>
In-Reply-To: <457600@nixpkgs.nixlore.dev>
References: <457600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457600#issuecomment-3509320744
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 457600`
Commit: `574172eed98091ec53a398341ecbed8b9f72e281`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- home-assistant-component-tests.playstation_network

  :white_check_mark: 4 packages built:

- python312Packages.psnawp
- python312Packages.psnawp.dist
- python313Packages.psnawp
- python313Packages.psnawp.dist

---

Error logs: `x86_64-linux`

home-assistant-component-tests.playstation_network
<pre>        __file__   = &#x27;/build/source/tests/components/playstation_network/test_config_flow.py&#x27;
        __loader__ = &lt;_pytest.assertion.rewrite.AssertionRewritingHook object at 0x7ffff66a6ba0&gt;
        __name__   = &#x27;tests.components.playstation_network.test_config_flow&#x27;
        __package__ = &#x27;tests.components.playstation_network&#x27;
        __spec__   = ModuleSpec(name=&#x27;tests.components.playstation_network.test_config_flow&#x27;, loader=&lt;_pytest.assertion.rewrite.AssertionRewritingHook object at 0x7ffff66a6ba0&gt;, origin=&#x27;/build/source/tests/components/playstation_network/test_config_flow.py&#x27;)
        pytest     = &lt;module &#x27;pytest&#x27; from &#x27;/nix/store/mkwsb9vjm5h3r1i51y81yq28acrd5gvx-python3.13-pytest-8.4.2/lib/python3.13/site-packages/pytest/__init__.py&#x27;&gt;
        test_form_already_configured = &lt;function test_form_already_configured at 0x7fffeeff4cc0&gt;
        test_form_already_configured_as_subentry = &lt;function test_form_already_configured_as_subentry at 0x7fffeeff5440&gt;
        test_manual_config = &lt;function test_manual_config at 0x7fffeeff4a40&gt;
=============================== warnings summary ===============================
../../nix/store/mkwsb9vjm5h3r1i51y81yq28acrd5gvx-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1474
  /nix/store/mkwsb9vjm5h3r1i51y81yq28acrd5gvx-python3.13-pytest-8.4.2/lib/python3.13/site-packages/_pytest/config/__init__.py:1474: PytestConfigWarning: Unknown config option: asyncio_debug

    self._warn_or_fail_if_strict(f&quot;Unknown config option: {key}\n&quot;)

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
ERROR tests/components/playstation_network/test_config_flow.py - TypeError: PSNAWPError.__init__() missing 1 required positional argument: &#x27;...
!!!!!!!!!!!!!!!!!!!! Interrupted: 1 error during collection !!!!!!!!!!!!!!!!!!!!
========================= 1 warning, 1 error in 0.67s ==========================</pre>
