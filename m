From: "aduh95" <aduh95@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: fix sigsuspend probe under autoconf 2.73 / C23
Date: Mon, 27 Apr 2026 13:09:31 +0000
Message-ID: <513971.c4327221258@nixpkgs.nixlore.dev>
In-Reply-To: <513971@nixpkgs.nixlore.dev>
References: <513971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513971#issuecomment-4327221258
X-GitHub-Login: aduh95
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 513971`
Commit: `19b2d2acefe30e969cbaa46cdf00409ec1cecc9f`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- getoptions

  :white_check_mark: 31 packages built:

- bat-extras.batdiff
- bat-extras.batgrep
- bat-extras.batman
- bat-extras.batpipe
- bat-extras.batwatch
- bat-extras.core
- bat-extras.prettybat
- direnv
- fzf-git-sh
- fzf-zsh-plugin
- gitstatus
- idris2 (idris2Packages.idris2)
- idris2Packages.idris2Api
- idris2Packages.idris2Lsp
- idris2Packages.pack
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- mise
- revolver
- vscode-extensions.mkhl.direnv
- zsh
- zsh-fzf-tab
- zsh-histdb
- zsh-powerlevel10k
- zsh.doc
- zsh.info
- zsh.man
- zthrottle
- zunit

---

Error logs: `aarch64-darwin`

getoptions
<pre>.................................................................

Finished in 0.84 seconds (user 0.60 seconds, sys 0.35 seconds)
65 examples, 0 failures

if type dash; then shellspec -s dash; fi
/nix/store/f700nj7wlwg441h39gkq29qbviy99sgq-bash-5.3p9/bin/bash: line 1: type: dash: not found
if type bash; then shellspec -s bash; fi
bash is /nix/store/f700nj7wlwg441h39gkq29qbviy99sgq-bash-5.3p9/bin/bash
Running: /nix/store/f700nj7wlwg441h39gkq29qbviy99sgq-bash-5.3p9/bin/bash [bash 5.3.9(1)-release]
.................................................................

Finished in 0.85 seconds (user 0.60 seconds, sys 0.36 seconds)
65 examples, 0 failures

if type ksh; then shellspec -s ksh; fi
ksh is /nix/store/bxrmwl86jv0g23v60q3fj3q8lca7cmf6-ksh-2020.0.0/bin/ksh
Shell inspection failed. This shell is not supported.
 (It is not a POSIX shell or basic functionality is defective).
make: *** [Makefile:34: test_in_various_shells] Error 1</pre>
