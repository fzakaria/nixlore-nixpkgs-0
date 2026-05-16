From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [25.11] libmodsecurity: 3.0.14 -> 3.0.15
Date: Sat, 16 May 2026 12:05:26 +0000
Message-ID: <520873.c4466794707@nixpkgs.nixlore.dev>
In-Reply-To: <520873@nixpkgs.nixlore.dev>
References: <520873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520873#issuecomment-4466794707
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 520873`
Commit: [`122bd60cf5c4e6c0f75df4b5ac22a935f7d10d8a`](https://github.com/NixOS/nixpkgs/commit/122bd60cf5c4e6c0f75df4b5ac22a935f7d10d8a) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/122bd60cf5c4e6c0f75df4b5ac22a935f7d10d8a..pull/520873/head))
Merge: [`a87d4a3b78f9522dcf87e7a82dc98269e9fff281`](https://github.com/NixOS/nixpkgs/commit/a87d4a3b78f9522dcf87e7a82dc98269e9fff281)

Logs: https://github.com/Hythera/nixpkgs-review-gha/actions/runs/25961040107

---
### `x86_64-linux`

  :white_check_mark: 3 packages built:

- libmodsecurity
- libmodsecurity.dev
- tengine

---
### `aarch64-linux`

  :white_check_mark: 3 packages built:

- libmodsecurity
- libmodsecurity.dev
- tengine

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- tengine

  :white_check_mark: 2 packages built:

- libmodsecurity
- libmodsecurity.dev

---

Error logs: `x86_64-darwin`

tengine
<pre>clang -c -pipe  -O -Wall -Wextra -Wpointer-arith -Wconditional-uninitialized -Wno-unused-parameter -Wno-deprecated-declarations -Werror -g  -I src/core -I src/event -I src/event/modules -I src/os/unix -I src/proc -I /nix/store/2ysp5ichpccf4lv1wp2qcwz0bmm840f1-rtmp -I /usr/include/libxml2 -I objs -I src/http -I src/http/modules -I src/http/v2 \
	-o objs/src/http/v2/ngx_http_v2_filter_module.o \
	src/http/v2/ngx_http_v2_filter_module.c
clang -c -pipe  -O -Wall -Wextra -Wpointer-arith -Wconditional-uninitialized -Wno-unused-parameter -Wno-deprecated-declarations -Werror -g  -I src/core -I src/event -I src/event/modules -I src/os/unix -I src/proc -I /nix/store/2ysp5ichpccf4lv1wp2qcwz0bmm840f1-rtmp -I /usr/include/libxml2 -I objs -I src/http -I src/http/modules -I src/http/v2 \
	-o objs/src/http/modules/ngx_http_range_filter_module.o \
	src/http/modules/ngx_http_range_filter_module.c
clang -c -pipe  -O -Wall -Wextra -Wpointer-arith -Wconditional-uninitialized -Wno-unused-parameter -Wno-deprecated-declarations -Werror -g  -I src/core -I src/event -I src/event/modules -I src/os/unix -I src/proc -I /nix/store/2ysp5ichpccf4lv1wp2qcwz0bmm840f1-rtmp -I /usr/include/libxml2 -I objs -I src/http -I src/http/modules -I src/http/v2 \
	-o objs/src/http/modules/ngx_http_gzip_filter_module.o \
	src/http/modules/ngx_http_gzip_filter_module.c
src/http/v2/ngx_http_v2_filter_module.c:152:36: error: initializer-string for character array is too long, array size is 6 but initializer has size 7 (including the null terminating character); did you mean to use the &#x27;nonstring&#x27; attribute? [-Werror,-Wunterminated-string-initialization]
  152 |     static const u_char nginx[6] = &quot;\x85\xde\x5a\xa6\x35\x45&quot;;
      |                                    ^~~~~~~~~~~~~~~~~~~~~~~~~~
src/http/v2/ngx_http_v2_filter_module.c:158:9: error: initializer-string for character array is too long, array size is 12 but initializer has size 13 (including the null terminating character); did you mean to use the &#x27;nonstring&#x27; attribute? [-Werror,-Wunterminated-string-initialization]
  158 |         &quot;\x8b\x84\x84\x2d\x69\x5b\x05\x44\x3c\x86\xaa\x6f&quot;;
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
2 errors generated.
make[1]: *** [objs/Makefile:1252: objs/src/http/v2/ngx_http_v2_filter_module.o] Error 1
make[1]: *** Waiting for unfinished jobs....
make[1]: Leaving directory &#x27;/nix/build/nix-23331-2185953154/source&#x27;
make: *** [Makefile:10: build] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- tengine

  :white_check_mark: 2 packages built:

- libmodsecurity
- libmodsecurity.dev

---

Error logs: `aarch64-darwin`

tengine
<pre>clang -c -pipe  -O -Wall -Wextra -Wpointer-arith -Wconditional-uninitialized -Wno-unused-parameter -Wno-deprecated-declarations -Werror -g  -I src/core -I src/event -I src/event/modules -I src/os/unix -I src/proc -I /nix/store/2ysp5ichpccf4lv1wp2qcwz0bmm840f1-rtmp -I /usr/include/libxml2 -I objs -I src/http -I src/http/modules -I src/http/v2 \
	-o objs/src/http/v2/ngx_http_v2_filter_module.o \
	src/http/v2/ngx_http_v2_filter_module.c
clang -c -pipe  -O -Wall -Wextra -Wpointer-arith -Wconditional-uninitialized -Wno-unused-parameter -Wno-deprecated-declarations -Werror -g  -I src/core -I src/event -I src/event/modules -I src/os/unix -I src/proc -I /nix/store/2ysp5ichpccf4lv1wp2qcwz0bmm840f1-rtmp -I /usr/include/libxml2 -I objs -I src/http -I src/http/modules -I src/http/v2 \
	-o objs/src/http/modules/ngx_http_range_filter_module.o \
	src/http/modules/ngx_http_range_filter_module.c
clang -c -pipe  -O -Wall -Wextra -Wpointer-arith -Wconditional-uninitialized -Wno-unused-parameter -Wno-deprecated-declarations -Werror -g  -I src/core -I src/event -I src/event/modules -I src/os/unix -I src/proc -I /nix/store/2ysp5ichpccf4lv1wp2qcwz0bmm840f1-rtmp -I /usr/include/libxml2 -I objs -I src/http -I src/http/modules -I src/http/v2 \
	-o objs/src/http/modules/ngx_http_gzip_filter_module.o \
	src/http/modules/ngx_http_gzip_filter_module.c
src/http/v2/ngx_http_v2_filter_module.c:152:36: error: initializer-string for character array is too long, array size is 6 but initializer has size 7 (including the null terminating character); did you mean to use the &#x27;nonstring&#x27; attribute? [-Werror,-Wunterminated-string-initialization]
  152 |     static const u_char nginx[6] = &quot;\x85\xde\x5a\xa6\x35\x45&quot;;
      |                                    ^~~~~~~~~~~~~~~~~~~~~~~~~~
src/http/v2/ngx_http_v2_filter_module.c:158:9: error: initializer-string for character array is too long, array size is 12 but initializer has size 13 (including the null terminating character); did you mean to use the &#x27;nonstring&#x27; attribute? [-Werror,-Wunterminated-string-initialization]
  158 |         &quot;\x8b\x84\x84\x2d\x69\x5b\x05\x44\x3c\x86\xaa\x6f&quot;;
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
2 errors generated.
make[1]: *** [objs/Makefile:1252: objs/src/http/v2/ngx_http_v2_filter_module.o] Error 1
make[1]: *** Waiting for unfinished jobs....
make[1]: Leaving directory &#x27;/nix/build/nix-32949-639371699/source&#x27;
make: *** [Makefile:10: build] Error 2</pre>
