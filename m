From: "luryus" <luryus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Backport_to_Stable:_python313Packages.grpcio_1.71.0_=E2=86=92_1?= =?utf-8?q?.74.0?=
Date: Wed, 01 Oct 2025 11:10:48 +0000
Message-ID: <447702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/447702
X-GitHub-Login: luryus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Package name

python313Packages.grpcio

### Version in unstable

1.74.0

### Version in stable

1.71.0

### Reasoning for backport

Version 1.71.0 has this bug that has been since patched in newer versions (e.g. 1.71.2 and 1.74.0): https://github.com/grpc/grpc/issues/38290

### Notify maintainers



---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this backport does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+in%3Atitle+backport).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+label%3A%229.needs%3A+port+to+stable%22+).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/447702
