From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] frotz: 2.54 -> 2.55
Date: Mon, 09 Feb 2026 07:18:04 +0000
Message-ID: <488606.c3869789048@nixpkgs.nixlore.dev>
In-Reply-To: <488606@nixpkgs.nixlore.dev>
References: <488606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488606#issuecomment-3869789048
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 488606`
Commit: [`991a0e425f4fce48091451e00736d6ce1c6a4a37`](https://github.com/NixOS/nixpkgs/commit/991a0e425f4fce48091451e00736d6ce1c6a4a37) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/991a0e425f4fce48091451e00736d6ce1c6a4a37..pull/488606/head))
Merge: [`b7c74a56d00f6cef6a4267b18c35ccc2a624b975`](https://github.com/NixOS/nixpkgs/commit/b7c74a56d00f6cef6a4267b18c35ccc2a624b975)

Logs: https://github.com/liberodark/nixpkgs-review-gha/actions/runs/21815716133

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- frotz

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- frotz

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- frotz

---

Error logs: `x86_64-darwin`

frotz
<pre>clang -Wall -std=c99 -O3  -fPIC -fpic -o process.o -c process.c
clang -Wall -std=c99 -O3  -fPIC -fpic -o quetzal.o -c quetzal.c
clang -Wall -std=c99 -O3  -fPIC -fpic -o random.o -c random.c
clang -Wall -std=c99 -O3  -fPIC -fpic -o redirect.o -c redirect.c
clang -Wall -std=c99 -O3  -fPIC -fpic -o screen.o -c screen.c
clang -Wall -std=c99 -O3  -fPIC -fpic -o sound.o -c sound.c
clang -Wall -std=c99 -O3  -fPIC -fpic -o stream.o -c stream.c
clang -Wall -std=c99 -O3  -fPIC -fpic -o table.o -c table.c
clang -Wall -std=c99 -O3  -fPIC -fpic -o text.o -c text.c
clang -Wall -std=c99 -O3  -fPIC -fpic -o variable.o -c variable.c
ar rc frotz_common.a buffer.o err.o fastmem.o files.o getopt.o hotkey.o input.o main.o math.o missing.o object.o process.o quetzal.o random.o redirect.o screen.o sound.o stream.o table.o text.o variable.o
ranlib frotz_common.a
ranlib: file: frotz_common.a(missing.o) has no symbols
** Done with Frotz core.
make[1]: Leaving directory &#x27;/nix/build/nix-15117-1702298970/source/src/common&#x27;
make -C src/curses
make[1]: Entering directory &#x27;/nix/build/nix-15117-1702298970/source/src/curses&#x27;
Makefile:76: *** missing &#x27;endif&#x27;.  Stop.
make[1]: Leaving directory &#x27;/nix/build/nix-15117-1702298970/source/src/curses&#x27;
make: *** [Makefile:548: src/curses/frotz_curses.a] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- frotz

---

Error logs: `aarch64-darwin`

frotz
<pre>clang -Wall -std=c99 -O3  -fPIC -fpic -o object.o -c object.c
clang -Wall -std=c99 -O3  -fPIC -fpic -o process.o -c process.c
clang -Wall -std=c99 -O3  -fPIC -fpic -o quetzal.o -c quetzal.c
clang -Wall -std=c99 -O3  -fPIC -fpic -o random.o -c random.c
clang -Wall -std=c99 -O3  -fPIC -fpic -o redirect.o -c redirect.c
clang -Wall -std=c99 -O3  -fPIC -fpic -o screen.o -c screen.c
clang -Wall -std=c99 -O3  -fPIC -fpic -o sound.o -c sound.c
clang -Wall -std=c99 -O3  -fPIC -fpic -o stream.o -c stream.c
clang -Wall -std=c99 -O3  -fPIC -fpic -o table.o -c table.c
clang -Wall -std=c99 -O3  -fPIC -fpic -o text.o -c text.c
clang -Wall -std=c99 -O3  -fPIC -fpic -o variable.o -c variable.c
ar rc frotz_common.a buffer.o err.o fastmem.o files.o getopt.o hotkey.o input.o main.o math.o missing.o object.o process.o quetzal.o random.o redirect.o screen.o sound.o stream.o table.o text.o variable.o
ranlib frotz_common.a
** Done with Frotz core.
make[1]: Leaving directory &#x27;/nix/build/nix-6463-402541678/source/src/common&#x27;
make -C src/curses
make[1]: Entering directory &#x27;/nix/build/nix-6463-402541678/source/src/curses&#x27;
Makefile:76: *** missing &#x27;endif&#x27;.  Stop.
make[1]: Leaving directory &#x27;/nix/build/nix-6463-402541678/source/src/curses&#x27;
make: *** [Makefile:548: src/curses/frotz_curses.a] Error 2</pre>
