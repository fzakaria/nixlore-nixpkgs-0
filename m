From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fbv: 1.0b -> 1.0c
Date: Sun, 07 Sep 2025 18:36:36 +0000
Message-ID: <440978.c3263962316@nixpkgs.nixlore.dev>
In-Reply-To: <440978@nixpkgs.nixlore.dev>
References: <440978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440978#issuecomment-3263962316
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 440978`
Commit: [`a4250e80b977ce45e7b07ed7c9a2b977b3995240`](https://github.com/NixOS/nixpkgs/commit/a4250e80b977ce45e7b07ed7c9a2b977b3995240) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a4250e80b977ce45e7b07ed7c9a2b977b3995240..pull/440978/head))
Merge: [`42112625db833a53fae5b489d802aafefa461098`](https://github.com/NixOS/nixpkgs/commit/42112625db833a53fae5b489d802aafefa461098)

Logs: https://github.com/UlyssesZh/nixpkgs-review-gha/actions/runs/17532245732

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- fbv

---
### `aarch64-linux`

  :white_check_mark: 1 package built:

- fbv

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- fbv

---

Error logs: `x86_64-darwin`

fbv
<pre>      |         ~
main.c:248:12: note: initialize the variable &#x27;ret&#x27; to silence this warning
  248 |         int c, ret;
      |                   ^
      |                    = 0
clang -Wall -D_GNU_SOURCE   -c -o bmp.o bmp.c
clang -Wall -D_GNU_SOURCE   -c -o fb_display.o fb_display.c
7 warnings generated.
clang -Wall -D_GNU_SOURCE   -c -o vt.o vt.c
fb_display.c:3:10: fatal error: &#x27;linux/fb.h&#x27; file not found
    3 | #include &lt;linux/fb.h&gt;
      |          ^~~~~~~~~~~~
1 error generated.
make: *** [&lt;builtin&gt;: fb_display.o] Error 1
make: *** Waiting for unfinished jobs....
vt.c:13:10: fatal error: &#x27;linux/vt.h&#x27; file not found
   13 | #include &lt;linux/vt.h&gt;
      |          ^~~~~~~~~~~~
1 error generated.
make: *** [&lt;builtin&gt;: vt.o] Error 1</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- fbv

---

Error logs: `aarch64-darwin`

fbv
<pre>      |         ~
main.c:248:12: note: initialize the variable &#x27;ret&#x27; to silence this warning
  248 |         int c, ret;
      |                   ^
      |                    = 0
clang -Wall -D_GNU_SOURCE   -c -o bmp.o bmp.c
clang -Wall -D_GNU_SOURCE   -c -o fb_display.o fb_display.c
7 warnings generated.
clang -Wall -D_GNU_SOURCE   -c -o vt.o vt.c
fb_display.c:3:10: fatal error: &#x27;linux/fb.h&#x27; file not found
    3 | #include &lt;linux/fb.h&gt;
      |          ^~~~~~~~~~~~
1 error generated.
make: *** [&lt;builtin&gt;: fb_display.o] Error 1
make: *** Waiting for unfinished jobs....
vt.c:13:10: fatal error: &#x27;linux/vt.h&#x27; file not found
   13 | #include &lt;linux/vt.h&gt;
      |          ^~~~~~~~~~~~
1 error generated.
make: *** [&lt;builtin&gt;: vt.o] Error 1</pre>
