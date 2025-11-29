From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hatch: 1.14.2 -> 1.15.1
Date: Sat, 29 Nov 2025 21:37:39 +0000
Message-ID: <453411.c3591954901@nixpkgs.nixlore.dev>
In-Reply-To: <453411@nixpkgs.nixlore.dev>
References: <453411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453411#issuecomment-3591954901
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 453411`
Commit: `2a2aef1d789bc0aecc0698b8aa84d6e95e475db1`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- hatch
- hatch.dist

---

Error logs: `x86_64-linux`

hatch
<pre>E
E         Commands:
E           report   Generate a pre-populated GitHub issue
E           restore  Restore the installation
E           update   Install the latest version
E
E       assert 2 == 0
E        +  where 2 = &lt;Result SystemExit(2)&gt;.exit_code

/build/source/tests/cli/self/test_self.py:7: AssertionError
=========================== short test summary info ============================
FAILED tests/cli/build/test_build.py::test_plugin_dependencies_unmet - AssertionError: assert &#x27;Syncing envi...one-any.whl\n&#x27; == &#x27;Syncing envi...on...
FAILED tests/cli/build/test_build.py::test_explicit_directory - AssertionError: assert &#x27;────────────...one-any.whl\n&#x27; == &#x27;────────────...on...
FAILED tests/cli/build/test_build.py::test_explicit_directory_env_var - AssertionError: assert &#x27;────────────...one-any.whl\n&#x27; == &#x27;────────────...on...
FAILED tests/cli/build/test_build.py::test_clean - AssertionError: assert &#x27;────────────...one-any.whl\n&#x27; == &#x27;────────────...on...
FAILED tests/cli/build/test_build.py::test_clean_env_var - AssertionError: assert &#x27;────────────...one-any.whl\n&#x27; == &#x27;────────────...on...
FAILED tests/cli/build/test_build.py::test_clean_hooks_after - AssertionError: assert &#x27;────────────...one-any.whl\n&#x27; == &#x27;────────────...on...
FAILED tests/cli/build/test_build.py::test_clean_hooks_after_env_var - AssertionError: assert &#x27;────────────...one-any.whl\n&#x27; == &#x27;────────────...on...
FAILED tests/cli/self/test_self.py::test - AssertionError: Usage: hatch 8c34eb60 [OPTIONS] COMMAND [ARGS]...
================= 8 failed, 1472 passed, 116 skipped in 11.56s =================</pre>
