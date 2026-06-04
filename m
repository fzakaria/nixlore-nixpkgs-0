From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gleam: 1.16.0 -> 1.17.0
Date: Thu, 04 Jun 2026 15:42:10 +0000
Message-ID: <527716.c4623746381@nixpkgs.nixlore.dev>
In-Reply-To: <527716@nixpkgs.nixlore.dev>
References: <527716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527716#issuecomment-4623746381
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For context

```
gleam> running 4 tests
gleam>   Resolving versions
gleam>   Resolving versions
gleam>   Resolving versions
gleam>   Resolving versions
gleam>   Compiling escript_with_wrong_arity_main_function
gleam>   Compiling escript_without_main_function
gleam>   Compiling escript_ok
gleam> Downloading packages
gleam> test tests::escript_success_with_dependency ... FAILED
gleam>    Compiled in 2.76s
gleam>    Compiled in 2.78s
gleam>    Compiled in 2.79s
gleam> test tests::escript_without_main_function ... ok
gleam> test tests::escript_with_wrong_arity_main_function ... ok
gleam> Hello, Joe!
gleam> test tests::escript_success ... ok
gleam>
gleam> failures:
gleam>
gleam> ---- tests::escript_success_with_dependency stdout ----
gleam>
gleam> thread 'tests::escript_success_with_dependency' (2964588) panicked at test-commands/src/tests.rs:18:46:
gleam> should compile successfully: FileIo { kind: Directory, action: Create, path: "/homeless-shelter/Library/Caches/gleam/hex/hexpm/packages", err: Some("Read-only file system (os error 30)") }
gleam> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
gleam>
gleam>
gleam> failures:
gleam>     tests::escript_success_with_dependency
gleam>
gleam> test result: FAILED. 3 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 4.86s
```
