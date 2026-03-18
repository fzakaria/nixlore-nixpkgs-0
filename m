From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rizu: init at 0-unstable-2026-11-02
Date: Wed, 18 Mar 2026 17:28:54 +0000
Message-ID: <501068.c4084314598@nixpkgs.nixlore.dev>
In-Reply-To: <501068@nixpkgs.nixlore.dev>
References: <501068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501068#issuecomment-4084314598
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 501068`
Commit: [`9bf0a427407bb6b72e78adbc524f385c2b71c1dd`](https://github.com/NixOS/nixpkgs/commit/9bf0a427407bb6b72e78adbc524f385c2b71c1dd) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/9bf0a427407bb6b72e78adbc524f385c2b71c1dd..pull/501068/head))
Merge: [`b5c7ef8033ae20822c5f47421b69730da3e262d1`](https://github.com/NixOS/nixpkgs/commit/b5c7ef8033ae20822c5f47421b69730da3e262d1)

Logs: https://github.com/UlyssesZh/nixpkgs-review-gha/actions/runs/23257771320

---
### `x86_64-linux`

  :x: 4 packages failed to build:

- lua53Packages.enet
- lua54Packages.enet
- lua55Packages.enet
- lua55Packages.utf8

  :white_check_mark: 47 packages built:

- libbassopus
- lua51Packages.bcrypt
- lua51Packages.enet
- lua51Packages.etlua
- lua51Packages.lsqlite3
- lua51Packages.luacov-reporter-lcov
- lua51Packages.md5
- lua51Packages.nginx-lua-prometheus
- lua51Packages.utf8
- luaPackages.bcrypt (lua52Packages.bcrypt)
- luaPackages.enet (lua52Packages.enet)
- luaPackages.etlua (lua52Packages.etlua)
- luaPackages.lsqlite3 (lua52Packages.lsqlite3)
- luaPackages.luacov-reporter-lcov (lua52Packages.luacov-reporter-lcov)
- luaPackages.md5 (lua52Packages.md5)
- luaPackages.nginx-lua-prometheus (lua52Packages.nginx-lua-prometheus)
- luaPackages.utf8 (lua52Packages.utf8)
- lua53Packages.bcrypt
- lua53Packages.etlua
- lua53Packages.lsqlite3
- lua53Packages.luacov-reporter-lcov
- lua53Packages.md5
- lua53Packages.nginx-lua-prometheus
- lua53Packages.utf8
- lua54Packages.bcrypt
- lua54Packages.etlua
- lua54Packages.lsqlite3
- lua54Packages.luacov-reporter-lcov
- lua54Packages.md5
- lua54Packages.nginx-lua-prometheus
- lua54Packages.utf8
- lua55Packages.bcrypt
- lua55Packages.etlua
- lua55Packages.luacov-reporter-lcov
- lua55Packages.md5
- lua55Packages.nginx-lua-prometheus
- luajitPackages.bcrypt
- luajitPackages.enet
- luajitPackages.etlua
- luajitPackages.lsqlite3
- luajitPackages.luacov-reporter-lcov
- luajitPackages.md5
- luajitPackages.nginx-lua-prometheus
- luajitPackages.utf8
- olympus
- olympus-unwrapped
- rizu

---

Error logs: `x86_64-linux`

lua53Packages.enet
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }

enet 1.2-1 depends on lua &gt;= 5.1 (5.3-1 provided by VM: success)
gcc -O2 -fPIC -I/nix/store/p631i09lkz0qf2zfyr59dmfrzsmdcg4z-lua-5.3.6/include -c enet.c -o enet.o -I/nix/store/az1pa3jvrpscbwd1r1giwiyjccqw9bg3-enet-1.3.18/include
enet.c: In function &#x27;read_packet&#x27;:
enet.c:193:31: error: implicit declaration of function &#x27;luaL_checkint&#x27;; did you mean &#x27;luaL_checkany&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  193 |                 *channel_id = luaL_checkint(l, idx+1);
      |                               ^~~~~~~~~~~~~
      |                               luaL_checkany

Error: Build error: Failed compiling object enet.o</pre>

lua54Packages.enet
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }

enet 1.2-1 depends on lua &gt;= 5.1 (5.4-1 provided by VM: success)
gcc -O2 -fPIC -I/nix/store/0rgls8s4s5xgnvxv0ffr4ds8859nlhqg-lua-5.4.7/include -c enet.c -o enet.o -I/nix/store/az1pa3jvrpscbwd1r1giwiyjccqw9bg3-enet-1.3.18/include
enet.c: In function &#x27;read_packet&#x27;:
enet.c:193:31: error: implicit declaration of function &#x27;luaL_checkint&#x27;; did you mean &#x27;luaL_checkany&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  193 |                 *channel_id = luaL_checkint(l, idx+1);
      |                               ^~~~~~~~~~~~~
      |                               luaL_checkany
enet.c: In function &#x27;luaopen_enet&#x27;:
enet.c:782:9: error: implicit declaration of function &#x27;luaL_register&#x27;; did you mean &#x27;lua_register&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  782 |         luaL_register(l, NULL, enet_host_funcs);
      |         ^~~~~~~~~~~~~
      |         lua_register

Error: Build error: Failed compiling object enet.o</pre>

lua55Packages.enet
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }

enet 1.2-1 depends on lua &gt;= 5.1 (5.5-1 provided by VM: success)
gcc -O2 -fPIC -I/nix/store/lwxiq3rb8l3sz1q83xwnrb2zd8fzfxp0-lua-5.5.0/include -c enet.c -o enet.o -I/nix/store/az1pa3jvrpscbwd1r1giwiyjccqw9bg3-enet-1.3.18/include
enet.c: In function &#x27;read_packet&#x27;:
enet.c:193:31: error: implicit declaration of function &#x27;luaL_checkint&#x27;; did you mean &#x27;luaL_checkany&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  193 |                 *channel_id = luaL_checkint(l, idx+1);
      |                               ^~~~~~~~~~~~~
      |                               luaL_checkany
enet.c: In function &#x27;luaopen_enet&#x27;:
enet.c:782:9: error: implicit declaration of function &#x27;luaL_register&#x27;; did you mean &#x27;lua_register&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  782 |         luaL_register(l, NULL, enet_host_funcs);
      |         ^~~~~~~~~~~~~
      |         lua_register

Error: Build error: Failed compiling object enet.o</pre>

lua55Packages.utf8
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }

utf8 1.3-0 depends on lua &gt;= 5.1 (5.5-1 provided by VM: success)
gcc -O2 -fPIC -I/nix/store/lwxiq3rb8l3sz1q83xwnrb2zd8fzfxp0-lua-5.5.0/include -c lutf8lib.c -o lutf8lib.o
lutf8lib.c: In function &#x27;utf8_encode&#x27;:
lutf8lib.c:32:3: error: implicit declaration of function &#x27;lua_assert&#x27;; did you mean &#x27;lua_insert&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
   32 |   lua_assert(x &lt;= UTF8_MAX);
      |   ^~~~~~~~~~
      |   lua_insert

Error: Build error: Failed compiling object lutf8lib.o</pre>

---
### `aarch64-linux`

  :x: 5 packages failed to build:

- lua53Packages.enet
- lua54Packages.enet
- lua55Packages.enet
- lua55Packages.utf8
- rizu

  :white_check_mark: 44 packages built:

- libbassopus
- lua51Packages.bcrypt
- lua51Packages.enet
- lua51Packages.etlua
- lua51Packages.lsqlite3
- lua51Packages.luacov-reporter-lcov
- lua51Packages.md5
- lua51Packages.nginx-lua-prometheus
- lua51Packages.utf8
- luaPackages.bcrypt (lua52Packages.bcrypt)
- luaPackages.enet (lua52Packages.enet)
- luaPackages.etlua (lua52Packages.etlua)
- luaPackages.lsqlite3 (lua52Packages.lsqlite3)
- luaPackages.luacov-reporter-lcov (lua52Packages.luacov-reporter-lcov)
- luaPackages.md5 (lua52Packages.md5)
- luaPackages.nginx-lua-prometheus (lua52Packages.nginx-lua-prometheus)
- luaPackages.utf8 (lua52Packages.utf8)
- lua53Packages.bcrypt
- lua53Packages.etlua
- lua53Packages.lsqlite3
- lua53Packages.luacov-reporter-lcov
- lua53Packages.md5
- lua53Packages.nginx-lua-prometheus
- lua53Packages.utf8
- lua54Packages.bcrypt
- lua54Packages.etlua
- lua54Packages.lsqlite3
- lua54Packages.luacov-reporter-lcov
- lua54Packages.md5
- lua54Packages.nginx-lua-prometheus
- lua54Packages.utf8
- lua55Packages.bcrypt
- lua55Packages.etlua
- lua55Packages.luacov-reporter-lcov
- lua55Packages.md5
- lua55Packages.nginx-lua-prometheus
- luajitPackages.bcrypt
- luajitPackages.enet
- luajitPackages.etlua
- luajitPackages.lsqlite3
- luajitPackages.luacov-reporter-lcov
- luajitPackages.md5
- luajitPackages.nginx-lua-prometheus
- luajitPackages.utf8

---

Error logs: `aarch64-linux`

lua53Packages.enet
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }

enet 1.2-1 depends on lua &gt;= 5.1 (5.3-1 provided by VM: success)
gcc -O2 -fPIC -I/nix/store/kak6546kxcvzw68p44wyx2m9y8iyalyr-lua-5.3.6/include -c enet.c -o enet.o -I/nix/store/x2iiqisr3kzq2l4j3mgga8bcndhaajz4-enet-1.3.18/include
enet.c: In function &#x27;read_packet&#x27;:
enet.c:193:31: error: implicit declaration of function &#x27;luaL_checkint&#x27;; did you mean &#x27;luaL_checkany&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  193 |                 *channel_id = luaL_checkint(l, idx+1);
      |                               ^~~~~~~~~~~~~
      |                               luaL_checkany

Error: Build error: Failed compiling object enet.o</pre>

lua54Packages.enet
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }

enet 1.2-1 depends on lua &gt;= 5.1 (5.4-1 provided by VM: success)
gcc -O2 -fPIC -I/nix/store/jgj95a5yiklla6ril6vcd7jrq92064q5-lua-5.4.7/include -c enet.c -o enet.o -I/nix/store/x2iiqisr3kzq2l4j3mgga8bcndhaajz4-enet-1.3.18/include
enet.c: In function &#x27;read_packet&#x27;:
enet.c:193:31: error: implicit declaration of function &#x27;luaL_checkint&#x27;; did you mean &#x27;luaL_checkany&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  193 |                 *channel_id = luaL_checkint(l, idx+1);
      |                               ^~~~~~~~~~~~~
      |                               luaL_checkany
enet.c: In function &#x27;luaopen_enet&#x27;:
enet.c:782:9: error: implicit declaration of function &#x27;luaL_register&#x27;; did you mean &#x27;lua_register&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  782 |         luaL_register(l, NULL, enet_host_funcs);
      |         ^~~~~~~~~~~~~
      |         lua_register

Error: Build error: Failed compiling object enet.o</pre>

lua55Packages.enet
<pre>Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }

enet 1.2-1 depends on lua &gt;= 5.1 (5.5-1 provided by VM: success)
gcc -O2 -fPIC -I/nix/store/59bnnrfi3yyai717s0dsr2rp6yf9jyk9-lua-5.5.0/include -c enet.c -o enet.o -I/nix/store/x2iiqisr3kzq2l4j3mgga8bcndhaajz4-enet-1.3.18/include
enet.c: In function &#x27;read_packet&#x27;:
enet.c:193:31: error: implicit declaration of function &#x27;luaL_checkint&#x27;; did you mean &#x27;luaL_checkany&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  193 |                 *channel_id = luaL_checkint(l, idx+1);
      |                               ^~~~~~~~~~~~~
      |                               luaL_checkany
enet.c: In function &#x27;luaopen_enet&#x27;:
enet.c:782:9: error: implicit declaration of function &#x27;luaL_register&#x27;; did you mean &#x27;lua_register&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
  782 |         luaL_register(l, NULL, enet_host_funcs);
      |         ^~~~~~~~~~~~~
      |         lua_register

Error: Build error: Failed compiling object enet.o</pre>

lua55Packages.utf8
<pre>@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;patchPhase&quot; }
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;updateAutotoolsGnuConfigScriptsPhase&quot; }
Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }

utf8 1.3-0 depends on lua &gt;= 5.1 (5.5-1 provided by VM: success)
gcc -O2 -fPIC -I/nix/store/59bnnrfi3yyai717s0dsr2rp6yf9jyk9-lua-5.5.0/include -c lutf8lib.c -o lutf8lib.o
lutf8lib.c: In function &#x27;utf8_encode&#x27;:
lutf8lib.c:32:3: error: implicit declaration of function &#x27;lua_assert&#x27;; did you mean &#x27;lua_insert&#x27;? [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wimplicit-function-declaration-Wimplicit-function-declaration8;;]
   32 |   lua_assert(x &lt;= UTF8_MAX);
      |   ^~~~~~~~~~
      |   lua_insert

Error: Build error: Failed compiling object lutf8lib.o</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- lua53Packages.enet
- lua54Packages.enet
- lua55Packages.enet
- lua55Packages.utf8

  :white_check_mark: 44 packages built:

- lua51Packages.bcrypt
- lua51Packages.enet
- lua51Packages.etlua
- lua51Packages.lsqlite3
- lua51Packages.luacov-reporter-lcov
- lua51Packages.md5
- lua51Packages.nginx-lua-prometheus
- lua51Packages.utf8
- luaPackages.bcrypt (lua52Packages.bcrypt)
- luaPackages.enet (lua52Packages.enet)
- luaPackages.etlua (lua52Packages.etlua)
- luaPackages.lsqlite3 (lua52Packages.lsqlite3)
- luaPackages.luacov-reporter-lcov (lua52Packages.luacov-reporter-lcov)
- luaPackages.md5 (lua52Packages.md5)
- luaPackages.nginx-lua-prometheus (lua52Packages.nginx-lua-prometheus)
- luaPackages.utf8 (lua52Packages.utf8)
- lua53Packages.bcrypt
- lua53Packages.etlua
- lua53Packages.lsqlite3
- lua53Packages.luacov-reporter-lcov
- lua53Packages.md5
- lua53Packages.nginx-lua-prometheus
- lua53Packages.utf8
- lua54Packages.bcrypt
- lua54Packages.etlua
- lua54Packages.lsqlite3
- lua54Packages.luacov-reporter-lcov
- lua54Packages.md5
- lua54Packages.nginx-lua-prometheus
- lua54Packages.utf8
- lua55Packages.bcrypt
- lua55Packages.etlua
- lua55Packages.luacov-reporter-lcov
- lua55Packages.md5
- lua55Packages.nginx-lua-prometheus
- luajitPackages.bcrypt
- luajitPackages.enet
- luajitPackages.etlua
- luajitPackages.lsqlite3
- luajitPackages.luacov-reporter-lcov
- luajitPackages.md5
- luajitPackages.nginx-lua-prometheus
- luajitPackages.utf8
- olympus-unwrapped

---

Error logs: `x86_64-darwin`

lua53Packages.enet
<pre>  558 |                 enet_uint32 interval = luaL_checkint(l, 2);
      |                                        ^
enet.c:576:44: error: call to undeclared function &#x27;luaL_checkint&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  576 |                         if (!lua_isnil(l, 4)) timeout_maximum = luaL_checkint(l, 4);
      |                                                                 ^
enet.c:595:41: error: call to undeclared function &#x27;luaL_checkint&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  595 |         enet_uint32 data = lua_gettop(l) &gt; 1 ? luaL_checkint(l, 2) : 0;
      |                                                ^
enet.c:603:41: error: call to undeclared function &#x27;luaL_checkint&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  603 |         enet_uint32 data = lua_gettop(l) &gt; 1 ? luaL_checkint(l, 2) : 0;
      |                                                ^
enet.c:611:41: error: call to undeclared function &#x27;luaL_checkint&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  611 |         enet_uint32 data = lua_gettop(l) &gt; 1 ? luaL_checkint(l, 2) : 0;
      |                                                ^
enet.c:687:16: error: call to undeclared function &#x27;luaL_checkint&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  687 |                 channel_id = luaL_checkint(l, 2);
      |                              ^
16 errors generated.

Error: Build error: Failed compiling object enet.o</pre>

lua54Packages.enet
<pre>  576 |                         if (!lua_isnil(l, 4)) timeout_maximum = luaL_checkint(l, 4);
      |                                                                 ^
enet.c:595:41: error: call to undeclared function &#x27;luaL_checkint&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  595 |         enet_uint32 data = lua_gettop(l) &gt; 1 ? luaL_checkint(l, 2) : 0;
      |                                                ^
enet.c:603:41: error: call to undeclared function &#x27;luaL_checkint&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  603 |         enet_uint32 data = lua_gettop(l) &gt; 1 ? luaL_checkint(l, 2) : 0;
      |                                                ^
enet.c:611:41: error: call to undeclared function &#x27;luaL_checkint&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  611 |         enet_uint32 data = lua_gettop(l) &gt; 1 ? luaL_checkint(l, 2) : 0;
      |                                                ^
enet.c:687:16: error: call to undeclared function &#x27;luaL_checkint&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  687 |                 channel_id = luaL_checkint(l, 2);
      |                              ^
enet.c:782:2: error: call to undeclared function &#x27;luaL_register&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  782 |         luaL_register(l, NULL, enet_host_funcs);
      |         ^
17 errors generated.

Error: Build error: Failed compiling object enet.o</pre>

lua55Packages.utf8
<pre>Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }

utf8 1.3-0 depends on lua &gt;= 5.1 (5.5-1 provided by VM: success)
env MACOSX_DEPLOYMENT_TARGET=11.0 clang -O2 -fPIC -I/nix/store/rrnfwi3mr12xzq9b62gk93wi1v94js59-lua-5.5.0/include -c lutf8lib.c -o lutf8lib.o
lutf8lib.c:32:3: error: call to undeclared function &#x27;lua_assert&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
   32 |   lua_assert(x &lt;= UTF8_MAX);
      |   ^
lutf8lib.c:32:3: note: did you mean &#x27;lua_rawset&#x27;?
/nix/store/rrnfwi3mr12xzq9b62gk93wi1v94js59-lua-5.5.0/include/lua.h:283:16: note: &#x27;lua_rawset&#x27; declared here
  283 | LUA_API void  (lua_rawset) (lua_State *L, int idx);
      |                ^
1 error generated.

Error: Build error: Failed compiling object lutf8lib.o</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 4 packages failed to build:

- lua53Packages.enet
- lua54Packages.enet
- lua55Packages.enet
- lua55Packages.utf8

  :white_check_mark: 43 packages built:

- lua51Packages.bcrypt
- lua51Packages.enet
- lua51Packages.etlua
- lua51Packages.lsqlite3
- lua51Packages.luacov-reporter-lcov
- lua51Packages.md5
- lua51Packages.nginx-lua-prometheus
- lua51Packages.utf8
- luaPackages.bcrypt (lua52Packages.bcrypt)
- luaPackages.enet (lua52Packages.enet)
- luaPackages.etlua (lua52Packages.etlua)
- luaPackages.lsqlite3 (lua52Packages.lsqlite3)
- luaPackages.luacov-reporter-lcov (lua52Packages.luacov-reporter-lcov)
- luaPackages.md5 (lua52Packages.md5)
- luaPackages.nginx-lua-prometheus (lua52Packages.nginx-lua-prometheus)
- luaPackages.utf8 (lua52Packages.utf8)
- lua53Packages.bcrypt
- lua53Packages.etlua
- lua53Packages.lsqlite3
- lua53Packages.luacov-reporter-lcov
- lua53Packages.md5
- lua53Packages.nginx-lua-prometheus
- lua53Packages.utf8
- lua54Packages.bcrypt
- lua54Packages.etlua
- lua54Packages.lsqlite3
- lua54Packages.luacov-reporter-lcov
- lua54Packages.md5
- lua54Packages.nginx-lua-prometheus
- lua54Packages.utf8
- lua55Packages.bcrypt
- lua55Packages.etlua
- lua55Packages.luacov-reporter-lcov
- lua55Packages.md5
- lua55Packages.nginx-lua-prometheus
- luajitPackages.bcrypt
- luajitPackages.enet
- luajitPackages.etlua
- luajitPackages.lsqlite3
- luajitPackages.luacov-reporter-lcov
- luajitPackages.md5
- luajitPackages.nginx-lua-prometheus
- luajitPackages.utf8

---

Error logs: `aarch64-darwin`

lua53Packages.enet
<pre>  558 |                 enet_uint32 interval = luaL_checkint(l, 2);
      |                                        ^
enet.c:576:44: error: call to undeclared function &#x27;luaL_checkint&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  576 |                         if (!lua_isnil(l, 4)) timeout_maximum = luaL_checkint(l, 4);
      |                                                                 ^
enet.c:595:41: error: call to undeclared function &#x27;luaL_checkint&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  595 |         enet_uint32 data = lua_gettop(l) &gt; 1 ? luaL_checkint(l, 2) : 0;
      |                                                ^
enet.c:603:41: error: call to undeclared function &#x27;luaL_checkint&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  603 |         enet_uint32 data = lua_gettop(l) &gt; 1 ? luaL_checkint(l, 2) : 0;
      |                                                ^
enet.c:611:41: error: call to undeclared function &#x27;luaL_checkint&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  611 |         enet_uint32 data = lua_gettop(l) &gt; 1 ? luaL_checkint(l, 2) : 0;
      |                                                ^
enet.c:687:16: error: call to undeclared function &#x27;luaL_checkint&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  687 |                 channel_id = luaL_checkint(l, 2);
      |                              ^
16 errors generated.

Error: Build error: Failed compiling object enet.o</pre>

lua54Packages.enet
<pre>  576 |                         if (!lua_isnil(l, 4)) timeout_maximum = luaL_checkint(l, 4);
      |                                                                 ^
enet.c:595:41: error: call to undeclared function &#x27;luaL_checkint&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  595 |         enet_uint32 data = lua_gettop(l) &gt; 1 ? luaL_checkint(l, 2) : 0;
      |                                                ^
enet.c:603:41: error: call to undeclared function &#x27;luaL_checkint&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  603 |         enet_uint32 data = lua_gettop(l) &gt; 1 ? luaL_checkint(l, 2) : 0;
      |                                                ^
enet.c:611:41: error: call to undeclared function &#x27;luaL_checkint&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  611 |         enet_uint32 data = lua_gettop(l) &gt; 1 ? luaL_checkint(l, 2) : 0;
      |                                                ^
enet.c:687:16: error: call to undeclared function &#x27;luaL_checkint&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  687 |                 channel_id = luaL_checkint(l, 2);
      |                              ^
enet.c:782:2: error: call to undeclared function &#x27;luaL_register&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
  782 |         luaL_register(l, NULL, enet_host_funcs);
      |         ^
17 errors generated.

Error: Build error: Failed compiling object enet.o</pre>

lua55Packages.utf8
<pre>Running phase: configurePhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;configurePhase&quot; }
Running phase: buildPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;buildPhase&quot; }
Running phase: installPhase
@nix { &quot;action&quot;: &quot;setPhase&quot;, &quot;phase&quot;: &quot;installPhase&quot; }

utf8 1.3-0 depends on lua &gt;= 5.1 (5.5-1 provided by VM: success)
env MACOSX_DEPLOYMENT_TARGET=11.0 clang -O2 -fPIC -I/nix/store/qci04jzqjz78bcsq0if8phb6ixbz7jy6-lua-5.5.0/include -c lutf8lib.c -o lutf8lib.o
lutf8lib.c:32:3: error: call to undeclared function &#x27;lua_assert&#x27;; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
   32 |   lua_assert(x &lt;= UTF8_MAX);
      |   ^
lutf8lib.c:32:3: note: did you mean &#x27;lua_rawset&#x27;?
/nix/store/qci04jzqjz78bcsq0if8phb6ixbz7jy6-lua-5.5.0/include/lua.h:283:16: note: &#x27;lua_rawset&#x27; declared here
  283 | LUA_API void  (lua_rawset) (lua_State *L, int idx);
      |                ^
1 error generated.

Error: Build error: Failed compiling object lutf8lib.o</pre>
