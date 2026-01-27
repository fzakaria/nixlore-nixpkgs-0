From: "wjkoh" <wjkoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_sshfs_2.10.0_(Darwin)_=E2=86=92_3.7.5?=
Date: Tue, 27 Jan 2026 01:27:54 +0000
Message-ID: <484251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/484251
X-GitHub-Login: wjkoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Package name

sshfs

### Upstream version

3.7.5

### Nixpkgs version

2.10.0

### Changelog

_No response_

### Additional context

Currently, sshfs is pinned to version 2.10.0 for Darwin. I suspect this was due to previous compatibility issues. However, the latest [changelog for sshfs 3.7.5](https://github.com/libfuse/sshfs/releases/tag/sshfs-3.7.5) mentions that support for macOS (macFUSE 4.1.0) has been added. Given this, I think we can revert the pinning, update sshfs to 3.7.5, and see if it works as intended. We might be able to officially support Darwin again.

### Notify maintainers

@

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/484251
