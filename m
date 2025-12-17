From: "Educorreia932" <Educorreia932@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: paperless-ngx
Date: Wed, 17 Dec 2025 00:56:52 +0000
Message-ID: <471510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/471510
X-GitHub-Login: Educorreia932
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.11)

### Steps to reproduce

```sh
nix build nixpkgs/c8cfcd6#paperless-ngx --rebuild
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/316109807

### Relevant log output

```console
AILED src/documents/tests/test_management_consumer.py::TestConsumer::test_consume_file - AssertionError: Expected 'delay' to have been called once. Called 0 times.
FAILED src/documents/tests/test_management_consumer.py::TestConsumer::test_mac_write - AssertionError: 2 != 0
FAILED src/documents/tests/test_management_consumer.py::TestConsumer::test_slow_write_and_move - AssertionError: Expected 'delay' to have been called once. Called 0 times.
FAILED src/documents/tests/test_management_consumer.py::TestConsumer::test_slow_write_incomplete - AssertionError: Expected 'delay' to have been called once. Called 0 times.
FAILED src/documents/tests/test_management_consumer.py::TestConsumer::test_slow_write_pdf - AssertionError: Expected 'delay' to have been called once. Called 0 times.
FAILED src/documents/tests/test_management_consumer.py::TestConsumerRecursive::test_consume_file - AssertionError: Expected 'delay' to have been called once. Called 0 times.
FAILED src/documents/tests/test_management_consumer.py::TestConsumerRecursive::test_mac_write - AssertionError: 2 != 0
FAILED src/documents/tests/test_management_consumer.py::TestConsumerRecursive::test_slow_write_and_move - AssertionError: Expected 'delay' to have been called once. Called 0 times.
FAILED src/documents/tests/test_management_consumer.py::TestConsumerTags::test_consume_file_with_path_tags - AssertionError: Expected 'delay' to have been called once. Called 0 times.
FAILED src/documents/tests/test_management_consumer.py::TestConsumerRecursive::test_slow_write_incomplete - AssertionError: Expected 'delay' to have been called once. Called 0 times.
FAILED src/documents/tests/test_management_consumer.py::TestConsumerRecursive::test_slow_write_pdf - AssertionError: Expected 'delay' to have been called once. Called 0 times.
11 failed, 1350 passed, 15 skipped, 217 warnings in 711.18s (0:11:51)
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.6.87.2-microsoft-standard-WSL2, NixOS, 25.11 (Xantusia), 25.11.20251206.d9bc5c7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - channels(root): `"nixos-24.05, nixos-wsl"`
 - nixpkgs: `/nix/store/mmbrs76ksccdn0bvvqs4plivwh6xlcs5-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/471510
