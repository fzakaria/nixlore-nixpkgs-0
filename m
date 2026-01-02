From: "StarryReverie" <StarryReverie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nethack{,-x11}: fix build with GCC 15
Date: Fri, 02 Jan 2026 05:35:44 +0000
Message-ID: <476119.c3704496212@nixpkgs.nixlore.dev>
In-Reply-To: <476119@nixpkgs.nixlore.dev>
References: <476119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476119#issuecomment-3704496212
X-GitHub-Login: StarryReverie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476119`
Commit: [`3f940f730ea63058bf8f5a8f690c73435e450372`](https://github.com/NixOS/nixpkgs/commit/3f940f730ea63058bf8f5a8f690c73435e450372) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/3f940f730ea63058bf8f5a8f690c73435e450372..pull/476119/head))
Merge: [`bb3fd3c3ff8f10ba0a524d9ef5a520a4ecc87ff0`](https://github.com/NixOS/nixpkgs/commit/bb3fd3c3ff8f10ba0a524d9ef5a520a4ecc87ff0)

Logs: https://github.com/StarryReverie/nixpkgs-review-gha/actions/runs/20651378417

---
### `x86_64-linux`

  :x: 1 package failed to build:

- nethack-x11

  :white_check_mark: 2 packages built:

- nethack
- nethack-qt

---

Error logs: `x86_64-linux`

nethack-x11
<pre>  178 | {
      | ^
In file included from ../include/xwindowp.h:8,
                 from ../win/X11/Window.c:32:
../include/xwindow.h:80:13: error: prototype declaration
   80 | extern Font WindowFont(/* Widget */);
      |             ^~~~~~~~~~
../win/X11/Window.c: In function &#x27;WindowFontStruct&#x27;:
../win/X11/Window.c:183:1: warning: old-style function definition [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition8;;]
  183 | WindowFontStruct(w)
      | ^~~~~~~~~~~~~~~~
../win/X11/Window.c:185:1: error: number of arguments doesn&#x27;t match prototype
  185 | {
      | ^
../include/xwindow.h:79:21: error: prototype declaration
   79 | extern XFontStruct *WindowFontStruct(/* Widget */);
      |                     ^~~~~~~~~~~~~~~~
make[1]: *** [Makefile:868: Window.o] Error 1
make[1]: Leaving directory &#x27;/build/NetHack-3.6.7/src&#x27;
make: *** [Makefile:155: nethack] Error 2</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- nethack-x11

  :white_check_mark: 2 packages built:

- nethack
- nethack-qt

---

Error logs: `aarch64-linux`

nethack-x11
<pre>  178 | {
      | ^
In file included from ../include/xwindowp.h:8,
                 from ../win/X11/Window.c:32:
../include/xwindow.h:80:13: error: prototype declaration
   80 | extern Font WindowFont(/* Widget */);
      |             ^~~~~~~~~~
../win/X11/Window.c: In function &#x27;WindowFontStruct&#x27;:
../win/X11/Window.c:183:1: warning: old-style function definition [8;;https://gcc.gnu.org/onlinedocs/gcc-15.2.0/gcc/Warning-Options.html#index-Wno-old-style-definition-Wold-style-definition8;;]
  183 | WindowFontStruct(w)
      | ^~~~~~~~~~~~~~~~
../win/X11/Window.c:185:1: error: number of arguments doesn&#x27;t match prototype
  185 | {
      | ^
../include/xwindow.h:79:21: error: prototype declaration
   79 | extern XFontStruct *WindowFontStruct(/* Widget */);
      |                     ^~~~~~~~~~~~~~~~
make[1]: *** [Makefile:868: Window.o] Error 1
make[1]: Leaving directory &#x27;/build/NetHack-3.6.7/src&#x27;
make: *** [Makefile:155: nethack] Error 2</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- nethack

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 1 package built:

- nethack
