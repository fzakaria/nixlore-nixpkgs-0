From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torchao: 0.17.0 -> 0.18.0
Date: Fri, 04 Sep 2026 11:03:23 +0000
Message-ID: <559806.c5539513006@nixpkgs.nixlore.dev>
In-Reply-To: <559806@nixpkgs.nixlore.dev>
References: <559806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559806#issuecomment-5539513006
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 559806`
Commit: `2438ad52e654635ef4bc190dc6b847ba83bf7696`

---
### `x86_64-linux`

  :x: 3 packages failed to build:

- python313Packages.unsloth
- python314Packages.executorch
- python314Packages.unsloth

  :white_check_mark: 5 packages built:

- python313Packages.executorch
- python313Packages.torchao
- python313Packages.unsloth-zoo
- python314Packages.torchao
- python314Packages.unsloth-zoo

---
### `aarch64-darwin`

  :white_check_mark: 2 packages built:

- python313Packages.torchao
- python314Packages.torchao

---

python314Packages.executorch
<pre>  File &quot;/nix/store/wifl6y0w0an6crr6s2kfkbqxw2x451h1-python3.14-hydra-core-1.3.5/lib/python3.14/site-packages/hydra/_internal/utils.py&quot;, line 547, in get_args_parser
    parser.add_argument(
    ~~~~~~~~~~~~~~~~~~~^
        &quot;--shell-completion&quot;,
        ^^^^^^^^^^^^^^^^^^^^^
    ...&lt;2 lines&gt;...
        help=LazyCompletionHelp(),  # type: ignore
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    )
    ^
  File &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/argparse.py&quot;, line 1562, in add_argument
    self._check_help(action)
    ~~~~~~~~~~~~~~~~^^^^^^^^
  File &quot;/nix/store/b5bpi6zfajzzrwwpgba2q6li3nnya4bs-python3-3.14.7/lib/python3.14/argparse.py&quot;, line 1750, in _check_help
    raise ValueError(&#x27;badly formed help string&#x27;) from exc
ValueError: badly formed help string
=========================== short test summary info ============================
FAILED extension/llm/export/test/test_export_llm.py::TestExportLlm::test_with_config - ValueError: badly formed help string
FAILED extension/llm/export/test/test_export_llm.py::TestExportLlm::test_with_config_and_cli - ValueError: badly formed help string
==== 2 failed, 1642 passed, 86 skipped, 19 deselected in 927.90s (0:15:27) =====</pre>
