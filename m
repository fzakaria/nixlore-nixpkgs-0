From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bitwarden-desktop: 2026.2.1 -> 2026.3.1
Date: Sun, 03 May 2026 15:46:04 +0000
Message-ID: <516143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516143
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bitwarden/clients/compare/desktop-v2026.2.1...desktop-v2026.3.1

Changelog: https://github.com/bitwarden/clients/releases/tag/desktop-v2026.3.1

The tests currently fail with
```
---- storage::serialization::tests::test_keydata_from_corrupted_bytes stdout ----

thread 'storage::serialization::tests::test_keydata_from_corrupted_bytes' (16816) panicked at ssh_agent/src/storage/serialization.rs:262:47:
called `Result::unwrap()` on an `Err` value: failed without error information; enable debug assertions and the `alloc` feature in rancor for error information
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
note: panic did not contain expected string
      panic message: "called `Result::unwrap()` on an `Err` value: failed without error information; enable debug assertions and the `alloc` feature in rancor for error information"
 expected substring: "subtree pointer overran range"
---- storage::serialization::tests::test_keydata_from_empty_bytes stdout ----

thread 'storage::serialization::tests::test_keydata_from_empty_bytes' (16817) panicked at ssh_agent/src/storage/serialization.rs:269:43:
called `Result::unwrap()` on an `Err` value: failed without error information; enable debug assertions and the `alloc` feature in rancor for error information
note: panic did not contain expected string
      panic message: "called `Result::unwrap()` on an `Err` value: failed without error information; enable debug assertions and the `alloc` feature in rancor for error information"
 expected substring: "subtree pointer overran range"
```
## Things done

- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/516143
base-commit: 3928961bd45766fec3778a3afe26ca87e4df0ff4
