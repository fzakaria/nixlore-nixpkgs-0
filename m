From: "chrjabs" <chrjabs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: patool
Date: Sun, 19 Jul 2026 13:13:15 +0000
Message-ID: <543510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/543510
X-GitHub-Login: chrjabs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

`nix build .#patool`, or see Hydra.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/337493178

### Relevant log output
```console
=========================== short test summary info ============================
FAILED tests/archives/test_pytarfile.py::TestPytarfile::test_py_tarfile_bz2 - patoolib.util.PatoolError: could not find list_bzip2 in <module 'patoolib.p...
FAILED tests/archives/test_pytarfile.py::TestPytarfile::test_py_tarfile_bz2_file - patoolib.util.PatoolError: could not find list_bzip2 in <module 'patoolib.p...
FAILED tests/archives/test_pytarfile.py::TestPytarfile::test_tar_lzma - patoolib.util.PatoolError: could not find list_lzma in <module 'patoolib.pr...
FAILED tests/archives/test_pytarfile.py::TestPytarfile::test_tar_xz - patoolib.util.PatoolError: could not find list_xz in <module 'patoolib.prog...
FAILED tests/archives/test_tar.py::TestTar::test_tar_bz2 - patoolib.util.PatoolError: could not find list_bzip2 in <module 'patoolib.p...
FAILED tests/archives/test_tar.py::TestTar::test_tar_bz2_file - patoolib.util.PatoolError: could not find list_bzip2 in <module 'patoolib.p...
FAILED tests/archives/test_tar.py::TestTar::test_tar_lzip - patoolib.util.PatoolError: could not find list_lzip in <module 'patoolib.pr...
FAILED tests/archives/test_tar.py::TestTar::test_tar_lzma - patoolib.util.PatoolError: could not find list_lzma in <module 'patoolib.pr...
FAILED tests/archives/test_tar.py::TestTar::test_tar_xz - patoolib.util.PatoolError: could not find list_xz in <module 'patoolib.prog...
FAILED tests/archives/test_tar.py::TestTar::test_tar_xz_file - patoolib.util.PatoolError: could not find list_xz in <module 'patoolib.prog...
FAILED tests/test_mime.py::TestMime::test_mime_file - AssertionError: 'application/x-bzip2' != 'application/x-tar'
FAILED tests/test_mime.py::TestMime::test_mime_file_bzip - AssertionError: 'application/x-bzip2' != 'application/x-tar'
========== 12 failed, 70 passed, 108 skipped, 40 deselected in 7.72s ===========
```
### Additional context

_No response_

### System metadata

At least hydra on `x86_64-linux` and `aarch64-linux`.

### Notify maintainers

@marius851000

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
GitHub: https://github.com/NixOS/nixpkgs/issues/543510
