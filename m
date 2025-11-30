From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pinsel: unstable-2021-09-13 -> 0-unstable-2022-03-27, license is MIT now
Date: Sun, 30 Nov 2025 13:16:54 +0000
Message-ID: <466553.c3592543527@nixpkgs.nixlore.dev>
In-Reply-To: <466553@nixpkgs.nixlore.dev>
References: <466553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466553#issuecomment-3592543527
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 466553`
Commit: [`2cc768e4c4ed6ee1e5e0c94738e58a1335276caa`](https://github.com/NixOS/nixpkgs/commit/2cc768e4c4ed6ee1e5e0c94738e58a1335276caa) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/2cc768e4c4ed6ee1e5e0c94738e58a1335276caa..pull/466553/head))
Merge: [`2a6b2328dbf49a139bda53dc2413df894ce41408`](https://github.com/NixOS/nixpkgs/commit/2a6b2328dbf49a139bda53dc2413df894ce41408)

Logs: https://github.com/acid-bong/nixpkgs-review-gha/actions/runs/19799215011

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- pinsel

---

Error logs: `x86_64-darwin`

pinsel
<pre>clang: warning: -lcairo-gobject: &#x27;linker&#x27; input unused [-Wunused-command-line-argument]
clang: warning: -lcairo: &#x27;linker&#x27; input unused [-Wunused-command-line-argument]
clang: warning: -lgdk_pixbuf-2.0: &#x27;linker&#x27; input unused [-Wunused-command-line-argument]
clang: warning: -llua: &#x27;linker&#x27; input unused [-Wunused-command-line-argument]
clang: warning: -lgio-2.0: &#x27;linker&#x27; input unused [-Wunused-command-line-argument]
clang: warning: -lgobject-2.0: &#x27;linker&#x27; input unused [-Wunused-command-line-argument]
clang: warning: -lglib-2.0: &#x27;linker&#x27; input unused [-Wunused-command-line-argument]
clang: warning: argument unused during compilation: &#x27;-L/nix/store/27dw25yvi6qw4sz7sxkm0p5bsgmfdlyw-lua-5.2.4/lib&#x27; [-Wunused-command-line-argument]
clang: warning: argument unused during compilation: &#x27;-L/nix/store/wvx4pksdkn0l8fxfm859y55bslssgiyi-gtk+3-3.24.51/lib&#x27; [-Wunused-command-line-argument]
clang: warning: argument unused during compilation: &#x27;-L/nix/store/gkfjxmwv2xrdv2iak04h1ldj44qg10ll-at-spi2-core-2.58.1/lib&#x27; [-Wunused-command-line-argument]
clang: warning: argument unused during compilation: &#x27;-L/nix/store/56x7dljphk1xv08h0dza9p2p9ndmy620-glib-2.86.1/lib&#x27; [-Wunused-command-line-argument]
clang: warning: argument unused during compilation: &#x27;-L/nix/store/z2vinhirimh75njgknwxxxz4irmcs1wj-cairo-1.18.4/lib&#x27; [-Wunused-command-line-argument]
clang: warning: argument unused during compilation: &#x27;-L/nix/store/dyd94xznh2rfjq714fm0j5ljjpfghllk-gdk-pixbuf-2.44.4/lib&#x27; [-Wunused-command-line-argument]
clang: warning: argument unused during compilation: &#x27;-L/nix/store/gxr2f0js7pb8ym09l97fgxz5rh7nlz3c-pango-1.57.0/lib&#x27; [-Wunused-command-line-argument]
clang: warning: argument unused during compilation: &#x27;-L/nix/store/wgdfscbdwgzxyirj4fm7scx0ym7yxfvd-harfbuzz-12.1.0/lib&#x27; [-Wunused-command-line-argument]
src/pinsel.c:6:10: fatal error: &#x27;argp.h&#x27; file not found
    6 | #include &lt;argp.h&gt;
      |          ^~~~~~~~
1 error generated.
make: *** [Makefile:24: obj/pinsel.o] Error 1</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- pinsel

---

Error logs: `aarch64-darwin`

pinsel
<pre>clang: warning: -lcairo-gobject: &#x27;linker&#x27; input unused [-Wunused-command-line-argument]
clang: warning: -lcairo: &#x27;linker&#x27; input unused [-Wunused-command-line-argument]
clang: warning: -lgdk_pixbuf-2.0: &#x27;linker&#x27; input unused [-Wunused-command-line-argument]
clang: warning: -llua: &#x27;linker&#x27; input unused [-Wunused-command-line-argument]
clang: warning: -lgio-2.0: &#x27;linker&#x27; input unused [-Wunused-command-line-argument]
clang: warning: -lgobject-2.0: &#x27;linker&#x27; input unused [-Wunused-command-line-argument]
clang: warning: -lglib-2.0: &#x27;linker&#x27; input unused [-Wunused-command-line-argument]
clang: warning: argument unused during compilation: &#x27;-L/nix/store/js4iznnjf19qy3m5nihaz9x6ill5128a-lua-5.2.4/lib&#x27; [-Wunused-command-line-argument]
clang: warning: argument unused during compilation: &#x27;-L/nix/store/9sqz6h3wmlycd7jfx9imci1mcsp215li-gtk+3-3.24.51/lib&#x27; [-Wunused-command-line-argument]
clang: warning: argument unused during compilation: &#x27;-L/nix/store/k9vqx0p3c51b967fay876fkln971524l-at-spi2-core-2.58.1/lib&#x27; [-Wunused-command-line-argument]
clang: warning: argument unused during compilation: &#x27;-L/nix/store/fhxjbdk0wmihyz8fjwmspswh6v9nkbhk-glib-2.86.1/lib&#x27; [-Wunused-command-line-argument]
clang: warning: argument unused during compilation: &#x27;-L/nix/store/14j2m15qpjzpyh1j2drb9qwinlmhd9fc-cairo-1.18.4/lib&#x27; [-Wunused-command-line-argument]
clang: warning: argument unused during compilation: &#x27;-L/nix/store/x2a4v5zfs7p9y1lng0sw2fa8j5wv6nk0-gdk-pixbuf-2.44.4/lib&#x27; [-Wunused-command-line-argument]
clang: warning: argument unused during compilation: &#x27;-L/nix/store/63v3jc66cfvbl4dpmy72wq51y04ci42f-pango-1.57.0/lib&#x27; [-Wunused-command-line-argument]
clang: warning: argument unused during compilation: &#x27;-L/nix/store/j1wgx0pjgmgvmnsf4yhp91hn0pbw6ks5-harfbuzz-12.1.0/lib&#x27; [-Wunused-command-line-argument]
src/pinsel.c:6:10: fatal error: &#x27;argp.h&#x27; file not found
    6 | #include &lt;argp.h&gt;
      |          ^~~~~~~~
1 error generated.
make: *** [Makefile:24: obj/pinsel.o] Error 1</pre>
