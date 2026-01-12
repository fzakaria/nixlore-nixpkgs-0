From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termcap: fix build
Date: Mon, 12 Jan 2026 07:28:06 +0000
Message-ID: <479265.c3737205304@nixpkgs.nixlore.dev>
In-Reply-To: <479265@nixpkgs.nixlore.dev>
References: <479265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479265#issuecomment-3737205304
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 479265`
Commit: [`c2f15e46c65866536bdaa2d92c3997780b6b2681`](https://github.com/NixOS/nixpkgs/commit/c2f15e46c65866536bdaa2d92c3997780b6b2681) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/c2f15e46c65866536bdaa2d92c3997780b6b2681..pull/479265/head))
Merge: [`449e73f0f1bf4b2f9dd7ee5fd31569036e3765e0`](https://github.com/NixOS/nixpkgs/commit/449e73f0f1bf4b2f9dd7ee5fd31569036e3765e0)

Logs: https://github.com/Prince213/nixpkgs-review-gha/actions/runs/20911053466

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- gnucap
- gnucap-full
- termcap
- termcap.dev

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- gnucap
- gnucap-full
- termcap
- termcap.dev

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- termcap
- termcap.dev

---

Error logs: `x86_64-darwin`

termcap
<pre>      | ^
termcap.c:449:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  449 | tgetent (bp, name)
      | ^
termcap.c:614:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  614 | scan_file (str, fd, bufp)
      | ^
termcap.c:654:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  654 | name_match (line, name)
      | ^
termcap.c:670:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  670 | compare_contin (str1, str2)
      | ^
termcap.c:711:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  711 | gobble_line (fd, bufp, append_end)
      | ^
13 warnings and 1 error generated.
make: *** [Makefile:72: termcap.o] Error 1
make: *** Waiting for unfinished jobs....
5 warnings generated.</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- termcap
- termcap.dev

---

Error logs: `aarch64-darwin`

termcap
<pre>      | ^
termcap.c:449:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  449 | tgetent (bp, name)
      | ^
termcap.c:614:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  614 | scan_file (str, fd, bufp)
      | ^
termcap.c:654:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  654 | name_match (line, name)
      | ^
termcap.c:670:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  670 | compare_contin (str1, str2)
      | ^
termcap.c:711:1: warning: a function definition without a prototype is deprecated in all versions of C and is not supported in C23 [-Wdeprecated-non-prototype]
  711 | gobble_line (fd, bufp, append_end)
      | ^
13 warnings and 1 error generated.
make: *** [Makefile:72: termcap.o] Error 1
make: *** Waiting for unfinished jobs....
5 warnings generated.</pre>
