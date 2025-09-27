From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 4.0.8 -> 4.1.0
Date: Sat, 27 Sep 2025 21:29:04 +0000
Message-ID: <446758.c3342059185@nixpkgs.nixlore.dev>
In-Reply-To: <446758@nixpkgs.nixlore.dev>
References: <446758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446758#issuecomment-3342059185
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 446758 --additional-package fish.tests --skip-package-regex (kitty|mise)`
Commit: `0aa639a90b42abc210a81222ac79123f6aa31eba`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- fishPlugins.fzf-fish

  :white_check_mark: 23 packages built:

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
- fish.tests.fishConfig
- fishMinimal
- fishMinimal.doc
- fishPlugins.bass
- fishPlugins.done
- fishPlugins.fishtape
- fishPlugins.fishtape_3
- fishPlugins.humantime-fish
- fishPlugins.pure
- oh-my-fish
- tests.writers.bin.fish
- tests.writers.simple.fish

---

Error logs: `aarch64-darwin`

fishPlugins.fzf-fish
<pre>warning: Universal variable notifications may not be received.
ok 17 outputs only pids
fish: Unknown command: _fzf_uninstall
/nix/var/nix/builds/nix-71626-3728218262/source/tests/uninstaller/erases_bindings_and_vars.fish (line 1):
_fzf_uninstall &gt;/dev/null
^~~~~~~~~~~~~^
warning: notify_register_file_descriptor() failed with status 9.
warning: Universal variable notifications may not be received.
ok 18 erases all fzf key bindings
ok 19 erases _fzf_search_vars_command
warning: notify_register_file_descriptor() failed with status 9.
warning: Universal variable notifications may not be received.
ok 20 doesn&#x27;t clobber SHELL
ok 21 doesn&#x27;t clobber FZF_DEFAULT_OPTS

1..21
# pass 20
# fail 1

Script done, output file is /dev/null</pre>
