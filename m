From: "Commander07" <Commander07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.psycopg
Date: Tue, 21 Oct 2025 14:45:31 +0000
Message-ID: <454225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454225
X-GitHub-Login: Commander07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (25.11)

### Steps to reproduce

build python313Packages.psycopg

### Can Hydra reproduce this build failure?

Hydra doesn’t try to build the package.

### Link to Hydra build job

_No response_

### Relevant log output

```console
XFAIL tests/types/test_datetime.py::TestDateTimeTz::test_load_datetimetz_tzname[MDY-SQL-2000,1,1~2-2000-01-01]
XFAIL tests/types/test_datetime.py::TestDateTimeTz::test_load_datetimetz_tzname[DMY-SQL-2000,1,1~2-2000-01-01]
XFAIL tests/types/test_string.py::test_quote_percent
FAILED tests/test_waiting.py::test_wait_r[wait_epoll-RW-R-2] - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-90...
FAILED tests/test_waiting.py::test_wait_r[wait-R-R-2] - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-12...
FAILED tests/test_waiting.py::test_wait_r[wait_select-R-R-0.2] - pytest.PytestUnhandledThreadExceptionWarning: Exception in thread Thread-14...
= 3 failed, 5172 passed, 234 skipped, 489 deselected, 37 xfailed in 250.23s (0:04:10) =
```

### Additional context

Amount of tests failed varies but it is always `Exception in thread Thread-*` 

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.16.11-xanmod1, NixOS, 25.11 (Xantusia), 25.11.20251016.3cbe716`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.31.2`
 - nixpkgs: `/nix/store/znhfiza0p3jc6p24nxbkp2npwsviw8nc-source`

### Notify maintainers

@mweinelt 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/454225
