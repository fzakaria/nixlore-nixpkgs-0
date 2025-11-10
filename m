From: "DieracDelta" <DieracDelta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fish: 4.1.2 -> 4.2.0
Date: Mon, 10 Nov 2025 14:19:00 +0000
Message-ID: <460330.c3511949986@nixpkgs.nixlore.dev>
In-Reply-To: <460330@nixpkgs.nixlore.dev>
References: <460330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460330#issuecomment-3511949986
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 460330`
Commit: `c00a6c1634012a9b1f7d35199912073386d42959`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo

  :white_check_mark: 28 packages built:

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
- fish.doc
- fishMinimal
- fishMinimal.doc
- fishPlugins.bass
- fishPlugins.done
- fishPlugins.fishtape
- fishPlugins.fishtape_3
- fishPlugins.fzf-fish
- fishPlugins.humantime-fish
- fishPlugins.pure
- fzf-git-sh
- mise
- nixpkgs-manual
- oh-my-fish
- swaynotificationcenter
- tests.writers.bin.fish
- tests.writers.simple.fish
- vimPlugins.direnv-vim

---

Error logs: `x86_64-linux`

kitty
<pre>    end_time = 499882.467813835
    msg = &#x27;The condition was not met&#x27;
    q = &lt;function ShellIntegration.test_fish_integration.&lt;locals&gt;.redrawn at 0x7fffcb236980&gt;
    self = &lt;kitty_tests.PTY object at 0x7fffcb0614f0&gt;
    timeout = 10
    timeout_msg = None
TimeoutError: Timed out after 10 seconds: The condition was not met. Screen contents as repr:
&#x27;[?200_test_comp_path              &lt;right\nok\nleft&gt;echo $COLUMNS                &lt;right\n\n\n\n\n\n\n\n\n\n\n\n\n&#x27;
Screen contents:
[?200_test_comp_path              &lt;right
ok
left&gt;echo $COLUMNS                &lt;right

----------------------------------------------------------------------
Ran 158 tests in 32.842s

FAILED (errors=2, skipped=2)
All Go tests succeeded, ran in 33.1 seconds
Error: Some tests failed!
make: *** [Makefile:16: test] Error 1</pre>
