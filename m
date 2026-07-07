From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvimpager: use neovim-unwrapped
Date: Tue, 07 Jul 2026 18:55:38 +0000
Message-ID: <539337.c4907389033@nixpkgs.nixlore.dev>
In-Reply-To: <539337@nixpkgs.nixlore.dev>
References: <539337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539337#issuecomment-4907389033
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 539337`
Commit: `a4c5d5d45f8f69b9ba16b89fa82b982834a0b51a`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nvimpager

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- nvimpager

---
### `aarch64-darwin`

  :white_check_mark: 1 package built:

- nvimpager

---

nvimpager
<pre>ok 103 - lua functions detect_man_page_helper detects lines with each char overwritten by itself
ok 104 - lua functions detect_man_page_helper works with leading whitespace
ok 105 - lua functions detect_man_page_helper works for non capital letters
ok 106 - lua functions detect_man_page_helper fails if some chars are not overwritten
ok 107 - lua functions detect_man_page_helper detects lines with underscores overwritten by anything
ok 108 - lua functions detect_man_page_helper does not accept an empty line
ok 109 - lua functions detect_man_page_helper does not accept a line with only spaces
ok 110 - lua functions check_escape_sequences only checks files with filetype &#x27;text&#x27;
ok 111 - lua functions check_escape_sequences finds ansi escape sequences
ok 112 - lua functions detect_process parses python3.11 as pydoc
ok 113 - lua functions detect_process parses ruby as ri
ok 114 - lua functions detect_process parses man as man
ok 115 - lua functions detect_process parses pydoc as pydoc
ok 116 - lua functions detect_process parses perldoc as perldoc
ok 117 - lua functions detect_process parses git as git
ok 118 - lua functions detect_process parses python27 as pydoc
ok 119 - lua functions detect_process parses perl as perldoc
ok 120 - lua functions detect_process returns nil for unknown parents
1..120
make: *** [makefile:38: test] Error 1</pre>
