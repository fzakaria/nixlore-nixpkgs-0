From: "rseichter" <rseichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: atuin
Date: Tue, 13 Oct 2026 08:42:08 +0000
Message-ID: <573527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/573527
X-GitHub-Login: rseichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

Run darwin-rebuild, observe build failure.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/349081028

### Relevant log output

```console
test pty::cursor_reports_follow_output_order::split_7_16 ... ok
test pty::cursor_reports_follow_output_order::split_3_5 ... ok
test filtered_commands_leave_no_captured_output ... FAILED

failures:

---- filtered_commands_leave_no_captured_output stdout ----

thread 'filtered_commands_leave_no_captured_output' (2141847) panicked at crates/atuin/tests/e2e_capture.rs:142:9:
timed out waiting for the last command's captured output; captured: []
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace


failures:
    filtered_commands_leave_no_captured_output

test result: FAILED. 7 passed; 1 failed; 0 ignored; 0 measured; 0 filtered out; finished in 31.10s

error: test failed, to rerun pass `-p atuin --test e2e_capture`
```

### Additional context

_No response_

### System metadata

 - system: `"aarch64-darwin"`
 - host os: `Darwin 27.0.0, macOS 27.0.1`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.34.8`
 - nixpkgs: `/nix/store/ghasbyyjrmlg6sl7v04hiq8n57kcy9a9-source`

### Notify maintainers

@SuperSandro2000 @Sciencentistguy @0x4A6F @R-VdP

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
GitHub: https://github.com/NixOS/nixpkgs/issues/573527
