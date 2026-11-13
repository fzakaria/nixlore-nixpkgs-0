From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.robotframework: 7.4.2 -> 7.5.1
Date: Fri, 13 Nov 2026 01:26:28 +0000
Message-ID: <586468.c6841031390@nixpkgs.nixlore.dev>
In-Reply-To: <586468@nixpkgs.nixlore.dev>
References: <586468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586468#issuecomment-6841031390
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 586468 --checkout commit`
Commit: `07a7e08f42737fbc1a767ebebf935b52e111355e`

---
### `aarch64-darwin`

  ❌ 1 package failed to build:

- robotframework-tidy

  ✅ 24 packages built:

- python313Packages.robomachine
- python313Packages.robotframework
- python313Packages.robotframework-excellib
- python313Packages.robotframework-requests
- python313Packages.robotframework-pythonlibcore
- python313Packages.robotframework-assertion-engine
- python313Packages.robotframework-databaselibrary
- python313Packages.robotstatuschecker
- python313Packages.robotsuite
- python314Packages.robomachine
- python314Packages.robotframework
- python314Packages.robotframework-assertion-engine
- python314Packages.robotframework-databaselibrary
- python313Packages.robotframework-sshlibrary
- python313Packages.robotframework-seleniumlibrary
- python313Packages.robotframework-selenium2library
- python314Packages.robotframework-excellib
- python314Packages.robotframework-seleniumlibrary
- python314Packages.robotframework-sshlibrary
- python314Packages.robotstatuschecker
- python314Packages.robotsuite
- python314Packages.robotframework-pythonlibcore
- python314Packages.robotframework-requests
- python314Packages.robotframework-selenium2library

---

robotframework-tidy
<pre>
tests/atest/transformers/AddMissingEnd/test_transformer.py: 134 warnings
tests/utest/test_cli.py: 2 warnings
  /nix/store/ppbivbfh3zsh7zy4mvpd7vi2jksa7zfj-python3.14-pathspec-1.1.1/lib/python3.14/site-packages/pathspec/pathspec.py:326: DeprecationWarning: GitWildMatchPattern (&#x27;gitwildmatch&#x27;) is deprecated. Use &#x27;gitignore&#x27; for GitIgnoreBasicPattern or GitIgnoreSpecPattern instead.
    patterns = [use_factory(__line) for __line in lines if __line]  # type: ignore[arg-type]

tests/atest/transformers/AddMissingEnd/test_transformer.py: 134 warnings
tests/utest/test_cli.py: 2 warnings
  /nix/store/ppbivbfh3zsh7zy4mvpd7vi2jksa7zfj-python3.14-pathspec-1.1.1/lib/python3.14/site-packages/pathspec/pattern.py:125: DeprecationWarning: GitWildMatchPattern (&#x27;gitwildmatch&#x27;) is deprecated. Use &#x27;gitignore&#x27; for GitIgnoreBasicPattern or GitIgnoreSpecPattern instead.
    raw_regex, include = self.pattern_to_regex(pattern)

tests/atest/transformers/RenameVariables/test_transformer.py::TestRenameVariables::test_try_except
  /nix/store/5sljdivjwhqmn4w05a0918rwnly9ahha-python3.14-robotframework-7.5.1/lib/python3.14/site-packages/robot/parsing/model/blocks.py:368: UserWarning: &#x27;Try.variable&#x27; is deprecated and will be removed in Robot Framework 8.0. Use &#x27;Try.assign&#x27; instead.
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/utest/test_cli.py::TestCli::test_read_invalid_option_config[confgure-configure] - assert &#x27;No such option: confgure&#x27; in &#x27;&lt;ExceptionInfo NoSuchOptionError(&quot;No ...
FAILED tests/utest/test_cli.py::TestCli::test_read_invalid_option_config[idontexist-None] - assert &#x27;No such option: idontexist&#x27; in &#x27;&lt;ExceptionInfo NoSuchOptionError(&quot;N...
=== 2 failed, 778 passed, 459 skipped, 11 deselected, 1485 warnings in 2.88s ===</pre>
