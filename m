From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-26.05] gleam: 1.17.0 -> 1.18.0
Date: Fri, 31 Jul 2026 04:19:56 +0000
Message-ID: <547629.c5139220921@nixpkgs.nixlore.dev>
In-Reply-To: <547629@nixpkgs.nixlore.dev>
References: <547629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547629#issuecomment-5139220921
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This won't work as-is.
```
leam>    Compiling gleam-wasm v1.18.0 (/build/source/compiler-wasm)
gleam> error[E0658]: use of unstable library feature `assert_matches`
gleam>     --> compiler-cli/src/dependencies/tests.rs:2004:5
gleam>      |
gleam> 2004 |     assert_matches!(
gleam>      |     ^^^^^^^^^^^^^^
gleam>      |
gleam>      = note: see issue #82775 <https://github.com/rust-lang/rust/issues/82775> for more information
gleam>
gleam> error[E0658]: use of unstable library feature `assert_matches`
gleam>     --> compiler-cli/src/dependencies/tests.rs:2026:5
gleam>      |
gleam> 2026 |     assert_matches!(
gleam>      |     ^^^^^^^^^^^^^^
gleam>      |
gleam>      = note: see issue #82775 <https://github.com/rust-lang/rust/issues/82775> for more information
gleam>
gleam> error[E0658]: use of unstable library feature `assert_matches`
gleam>  --> compiler-cli/src/dependencies/tests.rs:4:11
gleam>   |
gleam> 4 | use std::{assert_matches, collections::HashMap, rc::Rc};
gleam>   |           ^^^^^^^^^^^^^^
gleam>   |
gleam>   = note: see issue #82775 <https://github.com/rust-lang/rust/issues/82775> for more information
gleam>
gleam> For more information about this error, try `rustc --explain E0658`.
gleam> error: could not compile `gleam-cli` (lib test) due to 3 previous errors
```
