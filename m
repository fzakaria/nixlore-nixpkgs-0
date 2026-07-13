From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: cpplint
Date: Mon, 13 Jul 2026 09:02:26 +0000
Message-ID: <541361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/541361
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

try building cpplint

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/336720542

### Relevant log output

```console
=========================== short test summary info ============================
FAILED cpplint_clitest.py::TestNoRepoSignature::test_samples[chromium-simple] - AssertionError: Failed check in /build/tmpn98xiaqz/./samples/chromium-sampl...
FAILED cpplint_clitest.py::TestNoRepoSignature::test_samples[vlc-simple] - AssertionError: Failed check in /build/tmpn98xiaqz/./samples/vlc-sample com...
FAILED cpplint_clitest.py::TestNoRepoSignature::test_samples[silly-simple] - AssertionError: Failed check in /build/tmpn98xiaqz/./samples/silly-sample c...
FAILED cpplint_clitest.py::TestNoRepoSignature::test_samples[silly-sed] - AssertionError: Failed check in /build/tmpn98xiaqz/./samples/silly-sample c...
FAILED cpplint_clitest.py::TestNoRepoSignature::test_samples[silly-includeorder_cfirst] - AssertionError: Failed check in /build/tmpn98xiaqz/./samples/silly-sample c...
FAILED cpplint_clitest.py::TestNoRepoSignature::test_samples[silly-filters] - AssertionError: Failed check in /build/tmpn98xiaqz/./samples/silly-sample c...
FAILED cpplint_clitest.py::TestNoRepoSignature::test_samples[silly-cfg] - AssertionError: Failed check in /build/tmpn98xiaqz/./samples/silly-sample c...
FAILED cpplint_clitest.py::TestNoRepoSignature::test_samples[boost-simple] - AssertionError: Failed check in /build/tmpn98xiaqz/./samples/boost-sample c...
FAILED cpplint_clitest.py::TestNoRepoSignature::test_samples[boost-headers_simple] - AssertionError: Failed check in /build/tmpn98xiaqz/./samples/boost-sample c...
FAILED cpplint_clitest.py::TestNoRepoSignature::test_samples[boost-headers_inspect_exclude] - AssertionError: Failed check in /build/tmpn98xiaqz/./samples/boost-sample c...
FAILED cpplint_clitest.py::TestNoRepoSignature::test_samples[protobuf-simple] - AssertionError: Failed check in /build/tmpn98xiaqz/./samples/protobuf-sampl...
FAILED cpplint_clitest.py::TestNoRepoSignature::test_samples[codelite-simple] - AssertionError: Failed check in /build/tmpn98xiaqz/./samples/codelite-sampl...
FAILED cpplint_clitest.py::TestNoRepoSignature::test_samples[v8-simple] - AssertionError: Failed check in /build/tmpn98xiaqz/./samples/v8-sample comp...
FAILED cpplint_clitest.py::TestGitRepoSignature::test_codelite_sample - AssertionError: Failed check in /build/tmpgvemqgr6/./samples/codelite-sampl...
FAILED cpplint_clitest.py::TestMercurialRepoSignature::test_codelite_sample - AssertionError: Failed check in /build/tmpirisiqmp/./samples/codelite-sampl...
FAILED cpplint_clitest.py::TestSvnRepoSignature::test_codelite_sample - AssertionError: Failed check in /build/tmpw3yxgurx/./samples/codelite-sampl...
FAILED cpplint_unittest.py::TestQuiet::testQuietWithoutErrors - assert '/build/sourc...arget_file:\n' == ''
======================= 17 failed, 205 passed in 19.74s ========================
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.0.12-xanmod1, NixOS, 26.11 (Zokor), 26.11.20260626.e73de5b`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.7`
 - nixpkgs: `/nix/store/wgvvbx14rkkisi3r2zbgfh50c263wii4-source`

### Notify maintainers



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
GitHub: https://github.com/NixOS/nixpkgs/issues/541361
