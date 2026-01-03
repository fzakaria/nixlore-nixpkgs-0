From: "limwa" <limwa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xdg-user-dirs: 0.18 -> 0.19
Date: Sat, 03 Jan 2026 22:11:31 +0000
Message-ID: <476704.c3707403598@nixpkgs.nixlore.dev>
In-Reply-To: <476704@nixpkgs.nixlore.dev>
References: <476704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476704#issuecomment-3707403598
X-GitHub-Login: limwa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 476704 --package xdg-user-dirs`
Commit: [`1195d5f0afa2591c537f178406479168ce6252d2`](https://github.com/NixOS/nixpkgs/commit/1195d5f0afa2591c537f178406479168ce6252d2) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/1195d5f0afa2591c537f178406479168ce6252d2..pull/476704/head))
Merge: [`32202856720af7e20560e052fb113206c8211685`](https://github.com/NixOS/nixpkgs/commit/32202856720af7e20560e052fb113206c8211685)

Logs: https://github.com/limwa/nixpkgs-review-gha/actions/runs/20683433423

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- xdg-user-dirs

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- xdg-user-dirs

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- xdg-user-dirs

---

Error logs: `x86_64-darwin`

xdg-user-dirs
<pre>/nix/store/ki8qysg11xjwvb0zkh5qwzjarbrcc3g0-libiconv-109.100.2-dev/include/iconv.h:71:41: note: passing argument to parameter here
   71 | size_t  iconv(iconv_t, char ** __restrict,
      |                                          ^
1 warning generated.
[4/89] Generating man/user-dirs.defaults.5 with a custom command
[5/89] Generating man/user-dirs.dirs.5 with a custom command
[6/89] Linking target xdg-user-dir-lookup
[7/89] Linking target xdg-user-dirs-update
FAILED: [code=1] xdg-user-dirs-update
clang  -o xdg-user-dirs-update xdg-user-dirs-update.p/xdg-user-dirs-update.c.o -Wl,-dead_strip_dylibs -Wl,-headerpad_max_install_names
Undefined symbols for architecture x86_64:
  &quot;_iconv&quot;, referenced from:
      _main in xdg-user-dirs-update.c.o
  &quot;_iconv_open&quot;, referenced from:
      _main in xdg-user-dirs-update.c.o
ld: symbol(s) not found for architecture x86_64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
[8/89] Generating man/xdg-user-dir.1 with a custom command
[9/89] Generating man/xdg-user-dirs-update.1 with a custom command
ninja: build stopped: subcommand failed.</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- xdg-user-dirs

---

Error logs: `aarch64-darwin`

xdg-user-dirs
<pre>/nix/store/bcfx704y6djv6swz229kjz76xy9gj6rq-libiconv-109.100.2-dev/include/iconv.h:71:41: note: passing argument to parameter here
   71 | size_t  iconv(iconv_t, char ** __restrict,
      |                                          ^
1 warning generated.
[4/89] Generating man/user-dirs.defaults.5 with a custom command
[5/89] Linking target xdg-user-dir-lookup
[6/89] Generating man/user-dirs.dirs.5 with a custom command
[7/89] Linking target xdg-user-dirs-update
FAILED: [code=1] xdg-user-dirs-update
clang  -o xdg-user-dirs-update xdg-user-dirs-update.p/xdg-user-dirs-update.c.o -Wl,-dead_strip_dylibs -Wl,-headerpad_max_install_names
Undefined symbols for architecture arm64:
  &quot;_iconv&quot;, referenced from:
      _main in xdg-user-dirs-update.c.o
  &quot;_iconv_open&quot;, referenced from:
      _main in xdg-user-dirs-update.c.o
ld: symbol(s) not found for architecture arm64
clang: error: linker command failed with exit code 1 (use -v to see invocation)
[8/89] Generating man/xdg-user-dir.1 with a custom command
[9/89] Generating man/xdg-user-dirs-update.1 with a custom command
ninja: build stopped: subcommand failed.</pre>
