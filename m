From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fio: 3.41 -> 3.42
Date: Wed, 27 May 2026 01:22:45 +0000
Message-ID: <524600.c4550423512@nixpkgs.nixlore.dev>
In-Reply-To: <524600@nixpkgs.nixlore.dev>
References: <524600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524600#issuecomment-4550423512
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 524600`
Commit: `3851d55e6d3d9f43fa3c01b922d49e76ba12ce18`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- xfstests

  :white_check_mark: 2 packages built:

- fio
- kdiskmark

---

Error logs: `x86_64-linux`

xfstests
<pre>  601 | extern void srand48 (long int __seedval) __THROW;
      |             ^~~~~~~
random_range.c:596:5: error: too many arguments to function &#x27;srand48&#x27;; expected 0, have 1
  596 |     srand48(s);
      |     ^~~~~~~ ~
random_range.c:594:17: note: declared here
  594 |     extern void srand48();
      |                 ^~~~~~~
make[2]: *** [../include/buildrules:51: random_range.lo] Error 1
make[2]: *** Waiting for unfinished jobs....
file_lock.c: In function &#x27;file_lock&#x27;:
file_lock.c:37:1: warning: old-style function definition [-Wold-style-definition]
   37 | file_lock(fd, flags, errormsg)
      | ^~~~~~~~~
file_lock.c: In function &#x27;record_lock&#x27;:
file_lock.c:112:1: warning: old-style function definition [-Wold-style-definition]
  112 | record_lock(fd, flags, start, len, errormsg)
      | ^~~~~~~~~~~
make[1]: *** [include/buildrules:30: lib] Error 2
make: *** [Makefile:51: default] Error 2</pre>
