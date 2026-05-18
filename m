From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turso: 0.4.0 -> 0.6.0
Date: Mon, 18 May 2026 07:57:10 +0000
Message-ID: <502943.c4475578092@nixpkgs.nixlore.dev>
In-Reply-To: <502943@nixpkgs.nixlore.dev>
References: <502943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502943#issuecomment-4475578092
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 502943`
Commit: `c752e31885e079b204ecdcf06aa02507c965767b`

---
### `x86_64-linux`

  :white_check_mark: 1 package built:

- turso

---
### `aarch64-linux`

  :x: 1 package failed to build:

- turso

---
### `x86_64-darwin`

  :white_check_mark: 1 package built:

- turso

---
### `aarch64-darwin`

  :x: 1 package failed to build:

- turso

---

turso
<pre> 32 | pub struct ExtensionApi {
    | ----------------------- this is the found type
    |
   ::: extensions/core/src/lib.rs:32:1
    |
 32 | pub struct ExtensionApi {
    | ^^^^^^^^^^^^^^^^^^^^^^^ this is the expected type
    = help: you can use `cargo tree` to explore your dependency tree
note: function defined here
   --&gt; extensions/completion/src/lib.rs:14:1
    |
 14 | / register_extension! {
 15 | |     vtabs: { CompletionVTabModule }
 16 | | }
    | |_^
    = note: this error originates in the macro `register_extension` (in Nightly builds, run with -Z macro-backtrace for more info)

For more information about this error, try `rustc --explain E0308`.
error: could not compile `turso_cli` (bin &quot;tursodb&quot; test) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>

---

turso
<pre> 32 | pub struct ExtensionApi {
    | ----------------------- this is the found type
    |
   ::: extensions/core/src/lib.rs:32:1
    |
 32 | pub struct ExtensionApi {
    | ^^^^^^^^^^^^^^^^^^^^^^^ this is the expected type
    = help: you can use `cargo tree` to explore your dependency tree
note: function defined here
   --&gt; extensions/completion/src/lib.rs:14:1
    |
 14 | / register_extension! {
 15 | |     vtabs: { CompletionVTabModule }
 16 | | }
    | |_^
    = note: this error originates in the macro `register_extension` (in Nightly builds, run with -Z macro-backtrace for more info)

For more information about this error, try `rustc --explain E0308`.
error: could not compile `turso_cli` (bin &quot;tursodb&quot; test) due to 1 previous error
warning: build failed, waiting for other jobs to finish...</pre>
