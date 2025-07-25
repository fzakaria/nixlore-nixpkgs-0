From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libmodsecurity: unpin autotools
Date: Fri, 25 Jul 2025 12:37:33 +0000
Message-ID: <427888.c3117629576@nixpkgs.nixlore.dev>
In-Reply-To: <427888@nixpkgs.nixlore.dev>
References: <427888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427888#issuecomment-3117629576
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 427888`
Commit: `98307cbd00cb469fbb4dab1fe64815a4e0bd2396`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- tengine

  :white_check_mark: 2 packages built:

- libmodsecurity
- libmodsecurity.dev

---

Error logs: `aarch64-darwin`

tengine
<pre>	/nix/store/2ysp5ichpccf4lv1wp2qcwz0bmm840f1-rtmp/ngx_rtmp_eval.c
clang -c -pipe  -O -Wall -Wextra -Wpointer-arith -Wconditional-uninitialized -Wno-unused-parameter -Wno-deprecated-declarations -Werror -g   -I src/core -I src/event -I src/event/modules -I src/os/unix -I src/proc -I /nix/store/2ysp5ichpccf4lv1wp2qcwz0bmm840f1-rtmp -I /usr/include/libxml2 -I objs -I src/http -I src/http/modules -I src/http/v2 \
	-o objs/addon/2ysp5ichpccf4lv1wp2qcwz0bmm840f1-rtmp/ngx_rtmp_receive.o \
	/nix/store/2ysp5ichpccf4lv1wp2qcwz0bmm840f1-rtmp/ngx_rtmp_receive.c
clang -c -pipe  -O -Wall -Wextra -Wpointer-arith -Wconditional-uninitialized -Wno-unused-parameter -Wno-deprecated-declarations -Werror -g   -I src/core -I src/event -I src/event/modules -I src/os/unix -I src/proc -I /nix/store/2ysp5ichpccf4lv1wp2qcwz0bmm840f1-rtmp -I /usr/include/libxml2 -I objs -I src/http -I src/http/modules -I src/http/v2 \
	-o objs/addon/2ysp5ichpccf4lv1wp2qcwz0bmm840f1-rtmp/ngx_rtmp_core_module.o \
	/nix/store/2ysp5ichpccf4lv1wp2qcwz0bmm840f1-rtmp/ngx_rtmp_core_module.c
/nix/store/2ysp5ichpccf4lv1wp2qcwz0bmm840f1-rtmp/ngx_rtmp_handler.c:573:48: error: variable 'nbufs' set but not used [-Werror,-Wunused-but-set-variable]
  573 |     ngx_int_t                   hsize, thsize, nbufs;
      |                                                ^
1 error generated.
make[1]: *** [objs/Makefile:1700: objs/addon/2ysp5ichpccf4lv1wp2qcwz0bmm840f1-rtmp/ngx_rtmp_handler.o] Error 1
make[1]: *** Attente des tâches non terminées....
/nix/store/2ysp5ichpccf4lv1wp2qcwz0bmm840f1-rtmp/ngx_rtmp_eval.c:87:25: error: variable 'k' set but not used [-Werror,-Wunused-but-set-variable]
   87 |     ngx_uint_t          k;
      |                         ^
1 error generated.
make[1]: *** [objs/Makefile:1728: objs/addon/2ysp5ichpccf4lv1wp2qcwz0bmm840f1-rtmp/ngx_rtmp_eval.o] Error 1
make[1] : on quitte le répertoire « /nix/var/nix/builds/nix-build-tengine-3.1.0.drv-78136-3105130608/source »
make: *** [Makefile:10: build] Error 2</pre>
