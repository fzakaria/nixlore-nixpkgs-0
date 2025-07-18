From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] mergiraf: 0.11.0 -> 0.12.1
Date: Fri, 18 Jul 2025 14:02:46 +0000
Message-ID: <426390.c3089582156@nixpkgs.nixlore.dev>
In-Reply-To: <426390@nixpkgs.nixlore.dev>
References: <426390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426390#issuecomment-3089582156
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 426390`
Commit: [`befa0f9fa8dccb8f9497cd9766d07d97805d6b52`](https://github.com/NixOS/nixpkgs/commit/befa0f9fa8dccb8f9497cd9766d07d97805d6b52) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/befa0f9fa8dccb8f9497cd9766d07d97805d6b52..pull/426390/head))
Merge: [`00c18241d2b2ef208a9d7193977cbfbfa6d21d7f`](https://github.com/NixOS/nixpkgs/commit/00c18241d2b2ef208a9d7193977cbfbfa6d21d7f)

Logs: https://github.com/Defelo/nixpkgs-review-gha/actions/runs/16372309281

---
### `x86_64-linux`

  :x: 1 package failed to build:

- mergiraf

---

Error logs: `x86_64-linux`

mergiraf
<pre>error[E0658]: `let` expressions in this position are unstable
   --> src/tree_builder.rs:537:12
    |
537 |         if let Some(commutative_parent) = node.commutative_parent_definition()
    |            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

error[E0658]: `let` expressions in this position are unstable
   --> src/tree_builder.rs:538:16
    |
538 |               && let Ok(commutative_merge) =
    |  ________________^
539 | |                 self.commutatively_merge_children(node, commutative_parent, visiting_state)
    | |___________________________________________________________________________________________^
    |
    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

For more information about this error, try `rustc --explain E0658`.
error: could not compile `mergiraf` (lib) due to 12 previous errors</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- mergiraf

---

Error logs: `aarch64-linux`

mergiraf
<pre>error[E0658]: `let` expressions in this position are unstable
   --> src/tree_builder.rs:537:12
    |
537 |         if let Some(commutative_parent) = node.commutative_parent_definition()
    |            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

error[E0658]: `let` expressions in this position are unstable
   --> src/tree_builder.rs:538:16
    |
538 |               && let Ok(commutative_merge) =
    |  ________________^
539 | |                 self.commutatively_merge_children(node, commutative_parent, visiting_state)
    | |___________________________________________________________________________________________^
    |
    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

For more information about this error, try `rustc --explain E0658`.
error: could not compile `mergiraf` (lib) due to 12 previous errors</pre>

---
### `x86_64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mergiraf

---

Error logs: `x86_64-darwin`

mergiraf
<pre>error[E0658]: `let` expressions in this position are unstable
   --> src/tree_builder.rs:537:12
    |
537 |         if let Some(commutative_parent) = node.commutative_parent_definition()
    |            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

error[E0658]: `let` expressions in this position are unstable
   --> src/tree_builder.rs:538:16
    |
538 |               && let Ok(commutative_merge) =
    |  ________________^
539 | |                 self.commutatively_merge_children(node, commutative_parent, visiting_state)
    | |___________________________________________________________________________________________^
    |
    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

For more information about this error, try `rustc --explain E0658`.
error: could not compile `mergiraf` (lib) due to 12 previous errors</pre>

---
### `aarch64-darwin` (sandbox = true)

  :x: 1 package failed to build:

- mergiraf

---

Error logs: `aarch64-darwin`

mergiraf
<pre>error[E0658]: `let` expressions in this position are unstable
   --> src/tree_builder.rs:537:12
    |
537 |         if let Some(commutative_parent) = node.commutative_parent_definition()
    |            ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
    |
    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

error[E0658]: `let` expressions in this position are unstable
   --> src/tree_builder.rs:538:16
    |
538 |               && let Ok(commutative_merge) =
    |  ________________^
539 | |                 self.commutatively_merge_children(node, commutative_parent, visiting_state)
    | |___________________________________________________________________________________________^
    |
    = note: see issue #53667 <https://github.com/rust-lang/rust/issues/53667> for more information

For more information about this error, try `rustc --explain E0658`.
error: could not compile `mergiraf` (lib) due to 12 previous errors</pre>
