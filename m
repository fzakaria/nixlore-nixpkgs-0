From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sydbox: 3.51.2 -> 3.59.0
Date: Fri, 08 May 2026 21:49:24 +0000
Message-ID: <517427.c4410108679@nixpkgs.nixlore.dev>
In-Reply-To: <517427@nixpkgs.nixlore.dev>
References: <517427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517427#issuecomment-4410108679
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 517427`
Commit: `adae7d4b48d662497248e475c1b9d4150d8b3122`

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- sydbox
- sydbox.man

---
### `aarch64-linux`

  :x: 2 packages failed to build:

- sydbox
- sydbox.man

---

Error logs: `aarch64-linux`

sydbox
<pre>error[E0308]: mismatched types
    --&gt; src/compat.rs:7383:25
     |
7383 |         stat.st_nlink = u64::from(u16::MAX) + 1;
     |         -------------   ^^^^^^^^^^^^^^^^^^^^^^^ expected `u32`, found `u64`
     |         |
     |         expected due to the type of this binding

warning: this lint expectation is unfulfilled
   --&gt; src/fd.rs:854:10
    |
854 | #[expect(unreachable_code)]
    |          ^^^^^^^^^^^^^^^^
    |
    = note: `#[warn(unfulfilled_lint_expectations)]` on by default

For more information about this error, try `rustc --explain E0308`.
error: could not compile `syd` (lib test) due to 1 previous error
warning: build failed, waiting for other jobs to finish...
warning: `syd` (lib) generated 1 warning</pre>
