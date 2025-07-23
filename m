From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dee: unpin autotools
Date: Wed, 23 Jul 2025 22:27:56 +0000
Message-ID: <427700.c3110674725@nixpkgs.nixlore.dev>
In-Reply-To: <427700@nixpkgs.nixlore.dev>
References: <427700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427700#issuecomment-3110674725
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427700`
Commit: `d82366a0d00b2afd1e4e25086f2bb097ea3ef33d`

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- grsync
- libunity
- libunity.dev
- libunity.py

  :white_check_mark: 3 packages built:

- dee
- dee.dev
- dee.py

---

Error logs: `x86_64-linux`

libunity
<pre>configure.ac:123: You should run autoupdate.
./lib/autoconf/general.m4:204: AC_HELP_STRING is expanded from...
configure.ac:123: the top level
configure.ac:129: warning: The macro 'AC_HELP_STRING' is obsolete.
configure.ac:129: You should run autoupdate.
./lib/autoconf/general.m4:204: AC_HELP_STRING is expanded from...
configure.ac:129: the top level
configure.ac:148: warning: The macro 'AC_HELP_STRING' is obsolete.
configure.ac:148: You should run autoupdate.
./lib/autoconf/general.m4:204: AC_HELP_STRING is expanded from...
configure.ac:148: the top level
configure.ac:170: warning: AM_NLS is m4_require'd but not m4_defun'd
m4/intltool.m4:27: IT_PROG_INTLTOOL is expanded from...
configure.ac:170: the top level
configure.ac:280: warning: AC_OUTPUT should be used without arguments.
configure.ac:280: You should run autoupdate.
configure:16634: error: possibly undefined macro: AM_NLS
      If this token and others are legitimate, please use m4_pattern_allow.
      See the Autoconf documentation.
autoreconf: error: /nix/store/0qmqybsb86p5g6vqxj992grj9hyh72wa-autoconf-2.72/bin/autoconf failed with exit status: 1</pre>
