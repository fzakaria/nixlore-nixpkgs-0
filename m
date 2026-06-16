From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tau-{radio,tower}: init at 0.2.3
Date: Tue, 16 Jun 2026 09:08:40 +0000
Message-ID: <532232.c4716819679@nixpkgs.nixlore.dev>
In-Reply-To: <532232@nixpkgs.nixlore.dev>
References: <532232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532232#issuecomment-4716819679
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result for [#532232](https://github.com/NixOS/nixpkgs/pull/532232)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 532232`
Commit: [`a4c751bb6ef216bd0218b6bf300ce270ff528075`](https://github.com/NixOS/nixpkgs/commit/a4c751bb6ef216bd0218b6bf300ce270ff528075) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/a4c751bb6ef216bd0218b6bf300ce270ff528075..pull/532232/head))
Merge: [`b280e465fb4dff8503b90296e1b70d444c994da2`](https://github.com/NixOS/nixpkgs/commit/b280e465fb4dff8503b90296e1b70d444c994da2)

Logs: https://github.com/eljamm/nixpkgs-review-gha/actions/runs/27605606854

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- tau-radio
- tau-tower

---
### `aarch64-linux`

  :x: 1 package failed to build:

- tau-radio

  :white_check_mark: 1 package built:

- tau-tower

---

Error logs: `aarch64-linux`

tau-radio
<pre>error[E0308]: mismatched types
   --&gt; /build/tau-radio-0.2.3-vendor/source-registry-0/opusenc-0.3.1/src/comments.rs:109:17
    |
107 |             crate::ffi::ope_comments_add_picture_from_memory(
    |             ------------------------------------------------ arguments to this function are incorrect
108 |                 self.ptr,
109 |                 picture.as_ptr() as *const i8,
    |                 ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^ expected `*const u8`, found `*const i8`
    |
    = note: expected raw pointer `*const u8`
               found raw pointer `*const i8`
note: function defined here
   --&gt; /build/source/target/aarch64-unknown-linux-gnu/release/build/opusenc-sys-5813bc05db8a9eee/out/bindings.rs:3:66005
    |
  3 | ...ans no comment)\n\\return Error code&quot;] pub fn ope_comments_add_picture_from_memory (comments : * mut OggOpusComments , ptr : * c...
    |                                                  ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

For more information about this error, try `rustc --explain E0308`.
error: could not compile `opusenc` (lib) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- tau-radio
- tau-tower

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 2 packages built:

- tau-radio
- tau-tower
