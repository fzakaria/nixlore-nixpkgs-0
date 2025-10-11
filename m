From: "taciturnaxolotl" <taciturnaxolotl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rapidraw: 1.3.2 -> 1.4.1
Date: Sat, 11 Oct 2025 15:53:58 +0000
Message-ID: <451032.c3393444499@nixpkgs.nixlore.dev>
In-Reply-To: <451032@nixpkgs.nixlore.dev>
References: <451032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451032#issuecomment-3393444499
X-GitHub-Login: taciturnaxolotl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 451032`
Commit: `42bb55bb0c55af05dbf4b02f90d4c94759ab2b7b`

---
### `x86_64-linux`

  :x: 1 package failed to build:

- rapidraw

---

Error logs: `x86_64-linux`

rapidraw
<pre>   = help: the same lifetime is referred to in inconsistent ways, making the signature confusing
help: use `'_` for type paths
   |
79 |   pub fn subview_padded(&self, offset: u64, size: u64) -> std::io::Result<PaddedBuf<'_>> {
   |                                                                                    ++++

warning: hiding a lifetime that's elided elsewhere is confusing
   --> rawler/src/rawsource.rs:104:35
    |
104 |   pub fn subview_until_eof_padded(&self, offset: u64) -> std::io::Result<PaddedBuf> {
    |                                   ^^^^^ the lifetime is elided here      --------- the same lifetime is hidden here
    |
    = help: the same lifetime is referred to in inconsistent ways, making the signature confusing
help: use `'_` for type paths
    |
104 |   pub fn subview_until_eof_padded(&self, offset: u64) -> std::io::Result<PaddedBuf<'_>> {
    |                                                                                   ++++

warning: `rawler` (lib) generated 9 warnings
       Error failed to build app:</pre>
