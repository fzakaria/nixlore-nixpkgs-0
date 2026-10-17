From: "mnixry" <mnixry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: bear.aarch64-darwin
Date: Sat, 17 Oct 2026 08:09:50 +0000
Message-ID: <575171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575171
X-GitHub-Login: mnixry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

```
nix run "github:NixOS/nixpkgs/nixpkgs-unstable#bear"
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/349418254

### Relevant log output

```console
test cases::semantic::swiftc_frontend_flag_execution_yields_no_entry ... ok
test cases::semantic::swiftc_single_file_execution_yields_single_entry ... ok
test cases::semantic::swiftc_version_flag_yields_no_entry ... ok
test cases::semantic::swiftc_whole_module_invocation_yields_one_entry_per_source_with_full_arguments ... ok
test cases::semantic::synthesized_header_entry_drops_a_glued_output_flag ... ok
test fixtures::external_dependencies::compiler_c_works ... ok
test fixtures::external_dependencies::compiler_cxx_works ... ok
test fixtures::external_dependencies::echo_works ... ok
test fixtures::external_dependencies::false_works ... ok
test fixtures::external_dependencies::make_works ... ok
test fixtures::external_dependencies::shell_works ... ok
test fixtures::external_dependencies::sleep_works ... ok
test fixtures::external_dependencies::true_works ... ok
test fixtures::infrastructure::tests::assert_min_count_test ... ok
test fixtures::infrastructure::tests::compilation_matcher ... ok
test cases::semantic::ti_cgt_code_composer_studio_command_yields_single_entry ... ok
test fixtures::infrastructure::tests::event_matcher_arguments ... ok
test fixtures::infrastructure::tests::event_matcher_executable_name ... ok
test fixtures::infrastructure::tests::event_matcher_executable_path ... ok
test fixtures::infrastructure::tests::environment_creation ... ok
test fixtures::infrastructure::tests::file_creation ... ok
test fixtures::infrastructure::tests::run_c_compiler_error_handling ... ok
test cases::semantic::ti_cgt_non_compiling_invocations_yield_no_entry ... ok
test cases::semantic::ti_tiarmclang_execution_yields_single_entry ... ok
test cases::semantic::vala_default_mode_produces_single_entry ... ok
test cases::semantic::vala_multiple_sources_produce_single_entry ... ok
test fixtures::infrastructure::tests::run_c_compiler_basic ... ok
test cases::semantic::vala_transpile_mode_produces_single_entry ... ok
test cases::semantic::ti_cgt_driver_names_yield_single_entry ... ok

failures:

---- cases::exit_codes::signal_tears_down_build_process_tree stdout ----

thread 'cases::exit_codes::signal_tears_down_build_process_tree' (97406638) panicked at tests/integration/tests/cases/exit_codes.rs:358:13:
build never recorded its grandchild pid
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- cases::semantic::semantic_print_compilers_does_not_block_on_stdin stdout ----
Error: bear semantic --print-compilers did not exit within 5s; it must not block on stdin


failures:
    cases::exit_codes::signal_tears_down_build_process_tree
    cases::semantic::semantic_print_compilers_does_not_block_on_stdin

test result: FAILED. 191 passed; 2 failed; 0 ignored; 0 measured; 0 filtered out; finished in 107.23s

error: test failed, to rerun pass `-p integration-tests --test integration`
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 25.6.0, macOS 26.7.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.9`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/store/5vs4qbrqmz85cghh9iphcwybaxgjpqvq-source`

### Notify maintainers

@DieracDelta

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/575171
