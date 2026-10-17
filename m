From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: matrix-synapse-unwrapped
Date: Sat, 17 Oct 2026 11:47:59 +0000
Message-ID: <575220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/575220
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.11)

### Steps to reproduce

```
nix build github:nixos/nixpkgs/9ee383f7eabd19a536e3070ba7ce50b236c6a56b#matrix-synapse-unwrapped
```

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/349489054

### Relevant log output

```console
matrix-synapse> tests.storage.test_user_directory.UserDirectoryStoreTestCase.test_search_user_dir_dotted_dotless_i_case_insensitivity
matrix-synapse> ===============================================================================
matrix-synapse> [ERROR]
matrix-synapse> Traceback (most recent call last):
matrix-synapse>   File "/build/source/tests/handlers/test_oidc.py", line 1165, in test_map_userinfo_to_user
matrix-synapse>     self.complete_sso_login.assert_called_once_with(
matrix-synapse>   File "/nix/store/xahxrjs30p3mw0a42bqg9ikgkikskw8m-python3-3.14.8/lib/python3.14/unittest/mock.py", line 997, in assert_called_once_with
matrix-synapse>     raise AssertionError(msg)
matrix-synapse> builtins.AssertionError: Expected 'mock' to be called once. Called 0 times.
matrix-synapse>
matrix-synapse> tests.handlers.test_oidc.OidcHandlerTestCase.test_map_userinfo_to_user
matrix-synapse> -------------------------------------------------------------------------------
matrix-synapse> Ran 5256 tests in 410.051s
matrix-synapse>
matrix-synapse> FAILED (skips=209, errors=1, successes=5046)
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.56, NixOS, 26.11 (Zokor), 26.11.20261015.3536189`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.3`
 - nixpkgs: `/nix/store/g2r2yqxc61ly7xgp4zlakkj719glcbav-source`

### Notify maintainers

@sumnerevans @Ma27 @NickCao @teutat3s @transcaffeine @skowalak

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
GitHub: https://github.com/NixOS/nixpkgs/issues/575220
