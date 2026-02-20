From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: 4.4.0 -> 4.5.0
Date: Fri, 20 Feb 2026 21:37:07 +0000
Message-ID: <491437.c3937272724@nixpkgs.nixlore.dev>
In-Reply-To: <491437@nixpkgs.nixlore.dev>
References: <491437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491437#issuecomment-3937272724
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's the darwin review, but I honestly don't trust any of the tests on darwin due to the sandbox weirdness.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 491437 --additional-package fish.tests.fishConfig --skip-package mise`
Commit: `6106b84559bc648dcc61bf8906aabc378d8998b6`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- fish.tests.fishConfig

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
- fishPlugins.humantime-fish
- fishPlugins.pure
- fzf-git-sh
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- oh-my-fish
- tests.writers.bin.fish
- tests.writers.simple.fish
- vscode-extensions.mkhl.direnv

---

Error logs: `aarch64-darwin`

fish.tests.fishConfig
<pre>/nix/store/l5nj06sc37pwx11jg569hkr0bxwwh50w-fish-4.5.0/bin
cat: &#x27;[Errno 1] Operation not permitted&#x27;: No such file or directory</pre>
