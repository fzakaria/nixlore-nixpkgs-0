From: "haku" <haku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python314Packages.urllib3-future
Date: Mon, 02 Nov 2026 10:43:29 +0000
Message-ID: <582188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582188
X-GitHub-Login: haku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

fails in hydra, also `nix-shell -p python314Packages.urllib3-future`.

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/job/nixos/release-26.05/nixpkgs.python314Packages.urllib3-future.x86_64-linux

### Relevant log output

```console
from: https://hydra.nixos.org/build/351217497/log

=========================== short test summary info ============================
FAILED test/test_async_response.py::TestAsyncResponse::test_chunked_decoding_gzip_swallow_garbage - zlib.error: Error -3 while decompressing data: incorrect header check
FAILED test/test_response.py::TestResponse::test_chunked_decoding_gzip_swallow_garbage - zlib.error: Error -3 while decompressing data: incorrect header check
FAILED test/test_ssltransport.py::SingleTLSLayerTestCase::test_start_closed_socket - ValueError: check_hostname requires server_hostname
= 3 failed, 1982 passed, 1363 skipped, 18 deselected, 4 warnings in 97.89s (0:01:37) =
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 7.3.0, NixOS, 26.05 (Yarara), 26.05.20261101.9bb5222`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.34.9`
 - nixpkgs: `/nix/store/42h7k7nz90k8hi5qd9mr2ijnfvbircz4-source`

### Notify maintainers

@dotlambda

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
GitHub: https://github.com/NixOS/nixpkgs/issues/582188
