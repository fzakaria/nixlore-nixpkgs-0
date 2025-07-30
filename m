From: "uncenter" <uncenter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: ts_query_ls
Date: Wed, 30 Jul 2025 12:02:36 +0000
Message-ID: <429584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429584
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

Try to build `ts_query_ls`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/303725904, https://hydra.nixos.org/build/303725903, https://hydra.nixos.org/build/303725902, https://hydra.nixos.org/build/303725901

### Relevant log output
```console
     Running unittests src/main.rs (target/x86_64-unknown-linux-gnu/release/deps/ts_query_ls-9aa81a36e302a354)

running 117 tests
test handlers::code_action::test::server_code_action::case_1 ... ok
test handlers::code_action::test::server_code_action::case_2 ... ok
test handlers::code_action::test::server_code_action::case_3 ... ok
test handlers::completion::test::server_completions::case_01 ... ok
test handlers::completion::test::server_completions::case_02 ... ok
test handlers::completion::test::server_completions::case_03 ... ok
test handlers::completion::test::server_completions::case_04 ... ok
test handlers::completion::test::server_completions::case_05 ... ok
test handlers::completion::test::server_completions::case_07 ... ok
test handlers::completion::test::server_completions::case_06 ... ok
test handlers::completion::test::server_completions::case_09 ... ok
test handlers::completion::test::server_completions::case_08 ... ok
test handlers::completion::test::server_completions::case_10 ... ok
test handlers::completion::test::server_completions::case_12 ... ok
test handlers::completion::test::server_completions::case_13 ... FAILED
test handlers::completion::test::server_completions::case_11 ... ok
test handlers::completion::test::server_completions::case_14 ... ok
test handlers::completion::test::server_completions::case_15 ... ok
test handlers::diagnostic::test::server_diagnostics::case_01 ... ok
test handlers::diagnostic::test::server_diagnostics::case_02 ... ok
test handlers::diagnostic::test::server_diagnostics::case_03 ... ok
test handlers::diagnostic::test::server_diagnostics::case_05 ... ok
test handlers::diagnostic::test::server_diagnostics::case_04 ... ok
test handlers::diagnostic::test::server_diagnostics::case_06 ... ok
test handlers::diagnostic::test::server_diagnostics::case_08 ... ok
test handlers::diagnostic::test::server_diagnostics::case_09 ... ok
test handlers::diagnostic::test::server_diagnostics::case_07 ... ok
test handlers::diagnostic::test::server_diagnostics::case_11 ... ok
test handlers::diagnostic::test::server_diagnostics::case_12 ... ok
test handlers::diagnostic::test::server_diagnostics::case_10 ... ok
test handlers::diagnostic::test::server_diagnostics::case_13 ... ok
test handlers::diagnostic::test::server_diagnostics::case_15 ... ok
test handlers::diagnostic::test::server_diagnostics::case_14 ... ok
test handlers::diagnostic::test::server_diagnostics::case_17 ... ok
test handlers::diagnostic::test::server_diagnostics::case_16 ... ok
test handlers::diagnostic::test::server_diagnostics::case_18 ... ok
test handlers::diagnostic::test::server_diagnostics::case_20 ... ok
test handlers::diagnostic::test::server_diagnostics::case_19 ... ok
test handlers::diagnostic::test::server_diagnostics::case_21 ... ok
test handlers::diagnostic::test::server_diagnostics::case_23 ... ok
test handlers::diagnostic::test::server_diagnostics::case_22 ... ok
test handlers::diagnostic::test::server_diagnostics::case_24 ... ok
test handlers::diagnostic::test::server_diagnostics::case_25 ... ok
test handlers::diagnostic::test::server_diagnostics::case_27 ... ok
test handlers::diagnostic::test::server_diagnostics::case_26 ... ok
test handlers::diagnostic::test::server_diagnostics::case_28 ... ok
test handlers::diagnostic::test::server_diagnostics::case_29 ... ok
test handlers::diagnostic::test::server_diagnostics::case_30 ... ok
test handlers::diagnostic::test::server_diagnostics::case_31 ... ok
test handlers::diagnostic::test::server_diagnostics::case_32 ... ok
test handlers::diagnostic::test::server_diagnostics::case_34 ... ok
test handlers::diagnostic::test::server_diagnostics::case_33 ... ok
test handlers::diagnostic::test::server_diagnostics::case_36 ... ok
test handlers::diagnostic::test::server_diagnostics::case_35 ... ok
test handlers::did_change::test::server_did_change::case_1 ... ok
test handlers::diagnostic::test::server_diagnostics::case_37 ... ok
test handlers::did_change::test::server_did_change::case_2 ... ok
test handlers::did_change_configuration::test::server_did_change_configuration ... ok
test handlers::did_open::test::server_did_open_document ... ok
test handlers::document_highlight::test::document_highlight::case_1 ... ok
test handlers::document_highlight::test::document_highlight::case_3 ... ok
test handlers::document_highlight::test::document_highlight::case_2 ... ok
test handlers::document_highlight::test::document_highlight::case_4 ... ok
test handlers::document_highlight::test::document_highlight::case_6 ... ok
test handlers::document_highlight::test::document_highlight::case_5 ... ok
test handlers::document_highlight::test::document_highlight::case_8 ... ok
test handlers::document_highlight::test::document_highlight::case_7 ... ok
test handlers::document_symbol::test::document_symbol::case_1 ... ok
test handlers::formatting::test::server_formatting::case_1 ... ok
test handlers::formatting::test::server_formatting::case_3 ... ok
test handlers::formatting::test::server_formatting::case_4 ... ok
test handlers::formatting::test::server_formatting::case_2 ... ok
test handlers::goto_definition::test::goto_definition::case_1 ... ok
test handlers::goto_definition::test::goto_definition::case_2 ... ok
test handlers::goto_definition::test::goto_definition::case_3 ... ok
test handlers::hover::test::hover::case_01 ... ok
test handlers::hover::test::hover::case_02 ... ok
test handlers::hover::test::hover::case_03 ... ok
test handlers::hover::test::hover::case_04 ... ok
test handlers::hover::test::hover::case_05 ... ok
test handlers::hover::test::hover::case_06 ... ok
test handlers::hover::test::hover::case_07 ... ok
test handlers::hover::test::hover::case_08 ... ok
test handlers::hover::test::hover::case_09 ... ok
test handlers::hover::test::hover::case_10 ... ok
test handlers::hover::test::hover::case_11 ... ok
test handlers::hover::test::hover::case_12 ... ok
test handlers::hover::test::hover::case_13 ... ok
test handlers::hover::test::hover::case_14 ... ok
test handlers::hover::test::hover::case_15 ... ok
test handlers::hover::test::hover::case_16 ... ok
test handlers::hover::test::hover::case_17 ... ok
test handlers::hover::test::hover::case_18 ... ok
test handlers::hover::test::hover::case_19 ... ok
test handlers::hover::test::hover::case_20 ... ok
test handlers::hover::test::hover::case_21 ... ok
test handlers::hover::test::hover::case_22 ... ok
test handlers::hover::test::hover::case_23 ... ok
test handlers::hover::test::hover::case_24 ... ok
test handlers::hover::test::hover::case_25 ... ok
test handlers::initialize::test::server_initialize ... ok
test handlers::references::test::capture_references::case_1 ... ok
test handlers::formatting::test::server_formatting::case_5 ... ok
test handlers::references::test::capture_references::case_3 ... ok
test handlers::references::test::capture_references::case_2 ... ok
test handlers::references::test::capture_references::case_4 ... ok
test handlers::references::test::capture_references::case_6 ... ok
test handlers::rename::test::server_rename::case_1 ... ok
test handlers::references::test::capture_references::case_5 ... ok
test handlers::rename::test::server_rename::case_3 ... ok
test handlers::selection_range::test::server_selection_range::case_1 ... ok
test handlers::rename::test::server_rename::case_2 ... ok
test handlers::selection_range::test::server_selection_range::case_2 ... ok
test handlers::workspace_symbol::test::document_symbol ... FAILED
test handlers::semantic_tokens::test::semantic_tokens_full ... ok
test test_helpers::test::initialize_server_helper::case_1 ... ok
test test_helpers::test::initialize_server_helper::case_2 ... ok

failures:

---- handlers::completion::test::server_completions::case_13 stdout ----

thread 'handlers::completion::test::server_completions::case_13' panicked at src/handlers/completion.rs:887:9:
assertion failed: `(left == right)`

Diff < left / right > :
 Some(
     Response {
         jsonrpc: Version,
         result: Array [
             Object {
                 "kind": Number(9),
<                "label": String("cpp"),
>                "label": String("other"),
             },
             Object {
                 "kind": Number(9),
<                "label": String("other"),
>                "label": String("cpp"),
             },
         ],
         id: Number(
             1,
         ),
     },
 )


note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- handlers::workspace_symbol::test::document_symbol stdout ----

thread 'handlers::workspace_symbol::test::document_symbol' panicked at src/handlers/workspace_symbol.rs:176:9:
assertion failed: `(left == right)`

Diff < left / right > :
 Some(
     Response {
         jsonrpc: Version,
         result: Array [
             Object {
                 "kind": Number(13),
                 "location": Object {
                     "range": Object {
                         "end": Object {
<                            "character": Number(34),
<                            "line": Number(0),
>                            "character": Number(11),
>                            "line": Number(5),
                         },
                         "start": Object {
<                            "character": Number(22),
<                            "line": Number(0),
>                            "character": Number(2),
>                            "line": Number(5),
                         },
                     },
<                    "uri": String("file:///build/source/queries/test_workspace/queries/cpp/folds.scm"),
>                    "uri": String("file:///build/source/queries/test_workspace/queries/other/highlights.scm"),
                 },
<                "name": String("@fold.region"),
>                "name": String("@variable"),
             },
             Object {
                 "kind": Number(13),
                 "location": Object {
                     "range": Object {
                         "end": Object {
<                            "character": Number(33),
<                            "line": Number(2),
>                            "character": Number(20),
>                            "line": Number(7),
                         },
                         "start": Object {
<                            "character": Number(20),
<                            "line": Number(2),
>                            "character": Number(11),
>                            "line": Number(7),
                         },
                     },
<                    "uri": String("file:///build/source/queries/test_workspace/queries/cpp/folds.scm"),
>                    "uri": String("file:///build/source/queries/test_workspace/queries/other/highlights.scm"),
                 },
<                "name": String("@fold.imports"),
>                "name": String("@function"),
             },
             Object {
                 "kind": Number(13),
                 "location": Object {
                     "range": Object {
                         "end": Object {
                             "character": Number(11),
<                            "line": Number(5),
>                            "line": Number(13),
                         },
                         "start": Object {
                             "character": Number(2),
<                            "line": Number(5),
>                            "line": Number(13),
                         },
                     },
                     "uri": String("file:///build/source/queries/test_workspace/queries/other/highlights.scm"),
                 },
<                "name": String("@variable"),
>                "name": String("@constant"),
             },
             Object {
                 "kind": Number(13),
                 "location": Object {
                     "range": Object {
                         "end": Object {
<                            "character": Number(20),
<                            "line": Number(7),
>                            "character": Number(34),
>                            "line": Number(0),
                         },
                         "start": Object {
<                            "character": Number(11),
<                            "line": Number(7),
>                            "character": Number(22),
>                            "line": Number(0),
                         },
                     },
<                    "uri": String("file:///build/source/queries/test_workspace/queries/other/highlights.scm"),
>                    "uri": String("file:///build/source/queries/test_workspace/queries/cpp/folds.scm"),
                 },
<                "name": String("@function"),
>                "name": String("@fold.region"),
             },
             Object {
                 "kind": Number(13),
                 "location": Object {
                     "range": Object {
                         "end": Object {
<                            "character": Number(11),
<                            "line": Number(13),
>                            "character": Number(33),
>                            "line": Number(2),
                         },
                         "start": Object {
<                            "character": Number(2),
<                            "line": Number(13),
>                            "character": Number(20),
>                            "line": Number(2),
                         },
                     },
<                    "uri": String("file:///build/source/queries/test_workspace/queries/other/highlights.scm"),
>                    "uri": String("file:///build/source/queries/test_workspace/queries/cpp/folds.scm"),
                 },
<                "name": String("@constant"),
>                "name": String("@fold.imports"),
             },
         ],
         id: Number(
             1,
         ),
     },
 )




failures:
    handlers::completion::test::server_completions::case_13
    handlers::workspace_symbol::test::document_symbol

test result: FAILED. 115 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.32s

error: test failed, to rerun pass `--bin ts_query_ls`
```
### Additional context

Fails on all four platforms according to Hydra. Might be flaky tests, I tried updating to the latest 3.9.0 but that didn't resolve the tests failing.

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 24.5.0, macOS 15.5`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.28.4`
 - nixpkgs: `/nix/store/7ln0qilwhb0bb9s2dny5vwxi72symp73-source`

### Notify maintainers

@ribru17

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/429584
