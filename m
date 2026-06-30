From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sydbox: 3.51.2 -> 3.59.0
Date: Tue, 30 Jun 2026 16:25:59 +0000
Message-ID: <517427.c4845721057@nixpkgs.nixlore.dev>
In-Reply-To: <517427@nixpkgs.nixlore.dev>
References: <517427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517427#issuecomment-4845721057
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 517427`
Commit: `7681f8306757e4815c7eddb168dbc88b78947c1d`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- sydbox

---
### `aarch64-linux`

  :x: 1 package failed to build:

- sydbox

---

sydbox
<pre>   Compiling brunch v0.8.1
   Compiling syn v2.0.117
   Compiling tempfile v3.27.0
   Compiling scroll_derive v0.13.1
   Compiling strum_macros v0.28.0
   Compiling scroll v0.13.0
   Compiling goblin v0.10.7
   Compiling syd v3.56.0 (/build/source)
   Compiling xz2 v0.1.7
error[E0308]: mismatched types
    --&gt; src/compat.rs:7684:25
     |
7684 |         stat.st_nlink = u64::from(u16::MAX) + 1;
     |         -------------   ^^^^^^^^^^^^^^^^^^^^^^^ expected `u32`, found `u64`
     |         |
     |         expected due to the type of this binding

For more information about this error, try `rustc --explain E0308`.
error: could not compile `syd` (lib test) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>
