From: "marcin-serwin" <marcin-serwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swi-prolog: 9.2.9 -> 10.0.2
Date: Sat, 31 Jan 2026 14:13:24 +0000
Message-ID: <484079.c3828599093@nixpkgs.nixlore.dev>
In-Reply-To: <484079@nixpkgs.nixlore.dev>
References: <484079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484079#issuecomment-3828599093
X-GitHub-Login: marcin-serwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha)

Command: `nixpkgs-review pr 484079`
Commit: [`cd6250ca6589d5af65b706e71ac8e79c387eb9d0`](https://github.com/NixOS/nixpkgs/commit/cd6250ca6589d5af65b706e71ac8e79c387eb9d0) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/cd6250ca6589d5af65b706e71ac8e79c387eb9d0..pull/484079/head))
Merge: [`76a020a6bc7c4f2fa8ba34e0b8530d8015eaf7c5`](https://github.com/NixOS/nixpkgs/commit/76a020a6bc7c4f2fa8ba34e0b8530d8015eaf7c5)

Logs: https://github.com/marcin-serwin/nixpkgs-review-gha/actions/runs/21545302384

---
### `x86_64-linux`

  :x: 1 package failed to build:

- terminusdb

  :white_check_mark: 5 packages built:

- ape
- apeClex
- pakcs
- swi-prolog
- swi-prolog-gui

---

Error logs: `x86_64-linux`

terminusdb
<pre>     |                          --------------------------------------------------------------    ^ expected `bool`, found integer
     |                          |
     |                          expected because this is `bool`

error[E0308]: mismatched types
  --&gt; /build/cargo-deps-vendor/swipl-0.3.16/src/text.rs:44:22
   |
44 |         if result == 0 {
   |            ------    ^ expected `bool`, found integer
   |            |
   |            expected because this is `bool`

For more information about this error, try `rustc --explain E0308`.
error: could not compile `swipl` (lib) due to 66 previous errors
warning: build failed, waiting for other jobs to finish...
make[2]: *** [distribution/Makefile.rust:53: src/rust/target/release/libterminusdb_dylib.so] Error 101
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [distribution/Makefile.prolog:96: src/rust/librust.so] Error 2
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:12: default] Error 2</pre>

---
### `aarch64-linux`

  :x: 1 package failed to build:

- terminusdb

  :white_check_mark: 5 packages built:

- ape
- apeClex
- pakcs
- swi-prolog
- swi-prolog-gui

---

Error logs: `aarch64-linux`

terminusdb
<pre>     |                          --------------------------------------------------------------    ^ expected `bool`, found integer
     |                          |
     |                          expected because this is `bool`

error[E0308]: mismatched types
  --&gt; /build/cargo-deps-vendor/swipl-0.3.16/src/text.rs:44:22
   |
44 |         if result == 0 {
   |            ------    ^ expected `bool`, found integer
   |            |
   |            expected because this is `bool`

For more information about this error, try `rustc --explain E0308`.
error: could not compile `swipl` (lib) due to 66 previous errors
warning: build failed, waiting for other jobs to finish...
make[2]: *** [distribution/Makefile.rust:53: src/rust/target/release/libterminusdb_dylib.so] Error 101
make[2]: Leaving directory &#x27;/build/source&#x27;
make[1]: *** [distribution/Makefile.prolog:96: src/rust/librust.so] Error 2
make[1]: Leaving directory &#x27;/build/source&#x27;
make: *** [Makefile:12: default] Error 2</pre>

---
### `x86_64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- terminusdb

  :white_check_mark: 3 packages built:

- ape
- apeClex
- swi-prolog

---

Error logs: `x86_64-darwin`

terminusdb
<pre>     |                          --------------------------------------------------------------    ^ expected `bool`, found integer
     |                          |
     |                          expected because this is `bool`

error[E0308]: mismatched types
  --&gt; /nix/build/nix-15691-2249603261/cargo-deps-vendor/swipl-0.3.16/src/text.rs:44:22
   |
44 |         if result == 0 {
   |            ------    ^ expected `bool`, found integer
   |            |
   |            expected because this is `bool`

For more information about this error, try `rustc --explain E0308`.
error: could not compile `swipl` (lib) due to 66 previous errors
warning: build failed, waiting for other jobs to finish...
make[2]: *** [distribution/Makefile.rust:53: src/rust/target/release/libterminusdb_dylib.dylib] Error 101
make[2]: Leaving directory &#x27;/nix/build/nix-15691-2249603261/source&#x27;
make[1]: *** [distribution/Makefile.prolog:96: src/rust/librust.dylib] Error 2
make[1]: Leaving directory &#x27;/nix/build/nix-15691-2249603261/source&#x27;
make: *** [Makefile:12: default] Error 2</pre>

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 1 package failed to build:

- terminusdb

  :white_check_mark: 3 packages built:

- ape
- apeClex
- swi-prolog

---

Error logs: `aarch64-darwin`

terminusdb
<pre>     |                          --------------------------------------------------------------    ^ expected `bool`, found integer
     |                          |
     |                          expected because this is `bool`

error[E0308]: mismatched types
  --&gt; /nix/build/nix-4945-2684542489/cargo-deps-vendor/swipl-0.3.16/src/text.rs:44:22
   |
44 |         if result == 0 {
   |            ------    ^ expected `bool`, found integer
   |            |
   |            expected because this is `bool`

For more information about this error, try `rustc --explain E0308`.
error: could not compile `swipl` (lib) due to 66 previous errors
warning: build failed, waiting for other jobs to finish...
make[2]: *** [distribution/Makefile.rust:53: src/rust/target/release/libterminusdb_dylib.dylib] Error 101
make[2]: Leaving directory &#x27;/nix/build/nix-4945-2684542489/source&#x27;
make[1]: *** [distribution/Makefile.prolog:96: src/rust/librust.dylib] Error 2
make[1]: Leaving directory &#x27;/nix/build/nix-4945-2684542489/source&#x27;
make: *** [Makefile:12: default] Error 2</pre>
