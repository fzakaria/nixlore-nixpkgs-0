From: "taciturnaxolotl" <taciturnaxolotl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidraw: 1.6.2 -> 1.6.3
Date: Sat, 12 Sep 2026 16:50:26 +0000
Message-ID: <562375.c5647299779@nixpkgs.nixlore.dev>
In-Reply-To: <562375@nixpkgs.nixlore.dev>
References: <562375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562375#issuecomment-5647299779
X-GitHub-Login: taciturnaxolotl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 562375`
Commit: `ad7f49d8bfa71bf7703e17ff51d74e3fa9f9c0e5`

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- rapidraw

---

rapidraw
<pre>    |
126 |     let mut is_valid = false;
    |         ^^^^^^^^^^^^
    |
    = note: consider using `_is_valid` instead
    = note: `#[warn(unused_variables)]` (part of `#[warn(unused)]`) on by default

warning: value assigned to `is_valid` is never read
   --&gt; build.rs:133:17
    |
133 |                 is_valid = true;
    |                 ^^^^^^^^^^^^^^^
    |
    = help: maybe it is overwritten before being read?
    = note: `#[warn(unused_assignments)]` (part of `#[warn(unused)]`) on by default

warning: `RapidRAW` (build script) generated 2 warnings
error: failed to build archive at `/nix/var/nix/b/1bv5g4g33m0xz3q7ljry4kfsd0/source/target/aarch64-apple-darwin/release/deps/librapidraw_lib.a`: No space left on device (os error 28)

error: could not compile `RapidRAW` (lib) due to 1 previous error</pre>
