From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fish: 4.0.2 -> 4.0.6
Date: Sat, 13 Sep 2025 10:22:07 +0000
Message-ID: <442360.c3288034708@nixpkgs.nixlore.dev>
In-Reply-To: <442360@nixpkgs.nixlore.dev>
References: <442360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442360#issuecomment-3288034708
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 442360`
Commit: `0e3b6286a7dbefb2d0195dcbd1e1c64fc6e2686b`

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
### `x86_64-darwin`

  :x: 26 packages failed to build:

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
- tests.writers.bin.fish
- tests.writers.simple.fish

  :white_check_mark: 2 packages built:

- fishMinimal
- fishMinimal.doc

---
### `aarch64-darwin`

  :x: 4 packages failed to build:

- fishPlugins.bass
- fishPlugins.fishtape_3
- fishPlugins.fzf-fish
- fishPlugins.pure

  :white_check_mark: 24 packages built:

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
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- mise
- oh-my-fish
- tests.writers.bin.fish
- tests.writers.simple.fish

---

Error logs: `x86_64-darwin`

fish
<pre>	126 - tmux-autosuggestion.fish (Skipped)
	127 - tmux-bind.fish (Skipped)
	128 - tmux-bind2.fish (Skipped)
	129 - tmux-commandline.fish (Skipped)
	130 - tmux-complete.fish (Skipped)
	131 - tmux-complete2.fish (Skipped)
	132 - tmux-history-search.fish (Skipped)
	133 - tmux-job.fish (Skipped)
	134 - tmux-multiline-prompt.fish (Skipped)
	135 - tmux-prompt.fish (Skipped)
	136 - tmux-signal.fish (Skipped)
	137 - tmux-transient.fish (Skipped)
	138 - tmux-vi-key-bindings.fish (Skipped)

The following tests FAILED:
	 57 - fish_exit.fish (Failed)
Errors while running CTest
FAILED: [code=8] CMakeFiles/fish_run_tests /tmp/nix-build-fish-4.0.6.drv-3/source/build/CMakeFiles/fish_run_tests
cd /tmp/nix-build-fish-4.0.6.drv-3/source/build &amp;&amp; env FISH_FORCE_COLOR=1 FISH_SOURCE_DIR=/tmp/nix-build-fish-4.0.6.drv-3/source /nix/store/nwwacfh91ycnsipg1fm5rb1l0dpy66rn-cmake-3.31.7/bin/ctest --force-new-ctest-process --output-on-failure --progress
ninja: build stopped: subcommand failed.</pre>

---

Error logs: `aarch64-darwin`

fishPlugins.bass
<pre>https://cache.nixos.org/rmx1z3940a5bjw35arfpz31x27ls77p2.narinfo
https://cache.nixos.org/nar/1dgwyh5wpv39qr93ibhflkzr8vvhfn2mk9cjzpvvmpvbc0b1rjij.nar.xz
https://cache.nixos.org/z39srkk8yk0dh33hkjxq49kxxiyi928h.narinfo
https://numtide.cachix.org/z39srkk8yk0dh33hkjxq49kxxiyi928h.narinfo
Running phase: unpackPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;unpackPhase&quot;}
unpacking source archive /nix/store/rmx1z3940a5bjw35arfpz31x27ls77p2-source
source root is source
Running phase: patchPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;patchPhase&quot;}
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;updateAutotoolsGnuConfigScriptsPhase&quot;}
Running phase: configurePhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;configurePhase&quot;}
Running phase: buildPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;buildPhase&quot;}
Running phase: checkPhase
@nix {&quot;action&quot;:&quot;setPhase&quot;,&quot;phase&quot;:&quot;checkPhase&quot;}
error: tool &#x27;make&#x27; not found</pre>

fishPlugins.fishtape_3
<pre>in function &#x27;@test&#x27; with arguments &#x27;tap = \#\ pass\ 5&#x27;
	called on line 18 of file /private/tmp/nix-build-fishplugin-fishtape-3.0.1.drv-0/source/tests/tap.fish
not ok 30 tap
  ---
    operator: =
    expected:
    actual: &#x27;# pass 5&#x27;
    at: /private/tmp/nix-build-fishplugin-fishtape-3.0.1.drv-0/source/tests/tap.fish:18
  ...
not ok 31 tap
  ---
    operator: =
    expected: &#x27;# fail 1&#x27;
    actual: &#x27;&#x27;
    at: /private/tmp/nix-build-fishplugin-fishtape-3.0.1.drv-0/source/tests/tap.fish:19
  ...

1..31
# pass 21
# fail 10</pre>
