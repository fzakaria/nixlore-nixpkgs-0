From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] tectonic{-unwrapped,}: 0.15.0 -> 0.16.9
Date: Sun, 19 Apr 2026 14:08:25 +0000
Message-ID: <509216.c4276074235@nixpkgs.nixlore.dev>
In-Reply-To: <509216@nixpkgs.nixlore.dev>
References: <509216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509216#issuecomment-4276074235
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 509216`
Commit: `c0a8c6a01976ea544acc820cbe96689de4e4b9b6`

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- tectonic
- tectonic-unwrapped
- texpresso

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- tectonic
- tectonic-unwrapped
- texpresso

---
### `x86_64-darwin`

  :x: 1 package failed to build:

- texpresso

  :white_check_mark: 2 packages built:

- tectonic
- tectonic-unwrapped

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- texpresso

  :white_check_mark: 2 packages built:

- tectonic
- tectonic-unwrapped

---

Error logs: `x86_64-darwin`

texpresso
<pre>make[2]: Entering directory &#x27;/nix/var/nix/builds/nix-73274-4019118066/source&#x27;
/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash: line 1: brew: command not found
/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash: line 1: brew: command not found
/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash: line 1: brew: command not found
mkdir -p build/objects
echo &gt;Makefile.config &quot;CFLAGS=-O2 -ggdb -I. -fPIC -I/include&quot;
echo &gt;&gt;Makefile.config &#x27;CC=cc $(CFLAGS)&#x27;
echo &gt;&gt;Makefile.config &#x27;LDCC=c++ $(CFLAGS)&#x27;
echo &gt;&gt;Makefile.config &quot;LIBS=-L/lib -lmupdf -lm `CC=cc ./mupdf-config.sh -L/lib` -lz -ljpeg -lharfbuzz -lfreetype -lSDL2&quot;
/nix/store/66x1d7x3x043rkcrrrd5602aay0g6xsn-bash-5.3p9/bin/bash: ./mupdf-config.sh: /usr/bin/env: bad interpreter: Operation not permitted
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-73274-4019118066/source&#x27;
mkdir -p ../../build/frontend
cc -O2 -ggdb -I. -fPIC -I/include -c -o ../../build/frontend/driver.o -I../dvi/ -I../include driver.c
driver.c:92:7: error: call to undeclared function &#x27;_NSGetExecutablePath&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
   92 |   if (_NSGetExecutablePath(exe_path, &amp;size) != 0)
      |       ^
1 error generated.
make[1]: *** [Makefile:40: ../../build/frontend/driver.o] Error 1
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-73274-4019118066/source/src/frontend&#x27;
make: *** [Makefile:27: texpresso] Error 2</pre>

---

Error logs: `aarch64-darwin`

texpresso
<pre>make[2]: Entering directory &#x27;/nix/var/nix/builds/nix-72884-1704844435/source&#x27;
/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash: line 1: brew: command not found
/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash: line 1: brew: command not found
/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash: line 1: brew: command not found
mkdir -p build/objects
echo &gt;Makefile.config &quot;CFLAGS=-O2 -ggdb -I. -fPIC -I/include&quot;
echo &gt;&gt;Makefile.config &#x27;CC=cc $(CFLAGS)&#x27;
echo &gt;&gt;Makefile.config &#x27;LDCC=c++ $(CFLAGS)&#x27;
echo &gt;&gt;Makefile.config &quot;LIBS=-L/lib -lmupdf -lm `CC=cc ./mupdf-config.sh -L/lib` -lz -ljpeg -lharfbuzz -lfreetype -lSDL2&quot;
/nix/store/s0psayl7zvkvwdcqc8fy1sbv8rlf1yq8-bash-5.3p9/bin/bash: ./mupdf-config.sh: /usr/bin/env: bad interpreter: Operation not permitted
make[2]: Leaving directory &#x27;/nix/var/nix/builds/nix-72884-1704844435/source&#x27;
mkdir -p ../../build/frontend
cc -O2 -ggdb -I. -fPIC -I/include -c -o ../../build/frontend/driver.o -I../dvi/ -I../include driver.c
driver.c:92:7: error: call to undeclared function &#x27;_NSGetExecutablePath&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
   92 |   if (_NSGetExecutablePath(exe_path, &amp;size) != 0)
      |       ^
1 error generated.
make[1]: *** [Makefile:40: ../../build/frontend/driver.o] Error 1
make[1]: Leaving directory &#x27;/nix/var/nix/builds/nix-72884-1704844435/source/src/frontend&#x27;
make: *** [Makefile:27: texpresso] Error 2</pre>
