From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 4.2.1 -> 4.3.1
Date: Sun, 28 Dec 2025 18:28:42 +0000
Message-ID: <474847.c3694944041@nixpkgs.nixlore.dev>
In-Reply-To: <474847@nixpkgs.nixlore.dev>
References: <474847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474847#issuecomment-3694944041
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 474847 --additional-package fish.tests`
Commit: `4319b3eb23f62e9326478464b7870f0ccb6aa006`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- fish.tests.fishConfig

  :white_check_mark: 31 packages built:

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
- fish.tests.nixos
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

Error logs: `x86_64-linux`

fish.tests.fishConfig
<pre>/nix/store/9syg68f6s7k318bnmd4bdryhb4lqpny9-fish-4.3.1/bin
Traceback (most recent call last):
  File &quot;/build/./webconfig.py&quot;, line 45, in &lt;module&gt;
    TERMINAL_COLOR_THEME = os.environ[&quot;__fish_terminal_color_theme&quot;]
                           ~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File &quot;&lt;frozen os&gt;&quot;, line 717, in __getitem__
KeyError: &#x27;__fish_terminal_color_theme&#x27;</pre>
