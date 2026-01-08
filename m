From: "Zaczero" <Zaczero@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] astwar: init at 0.4.5
Date: Thu, 08 Jan 2026 02:04:41 +0000
Message-ID: <477935.c3721580751@nixpkgs.nixlore.dev>
In-Reply-To: <477935@nixpkgs.nixlore.dev>
References: <477935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477935#issuecomment-3721580751
X-GitHub-Login: Zaczero
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 477935`
Commit: [`6565b61b99d69a3ea95841521538b9e8e07a12d0`](https://github.com/NixOS/nixpkgs/commit/6565b61b99d69a3ea95841521538b9e8e07a12d0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/6565b61b99d69a3ea95841521538b9e8e07a12d0..pull/477935/head))
Merge: [`cbb8b2456d0da12693e4fa6a9166cd324ab85a10`](https://github.com/NixOS/nixpkgs/commit/cbb8b2456d0da12693e4fa6a9166cd324ab85a10)

Logs: https://github.com/Zaczero/nixpkgs-review-gha/actions/runs/20802842258

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- astwar

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- astwar

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- astwar

---

Error logs: `x86_64-darwin`

astwar
<pre>clang -DHAVE_CONFIG_H -I.     -Wall -c -o astwar.o astwar.c
In file included from astwar.c:27:
./getopt.h:136:12: warning: a function declaration without a prototype is deprecated in all versions of C and is treated as a zero-parameter prototype in C23, conflicting with a subsequent declaration [-Wdeprecated-non-prototype]
  136 | extern int getopt ();
      |            ^
/nix/store/8zd6sdzan3prxdvgj8fmzsm2if34la4q-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/unistd.h:509:6: note: conflicting prototype is here
  509 | int      getopt(int, char * const [], const char *) __DARWIN_ALIAS(getopt);
      |          ^
astwar.c:87:7: warning: variable &#x27;i&#x27; set but not used [-Wunused-but-set-variable]
   87 |   int i;
      |       ^
2 warnings generated.
clang -DHAVE_CONFIG_H -I.     -Wall -c -o xmalloc.o xmalloc.c
xmalloc.c:47:10: fatal error: &#x27;error.h&#x27; file not found
   47 | #include &quot;error.h&quot;
      |          ^~~~~~~~~
1 error generated.
make[1]: *** [Makefile:513: xmalloc.o] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-16181-4115124299/cvs-export&#x27;
make: *** [Makefile:388: all] Error 2</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- astwar

---

Error logs: `aarch64-darwin`

astwar
<pre>clang -DHAVE_CONFIG_H -I.     -Wall -c -o astwar.o astwar.c
In file included from astwar.c:27:
./getopt.h:136:12: warning: a function declaration without a prototype is deprecated in all versions of C and is treated as a zero-parameter prototype in C23, conflicting with a subsequent declaration [-Wdeprecated-non-prototype]
  136 | extern int getopt ();
      |            ^
/nix/store/1b9inc48934yzc0m2w8j9sbva9svqhfy-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/unistd.h:509:6: note: conflicting prototype is here
  509 | int      getopt(int, char * const [], const char *) __DARWIN_ALIAS(getopt);
      |          ^
astwar.c:87:7: warning: variable &#x27;i&#x27; set but not used [-Wunused-but-set-variable]
   87 |   int i;
      |       ^
2 warnings generated.
clang -DHAVE_CONFIG_H -I.     -Wall -c -o xmalloc.o xmalloc.c
xmalloc.c:47:10: fatal error: &#x27;error.h&#x27; file not found
   47 | #include &quot;error.h&quot;
      |          ^~~~~~~~~
1 error generated.
make[1]: *** [Makefile:513: xmalloc.o] Error 1
make[1]: Leaving directory &#x27;/nix/build/nix-8095-3709997578/cvs-export&#x27;
make: *** [Makefile:388: all] Error 2</pre>
