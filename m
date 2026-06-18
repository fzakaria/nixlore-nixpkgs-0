From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim/wrapper: move python3Env and rubyEnv from derivation attrs to passthru
Date: Thu, 18 Jun 2026 14:52:27 +0000
Message-ID: <532737.c4743191225@nixpkgs.nixlore.dev>
In-Reply-To: <532737@nixpkgs.nixlore.dev>
References: <532737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532737#issuecomment-4743191225
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 532737`
Commit: `2cef34b50abb70a35ce70cb89cfff8be1655b899`

---
### `x86_64-linux`

  :white_check_mark: 6 packages built:

- gnvim
- neovide
- neovim-qt
- neovim-remote
- nvimpager
- vim-startuptime

---
### `aarch64-linux`

  :white_check_mark: 6 packages built:

- gnvim
- neovide
- neovim-qt
- neovim-remote
- nvimpager
- vim-startuptime

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- nvimpager

  :white_check_mark: 4 packages built:

- gnvim
- neovide
- neovim-qt
- vim-startuptime

---
### `aarch64-darwin`

  :white_check_mark: 5 packages built:

- gnvim
- neovide
- neovim-qt
- nvimpager
- vim-startuptime

---

nvimpager
<pre>ok 101 - lua functions detect_man_page_helper detects lines with each char overwritten by itself
ok 102 - lua functions detect_man_page_helper works with leading whitespace
ok 103 - lua functions detect_man_page_helper works for non capital letters
ok 104 - lua functions detect_man_page_helper fails if some chars are not overwritten
ok 105 - lua functions detect_man_page_helper detects lines with underscores overwritten by anything
ok 106 - lua functions detect_man_page_helper does not accept an empty line
ok 107 - lua functions detect_man_page_helper does not accept a line with only spaces
ok 108 - lua functions check_escape_sequences only checks files with filetype &#x27;text&#x27;
ok 109 - lua functions check_escape_sequences finds ansi escape sequences
ok 110 - lua functions detect_process parses python3.11 as pydoc
ok 111 - lua functions detect_process parses ruby as ri
ok 112 - lua functions detect_process parses man as man
ok 113 - lua functions detect_process parses pydoc as pydoc
ok 114 - lua functions detect_process parses perldoc as perldoc
ok 115 - lua functions detect_process parses git as git
ok 116 - lua functions detect_process parses python27 as pydoc
ok 117 - lua functions detect_process parses perl as perldoc
ok 118 - lua functions detect_process returns nil for unknown parents
1..118
make: *** [makefile:38: test] Error 1</pre>
