From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] fish: 4.0.6 -> 4.0.8
Date: Thu, 18 Sep 2025 13:31:48 +0000
Message-ID: <444024.c3307480400@nixpkgs.nixlore.dev>
In-Reply-To: <444024@nixpkgs.nixlore.dev>
References: <444024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444024#issuecomment-3307480400
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 444024`
Commit: `c03f215a708d0091fbb2a7af4c44e0a5f3867ca5`

---
### `x86_64-linux`

  :white_check_mark: 29 packages built:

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
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- mise
- oh-my-fish
- swaynotificationcenter
- tests.writers.bin.fish
- tests.writers.simple.fish

---
### `aarch64-linux`

  :white_check_mark: 29 packages built:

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
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- mise
- oh-my-fish
- swaynotificationcenter
- tests.writers.bin.fish
- tests.writers.simple.fish

---
### `aarch64-darwin`

  :x: 8 packages failed to build:

- fishPlugins.bass
- fishPlugins.fishtape_3
- fishPlugins.fzf-fish
- fishPlugins.pure
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo

  :white_check_mark: 20 packages built:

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
- fishPlugins.done
- fishPlugins.fishtape
- fishPlugins.humantime-fish
- mise
- oh-my-fish
- tests.writers.bin.fish
- tests.writers.simple.fish

---

Error logs: `aarch64-darwin`

fishPlugins.bass
<pre>Running phase: unpackPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;unpackPhase&quot; }
unpacking source archive /nix/store/rmx1z3940a5bjw35arfpz31x27ls77p2-source
source root is source
Running phase: patchPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: checkPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;checkPhase&quot; }
error: tool &#x27;make&#x27; not found</pre>

fishPlugins.fishtape_3
<pre>in function &#x27;@test&#x27; with arguments &#x27;tap = \#\ pass\ 5&#x27;
	called on line 18 of file /nix/var/nix/builds/nix-build-fishplugin-fishtape-3.0.1.drv-14151-67724848/source/tests/tap.fish
not ok 30 tap
  ---
    operator: =
    expected:
    actual: &#x27;# pass 5&#x27;
    at: /nix/var/nix/builds/nix-build-fishplugin-fishtape-3.0.1.drv-14151-67724848/source/tests/tap.fish:18
  ...
not ok 31 tap
  ---
    operator: =
    expected: &#x27;# fail 1&#x27;
    actual: &#x27;&#x27;
    at: /nix/var/nix/builds/nix-build-fishplugin-fishtape-3.0.1.drv-14151-67724848/source/tests/tap.fish:19
  ...

1..31
# pass 21
# fail 10</pre>

kitty
<pre>    msg = &#x27;The condition was not met&#x27;
    q = &lt;function SSHKitten.test_ssh_shell_integration.&lt;locals&gt;.&lt;lambda&gt; at 0x10696ea20&gt;
    self = &lt;kitty_tests.PTY object at 0x106cd2780&gt;
    timeout = 10
    timeout_msg = None
TimeoutError: Timed out after 10 seconds: The condition was not met. Screen contents as repr:
&#x27;UNTAR_DONE\nbash-5.3$ echo $HISTFILE\n/nix/var/nix/builds/nix-build-kitty-0.42.1.drv-14151-67724842/tmpnzsnd7ty/.bash_history\nbash-5.3$ \n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n\n&#x27;
Screen contents:
UNTAR_DONE
bash-5.3$ echo $HISTFILE
/nix/var/nix/builds/nix-build-kitty-0.42.1.drv-14151-67724842/tmpnzsnd7ty/.bash_history
bash-5.3$

----------------------------------------------------------------------
Ran 150 tests in 76.427s

FAILED (errors=1, skipped=4)
All Go tests succeeded, ran in 81.0 seconds
Error: Some tests failed!
make: *** [Makefile:16: test] Error 1</pre>
