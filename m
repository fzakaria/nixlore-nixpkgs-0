From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvi: 7.6.31 -> 7.7.32
Date: Tue, 18 Nov 2025 01:23:24 +0000
Message-ID: <461594.c3544628017@nixpkgs.nixlore.dev>
In-Reply-To: <461594@nixpkgs.nixlore.dev>
References: <461594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461594#issuecomment-3544628017
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 461594`
Commit: [`0aa2d18b2a487e65e77f7dc3d22eeea895f7ab66`](https://github.com/NixOS/nixpkgs/commit/0aa2d18b2a487e65e77f7dc3d22eeea895f7ab66) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/0aa2d18b2a487e65e77f7dc3d22eeea895f7ab66..pull/461594/head))
Merge: [`8653cdfe74c2564a610f68a146965f0cad711d58`](https://github.com/NixOS/nixpkgs/commit/8653cdfe74c2564a610f68a146965f0cad711d58)

Logs: https://github.com/Aleksanaa/nixpkgs-review-gha/actions/runs/19450359645

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- openvi

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- openvi

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- openvi

---

Error logs: `x86_64-darwin`

openvi
<pre>	clang:	                             cl/cl_funcs.o

	clang:	                              cl/cl_main.o

	clang:	                              cl/cl_read.o
In file included from cl/cl_read.c:23:
In file included from /nix/store/wlv1cp7p1fiapvsr7izvqry65zxxxhxr-ncurses-6.5-dev/include/curses.h:471:
/nix/store/shi5b7d230hl599fi8arj9q2czlv6iw4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/wchar.h:202:42: error: expected function body after function declarator
  202 | size_t  wIn file included from cl/cl_main.c:21c:
sIn file included from n/nix/store/wlv1cp7p1fiapvsr7izvqry65zxxxhxr-ncurses-6.5-dev/include/curses.hl:e471n:
(co/nix/store/shi5b7d230hl599fi8arj9q2czlv6iw4-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/wchar.hns:t202: 42w:c har_t *, size_terror: ) __pexpected function body after function declaratorure
 __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_4_3);
      |                                          ^
  202 | size_t  wcsnlen(const wchar_t *, size_t) __pure __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_4_3);
      |                                          ^
1 error generated.
1 error generated.
make: *** [GNUmakefile:545: cl/cl_read.o] Error 1
make: *** Waiting for unfinished jobs....
make: *** [GNUmakefile:545: cl/cl_main.o] Error 1</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- openvi

---

Error logs: `aarch64-darwin`

openvi
<pre>	clang:	                             cl/cl_funcs.o

	clang:	                              cl/cl_main.o

	clang:	                              cl/cl_read.o
In file included from cl/cl_read.c:23:
In file included from /nix/store/03vkgmpm7s73mwkagamp9rqj655f7nzi-ncurses-6.5-dev/include/curses.h:471:
/nix/store/rrjy7x4jpxp92gs1prpbg79ng0mcl5hj-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/wchar.h:202:42: error: expected function body after function declarator
  202 | size_t  wcsnlen(const wchar_t *, size_t) __pure __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_4_3);
      |                                          ^
In file included from cl/cl_main.c:21:
In file included from /nix/store/03vkgmpm7s73mwkagamp9rqj655f7nzi-ncurses-6.5-dev/include/curses.h:471:
/nix/store/rrjy7x4jpxp92gs1prpbg79ng0mcl5hj-apple-sdk-14.4/Platforms/MacOSX.platform/Developer/SDKs/MacOSX.sdk/usr/include/wchar.h:202:42: error: expected function body after function declarator
  202 | size_t  wcsnlen(const wchar_t *, size_t) __pure __OSX_AVAILABLE_STARTING(__MAC_10_7, __IPHONE_4_3);
      |                                          ^
11 error error generated generated.
.
make: *** [GNUmakefile:544: cl/cl_main.o] Error 1
make: *** Waiting for unfinished jobs....
make: *** [GNUmakefile:544: cl/cl_read.o] Error 1</pre>
