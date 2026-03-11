From: "rc-zb" <rc-zb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] racket{,-minimal}: fix update script, 9.0 -> 9.1, remove obsolete patch
Date: Wed, 11 Mar 2026 04:48:08 +0000
Message-ID: <496512.c4036360740@nixpkgs.nixlore.dev>
In-Reply-To: <496512@nixpkgs.nixlore.dev>
References: <496512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496512#issuecomment-4036360740
X-GitHub-Login: rc-zb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 496512`
Commit: [`e9d58fd43d6068b9446bc3135add49fa4140e07d`](https://github.com/NixOS/nixpkgs/commit/e9d58fd43d6068b9446bc3135add49fa4140e07d) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/e9d58fd43d6068b9446bc3135add49fa4140e07d..pull/496512/head))
Merge: [`bc2031ba95340e8964e124fc7c1c2520bcd586dd`](https://github.com/NixOS/nixpkgs/commit/bc2031ba95340e8964e124fc7c1c2520bcd586dd)

Logs: https://github.com/rc-zb/nixpkgs-review-gha/actions/runs/22935246968

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- racket
- racket-minimal
- vscode-extensions.eugleo.magic-racket

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- racket
- racket-minimal
- vscode-extensions.eugleo.magic-racket

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- racket-minimal

  :white_check_mark: 2 packages built:

- racket
- vscode-extensions.eugleo.magic-racket

---

Error logs: `x86_64-darwin`

racket-minimal
<pre>checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking iconv.h usability... yes
checking iconv.h presence... yes
checking for iconv.h... yes
checking iconv is usable... yes
checking for nl_langinfo (CODESET)... yes
checking curses.h usability... yes
checking curses.h presence... yes
checking for curses.h... yes
checking term.h usability... yes
checking term.h presence... yes
checking for term.h... yes
checking curses is usable... yes -lncurses
checking for libz... yes
checking for liblz4... yes
checking size of void *... 0
Something has gone wrong getting the pointer size; see config.log</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- racket-minimal

  :white_check_mark: 2 packages built:

- racket
- vscode-extensions.eugleo.magic-racket

---

Error logs: `aarch64-darwin`

racket-minimal
<pre>checking for strings.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for unistd.h... yes
checking iconv.h usability... yes
checking iconv.h presence... yes
checking for iconv.h... yes
checking iconv is usable... yes
checking for nl_langinfo (CODESET)... yes
checking curses.h usability... yes
checking curses.h presence... yes
checking for curses.h... yes
checking term.h usability... yes
checking term.h presence... yes
checking for term.h... yes
checking curses is usable... yes -lncurses
checking for libz... yes
checking for liblz4... yes
checking size of void *... 0
Something has gone wrong getting the pointer size; see config.log</pre>
