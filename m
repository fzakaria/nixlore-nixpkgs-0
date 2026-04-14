From: "matteo-pacini" <matteo-pacini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] open-watcom-v2-unwrapped: 0-unstable-2025-11-15 -> 0-unstable-2026-04-11, disable strictflexarrays1 to fix build
Date: Tue, 14 Apr 2026 02:48:34 +0000
Message-ID: <509090.c4240987493@nixpkgs.nixlore.dev>
In-Reply-To: <509090@nixpkgs.nixlore.dev>
References: <509090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509090#issuecomment-4240987493
X-GitHub-Login: matteo-pacini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 509090`
Commit: [`a3c0e284c642b59ace415924ff7ccbe960762881`](https://github.com/NixOS/nixpkgs/commit/a3c0e284c642b59ace415924ff7ccbe960762881) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a3c0e284c642b59ace415924ff7ccbe960762881..pull/509090/head))
Merge: [`0f7d095c4940b1e7c6ef3e8555609c3cbab9506a`](https://github.com/NixOS/nixpkgs/commit/0f7d095c4940b1e7c6ef3e8555609c3cbab9506a)

Logs: https://github.com/matteo-pacini/nixpkgs-review-gha/actions/runs/24368927930

---
### `x86_64-linux`

  :white_check_mark: 4 packages built:

- open-watcom-v2
- open-watcom-v2-full
- open-watcom-v2-full-unwrapped
- open-watcom-v2-unwrapped

---
### `aarch64-linux`

  :white_check_mark: 4 packages built:

- open-watcom-v2
- open-watcom-v2-full
- open-watcom-v2-full-unwrapped
- open-watcom-v2-unwrapped

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- open-watcom-v2-full
- open-watcom-v2-full-unwrapped

  :white_check_mark: 2 packages built:

- open-watcom-v2
- open-watcom-v2-unwrapped

---

Error logs: `x86_64-darwin`

open-watcom-v2-full-unwrapped
<pre>c++ strpool.obj
c++ chfile.obj
c++ chbffile.obj
c++ cmdparse.obj
c++ elffile.obj
c++ mempool.obj
c++ util.obj
c++ wtime.obj
c++ brmem.obj
cl wbrg.exe
====== 02:47:28 /nix/build/nix-5244-2453395301/source/bld/browser/nt386 =======
BOOK : wbrw
wgml wbrw.gh
Segmentation fault
Error(E42): Last command making (run_wgml;compile_gml_to_xxx;wbrw.gh) returned a bad status
Error(E02): Make execution terminated
Error(E42): Last command making (../../../docs/nt/wbrw.gh) returned a bad status
Error(E02): Make execution terminated
&lt;pmake -d build          -h&gt; =&gt; non-zero return: 512
Build failed</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- open-watcom-v2-full
- open-watcom-v2-full-unwrapped

  :white_check_mark: 2 packages built:

- open-watcom-v2
- open-watcom-v2-unwrapped

---

Error logs: `aarch64-darwin`

open-watcom-v2-full-unwrapped
<pre>	7   AppKit                              0x00000001a1ba3c14 +[NSAppearance appearanceNamed:] + 32
	8   AppKit                              0x00000001a1ba3264 -[NSSystemAppearanceProxy init] + 124
	9   AppKit                              0x00000001a1ba31d8 __38+[NSSystemAppearanceProxy systemProxy]_block_invoke + 24
	10  libdispatch.dylib                   0x000000019da2d85c _dispatch_client_callout + 16
	11  libdispatch.dylib                   0x000000019da16a28 _dispatch_once_callout + 32
	12  AppKit                              0x00000001a1ba31b4 +[NSSystemAppearanceProxy systemProxy] + 60
	13  AppKit                              0x00000001a1ba3144 -[NSApplication(NSApplicationAppearance_Internal) _registerForAppearanceNotifications] + 32
	14  AppKit                              0x00000001a1ba0d9c -[NSApplication init] + 908
	15  AppKit                              0x00000001a1ba0844 +[NSApplication sharedApplication] + 128
	16  dosbox                              0x000000010451e258 main + 288
	17  dyld                                0x000000019d82ab98 start + 6076
)
libc++abi: terminating due to uncaught exception of type NSException
Abort
Error(E42): Last command making (run_wgml;compile_gml_to_xxx;wbrw.gh) returned a bad status
Error(E02): Make execution terminated
Error(E42): Last command making (../../../docs/nt/wbrw.gh) returned a bad status
Error(E02): Make execution terminated
&lt;pmake -d build          -h&gt; =&gt; non-zero return: 512
Build failed</pre>
