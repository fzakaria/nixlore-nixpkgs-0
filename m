From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 4.8.1 -> 4.9.2
Date: Sun, 06 Sep 2026 16:56:34 +0000
Message-ID: <559616.c5560736185@nixpkgs.nixlore.dev>
In-Reply-To: <559616@nixpkgs.nixlore.dev>
References: <559616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559616#issuecomment-5560736185
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 559616`
Commit: `1c955345c9a4fdbd047347ab5df3a92bbae3ac92`

---
### `aarch64-darwin`

  :x: 38 packages failed to build:

- ark-pixel-font
- bambuddy
- connect-box
- fishPlugins.fishtape_3
- fishPlugins.pure
- ghcherry
- ha-mcp
- mcp-nixos
- oterm
- past-time
- pdf-mcp
- prefect
- python313Packages.connect-box3
- python313Packages.cyclopts
- python313Packages.emerge
- python313Packages.emmiai-noether
- python313Packages.emsutil
- python313Packages.fast-simplification
- python313Packages.fastmcp
- python313Packages.gstools
- python313Packages.ha-mcp
- python313Packages.prefect
- python313Packages.pykrige
- python313Packages.pylitterbot
- python313Packages.pyvista
- python314Packages.connect-box3
- python314Packages.cyclopts
- python314Packages.emerge
- python314Packages.emmiai-noether
- python314Packages.emsutil
- python314Packages.fast-simplification
- python314Packages.fastmcp
- python314Packages.gstools
- python314Packages.ha-mcp
- python314Packages.prefect
- python314Packages.pykrige
- python314Packages.pylitterbot
- python314Packages.pyvista

  :white_check_mark: 22 packages built:

- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batpipe
- bat-extras.batwatch
- bat-extras.core
- bat-extras.prettybat
- direnv
- fish
- fish-lsp
- fishMinimal
- fishPlugins.bass
- fishPlugins.done
- fishPlugins.fishtape
- fishPlugins.humantime-fish
- fzf-git-sh
- kitty
- mise
- oh-my-fish
- tests.writers.bin.fish
- tests.writers.simple.fish
- vscode-extensions.mkhl.direnv

---

Error logs: `aarch64-darwin`

fishPlugins.fishtape_3
<pre>	called on line 18 of file /nix/var/nix/builds/nix-3369-668638415/source/tests/tap.fish

not ok 30 tap
  ---
    operator: =
    expected:
    actual: &#x27;# pass 5&#x27;
    at: /nix/var/nix/builds/nix-3369-668638415/source/tests/tap.fish:18
  ...
not ok 31 tap
  ---
    operator: =
    expected: &#x27;# fail 1&#x27;
    actual: &#x27;&#x27;
    at: /nix/var/nix/builds/nix-3369-668638415/source/tests/tap.fish:19
  ...

1..31
# pass 21
# fail 10</pre>

python313Packages.cyclopts
<pre>E           logfile: None
E           logfile_read: None
E           logfile_send: None
E           maxread: 2000
E           ignorecase: False
E           searchwindowsize: None
E           delaybeforesend: 0.05
E           delayafterclose: 0.1
E           delayafterterminate: 0.1
E           searcher: searcher_re:
E               0: re.compile(&#x27;ZTEST&gt; &#x27;)

/nix/store/f4gkvkvz0nzk22mk6l3l9nddgg7dqz27-python3.13-pexpect-4.9.0/lib/python3.13/site-packages/pexpect/expect.py:144: TIMEOUT
--------------------------- snapshot report summary ----------------------------
24 snapshots passed.
=========================== short test summary info ============================
FAILED tests/completion/test_behavior.py::test_behavior[zsh-flag-prefix] - pexpect.exceptions.TIMEOUT: &lt;pexpect.pty_spawn.spawn object at 0x10910dd30&gt;
FAILED tests/completion/test_behavior.py::test_behavior[zsh-two-iterables-rest-owner] - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_zsh.py::test_multiple_iterable_positionals_emit_one_rest_spec - pexpect.exceptions.TIMEOUT: Timeout exceeded.
===== 3 failed, 2716 passed, 6 skipped, 17 deselected in 192.12s (0:03:12) =====</pre>

python314Packages.cyclopts
<pre>E           delimiter: &lt;class &#x27;pexpect.exceptions.EOF&#x27;&gt;
E           logfile: None
E           logfile_read: None
E           logfile_send: None
E           maxread: 2000
E           ignorecase: False
E           searchwindowsize: None
E           delaybeforesend: 0.05
E           delayafterclose: 0.1
E           delayafterterminate: 0.1
E           searcher: searcher_re:
E               0: re.compile(&#x27;ZTEST&gt; &#x27;)

/nix/store/nh5kja71wfgba3dvwl77rhi9w9gnybwy-python3.14-pexpect-4.9.0/lib/python3.14/site-packages/pexpect/expect.py:144: TIMEOUT
--------------------------- snapshot report summary ----------------------------
24 snapshots passed.
=========================== short test summary info ============================
FAILED tests/completion/test_behavior.py::test_behavior[zsh-flag-prefix] - pexpect.exceptions.TIMEOUT: Timeout exceeded.
FAILED tests/completion/test_behavior.py::test_behavior[zsh-two-iterables-rest-owner] - pexpect.exceptions.TIMEOUT: Timeout exceeded.
===== 2 failed, 2718 passed, 5 skipped, 17 deselected in 188.42s (0:03:08) =====</pre>
