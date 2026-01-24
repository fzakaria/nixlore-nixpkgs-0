From: "saltrocks" <saltrocks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_rootbar:_unstable-2020-11-13_=E2=86=92_unstable?= =?utf-8?q?-2024-08-07?=
Date: Sat, 24 Jan 2026 14:26:59 +0000
Message-ID: <483371.c3794745070@nixpkgs.nixlore.dev>
In-Reply-To: <483371@nixpkgs.nixlore.dev>
References: <483371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483371#issuecomment-3794745070
X-GitHub-Login: saltrocks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 483371`
Commit: `1fdc88cd37779be2ef9747e6765e2bcf4b498cb6`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- rootbar

---

Error logs: `x86_64-linux`

rootbar
<pre>../src/bar.c:66:13: note: &#x27;nop&#x27; declared here
   66 | static void nop() {}
      |             ^~~
[19/23] Compiling C object rootbar.p/plugins_workspace.c.o
[20/23] Compiling C object rootbar.p/plugins_mpris.c.o
[21/23] Compiling C object rootbar.p/plugins_image.c.o
../plugins/image.c: In function &#x27;image_watch&#x27;:
../plugins/image.c:61:17: warning: ignoring return value of &#x27;read&#x27; declared with attribute &#x27;warn_unused_result&#x27; [-Wunused-result]
   61 |                 read(fd, &amp;event, sizeof(event));
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
[22/23] Compiling C object rootbar.p/src_main.c.o
../src/main.c: In function &#x27;watch_css&#x27;:
../src/main.c:185:17: warning: ignoring return value of &#x27;read&#x27; declared with attribute &#x27;warn_unused_result&#x27; [-Wunused-result]
  185 |                 read(fd, &amp;event, sizeof(event));
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
../src/main.c: In function &#x27;reload_css&#x27;:
../src/main.c:77:17: warning: ignoring return value of &#x27;fread&#x27; declared with attribute &#x27;warn_unused_result&#x27; [-Wunused-result]
   77 |                 fread(data, 1, size, file);
      |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~
ninja: build stopped: subcommand failed.</pre>
