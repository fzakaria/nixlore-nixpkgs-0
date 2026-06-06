From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.llm-anthropic: 0.25 -> 0.25.1
Date: Sat, 06 Jun 2026 21:02:39 +0000
Message-ID: <528726.c4640351796@nixpkgs.nixlore.dev>
In-Reply-To: <528726@nixpkgs.nixlore.dev>
References: <528726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528726#issuecomment-4640351796
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 528726`
Commit: `ce95dc8ff4532a5310f672e1f4cd27a9b297c991`

---
### `aarch64-darwin`

  :x: 2 packages failed to build:

- python313Packages.llm-anthropic
- python314Packages.llm-anthropic

---

python313Packages.llm-anthropic
<pre>Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: llm_anthropic
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_async_prompt\)\ and\ not\ \(test_image_prompt\)\ and\ not\ \(test_prompt\)\ and\ not\ \(test_schema_prompt\)\ and\ not\ \(test_thinking_prompt\)
============================= test session starts ==============================
platform darwin -- Python 3.13.13, pytest-9.0.3, pluggy-1.6.0
rootdir: /nix/var/nix/builds/nix-80182-4070389627/source
configfile: pyproject.toml
plugins: asyncio-1.3.0, recording-0.13.4, anyio-4.13.0
asyncio: mode=Mode.STRICT, debug=False, asyncio_default_fixture_loop_scope=function, asyncio_default_test_loop_scope=function
collected 20 items / 7 deselected / 13 selected

tests/test_anthropic.py .............                                    [100%]

======================= 13 passed, 7 deselected in 1.14s =======================
Finished executing pytestCheckPhase
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase</pre>

python314Packages.llm-anthropic
<pre>Running phase: pythonImportsCheckPhase
Executing pythonImportsCheckPhase
Check whether the following modules can be imported: llm_anthropic
Running phase: pytestCheckPhase
Executing pytestCheckPhase
pytest flags: -m pytest -k not\ \(test_async_prompt\)\ and\ not\ \(test_image_prompt\)\ and\ not\ \(test_prompt\)\ and\ not\ \(test_schema_prompt\)\ and\ not\ \(test_thinking_prompt\)
============================= test session starts ==============================
platform darwin -- Python 3.14.4, pytest-9.0.3, pluggy-1.6.0
rootdir: /nix/var/nix/builds/nix-86206-2167440696/source
configfile: pyproject.toml
plugins: asyncio-1.3.0, recording-0.13.4, anyio-4.13.0
asyncio: mode=Mode.STRICT, debug=False, asyncio_default_fixture_loop_scope=function, asyncio_default_test_loop_scope=function
collected 20 items / 7 deselected / 13 selected

tests/test_anthropic.py .............                                    [100%]

======================= 13 passed, 7 deselected in 1.65s =======================
Finished executing pytestCheckPhase
Running phase: pytestcachePhase
Running phase: pytestRemoveBytecodePhase</pre>
