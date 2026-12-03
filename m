From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cyclopts: 5.5.3 -> 5.6.0
Date: Thu, 03 Dec 2026 08:09:34 +0000
Message-ID: <596495.c7371899622@nixpkgs.nixlore.dev>
In-Reply-To: <596495@nixpkgs.nixlore.dev>
References: <596495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596495#issuecomment-7371899622
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tests are now failing for me on Darwin.

```
┃        > =========================== short test summary info ============================
┃        > FAILED tests/completion/test_dynamic.py::test_e2e_option_value[fish] - AssertionError: assert [] == ['alice', 'bob', 'carol']
┃        > FAILED tests/completion/test_dynamic.py::test_e2e_option_value_prefix[fish] - AssertionError: assert [] == ['alice']
┃        > FAILED tests/completion/test_dynamic.py::test_e2e_descriptions[fish] - AssertionError: assert [] == ['dev', 'prod']
┃        > FAILED tests/completion/test_dynamic.py::test_e2e_subcommand_named_like_path_executable[fish] - AssertionError: assert [] == ['alice', 'bob', 'carol']
┃        > FAILED tests/completion/test_dynamic.py::test_e2e_eq_form_option_value[fish] - AssertionError: assert [] == ['alice']
┃        > FAILED tests/completion/test_dynamic.py::test_e2e_dependent_completion[fish] - AssertionError: assert [] == ['wa-1', 'wa-2']
┃        > FAILED tests/completion/test_dynamic.py::test_e2e_wire_protocol_forward_compat[fish] - AssertionError: assert [] == ['real', 'val']
┃        > FAILED tests/completion/test_dynamic.py::test_e2e_default_completer_positional_with_subcommands[fish] - AssertionError: assert ['status'] == ['api', 'status', 'web']
┃        > = 8 failed, 4413 passed, 153 skipped, 26 deselected, 2 warnings in 79.04s (0:01:19) =
```
