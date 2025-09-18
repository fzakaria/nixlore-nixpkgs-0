From: "lesbiannix" <lesbiannix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-check: 2.5.3 -> 2.5.4
Date: Thu, 18 Sep 2025 22:55:17 +0000
Message-ID: <444097.c3309944451@nixpkgs.nixlore.dev>
In-Reply-To: <444097@nixpkgs.nixlore.dev>
References: <444097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444097#issuecomment-3309944451
X-GitHub-Login: lesbiannix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444097`
Commit: `ea5ed7bf07857ae2e5e5cbceecf03fb756307ea7`

---
### `x86_64-linux`

  :x: 2 packages failed to build:

- python313Packages.hebg
- python313Packages.hebg.dist

  :white_check_mark: 12 packages built:

- netgen (python313Packages.netgen-mesher)
- python312Packages.hebg
- python312Packages.hebg.dist
- python312Packages.netgen-mesher
- python312Packages.pytest-check
- python312Packages.pytest-check.dist
- python312Packages.staticjinja
- python312Packages.staticjinja.dist
- python313Packages.pytest-check
- python313Packages.pytest-check.dist
- staticjinja (python313Packages.staticjinja)
- staticjinja.dist (python313Packages.staticjinja.dist)

---

Error logs: `x86_64-linux`

python313Packages.hebg
<pre>        behavior: Behavior,
        class_name: str,
        values: Tuple[Any],
        known_behaviors: Optional[dict] = None,
    ):
        generated_source_code = behavior.graph.generate_source_code()
        exec(generated_source_code)
&gt;       CodeGenPolicy = locals()[class_name]
                        ^^^^^^^^^^^^^^^^^^^^
E       KeyError: &#x27;IsSumOfLast3Binary2&#x27;

tests/integration/test_code_generation.py:384: KeyError
=========================== short test summary info ============================
FAILED tests/integration/test_code_generation.py::TestABehavior::test_exec_codegen - KeyError: &#x27;Action42Behavior&#x27;
FAILED tests/integration/test_code_generation.py::TestFABehavior::test_exec_codegen - KeyError: &#x27;IsAboveZero&#x27;
FAILED tests/integration/test_code_generation.py::TestFFABehavior::test_exec_codegen - KeyError: &#x27;ScalarClassification101&#x27;
FAILED tests/integration/test_code_generation.py::TestFBBehavior::test_exec_codegen - KeyError: &#x27;IsBetween0And1&#x27;
FAILED tests/integration/test_code_generation.py::TestFBBehaviorNameRef::test_exec_codegen - KeyError: &#x27;IsBetween0And1&#x27;
FAILED tests/integration/test_code_generation.py::TestFBBBehavior::test_exec_codegen - KeyError: &#x27;IsSumOfLast3Binary2&#x27;
======================== 6 failed, 69 passed in 12.64s =========================</pre>
