From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mgba: fix cmake 4 for mgba
Date: Wed, 08 Oct 2025 14:28:03 +0000
Message-ID: <449851.c3381820637@nixpkgs.nixlore.dev>
In-Reply-To: <449851@nixpkgs.nixlore.dev>
References: <449851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449851#issuecomment-3381820637
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 449851`
Commit: [`b09e2c4f1fcdf82d961ebecd82541de88810a18b`](https://github.com/NixOS/nixpkgs/commit/b09e2c4f1fcdf82d961ebecd82541de88810a18b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/b09e2c4f1fcdf82d961ebecd82541de88810a18b..pull/449851/head))
Merge: [`ac430dee405ac6e64f0ea51f1aa69d397a6a7adf`](https://github.com/NixOS/nixpkgs/commit/ac430dee405ac6e64f0ea51f1aa69d397a6a7adf)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/18347785441

---
### `x86_64-linux`

  :x: 5 packages failed to build:

- mgba
- mgba.dev
- mgba.doc
- mgba.lib
- mgba.man

---

Error logs: `x86_64-linux`

mgba
<pre>[ 54%] Building C object CMakeFiles/mgba.dir/src/gba/debugger/cli.c.o
[ 54%] Building C object CMakeFiles/mgba.dir/src/script/canvas.c.o
[ 54%] Building C object CMakeFiles/mgba.dir/src/script/console.c.o
[ 54%] Building C object CMakeFiles/mgba.dir/src/script/context.c.o
[ 55%] Building C object CMakeFiles/mgba.dir/src/script/input.c.o
[ 55%] Building C object CMakeFiles/mgba.dir/src/script/image.c.o
[ 55%] Building C object CMakeFiles/mgba.dir/src/script/socket.c.o
[ 55%] Building C object CMakeFiles/mgba.dir/src/script/stdlib.c.o
[ 56%] Building C object CMakeFiles/mgba.dir/src/script/types.c.o
[ 56%] Building C object CMakeFiles/mgba.dir/src/script/engines/lua.c.o
[ 56%] Building C object CMakeFiles/mgba.dir/src/gba/extra/battlechip.c.o
[ 56%] Building C object CMakeFiles/mgba.dir/src/gba/extra/proxy.c.o
/build/source/src/script/engines/lua.c: In function &#x27;_luaPrintShim&#x27;:
/build/source/src/script/engines/lua.c:1576:13: error: void value not ignored as it ought to be
 1576 |         if (lua_getglobal(lua, &quot;console&quot;) == LUA_TNIL) {
      |             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/mgba.dir/build.make:2529: CMakeFiles/mgba.dir/src/script/engines/lua.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:465: CMakeFiles/mgba.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- mgba
- mgba.dev
- mgba.doc
- mgba.lib
- mgba.man

---

Error logs: `aarch64-linux`

mgba
<pre>[ 54%] Building C object CMakeFiles/mgba.dir/src/gba/debugger/cli.c.o
[ 54%] Building C object CMakeFiles/mgba.dir/src/script/canvas.c.o
[ 54%] Building C object CMakeFiles/mgba.dir/src/script/console.c.o
[ 54%] Building C object CMakeFiles/mgba.dir/src/script/context.c.o
[ 55%] Building C object CMakeFiles/mgba.dir/src/script/input.c.o
[ 55%] Building C object CMakeFiles/mgba.dir/src/script/image.c.o
[ 55%] Building C object CMakeFiles/mgba.dir/src/script/socket.c.o
[ 55%] Building C object CMakeFiles/mgba.dir/src/script/stdlib.c.o
[ 56%] Building C object CMakeFiles/mgba.dir/src/script/types.c.o
[ 56%] Building C object CMakeFiles/mgba.dir/src/script/engines/lua.c.o
[ 56%] Building C object CMakeFiles/mgba.dir/src/gba/extra/battlechip.c.o
[ 56%] Building C object CMakeFiles/mgba.dir/src/gba/extra/proxy.c.o
/build/source/src/script/engines/lua.c: In function &#x27;_luaPrintShim&#x27;:
/build/source/src/script/engines/lua.c:1576:13: error: void value not ignored as it ought to be
 1576 |         if (lua_getglobal(lua, &quot;console&quot;) == LUA_TNIL) {
      |             ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~
make[2]: *** [CMakeFiles/mgba.dir/build.make:2529: CMakeFiles/mgba.dir/src/script/engines/lua.c.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:465: CMakeFiles/mgba.dir/all] Error 2
make: *** [Makefile:156: all] Error 2</pre>

---
### `x86_64-darwin`
:white_check_mark: *No rebuilds*

---
### `aarch64-darwin`
:white_check_mark: *No rebuilds*
