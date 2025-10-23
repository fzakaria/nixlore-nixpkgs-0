From: "dustins" <dustins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_linuxKernel.packages.linux=5F6=5F16.drbd_9.2.12?= =?utf-8?q?_=E2=86=92_9.2.15?=
Date: Thu, 23 Oct 2025 02:46:59 +0000
Message-ID: <454752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/454752
X-GitHub-Login: dustins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (25.05)

### Package name

linuxKernel.packages.linux_6_16.drbd

### Upstream version

9.2.15

### Nixpkgs version

9.2.12

### Changelog

https://github.com/LINBIT/drbd/blob/drbd-9.2.15/ChangeLog

### Additional context

Looks like changing [this](https://github.com/NixOS/nixpkgs/blob/7f6fb5ddc5ae4e5a72ba3846ed8fecdb4c140ef4/pkgs/os-specific/linux/drbd/driver.nix#L15-L20) would update multiple kernels to the latest and bring kernel support up to at least 6.17-rc5. The [broken attribute](https://github.com/NixOS/nixpkgs/blob/7f6fb5ddc5ae4e5a72ba3846ed8fecdb4c140ef4/pkgs/os-specific/linux/drbd/driver.nix#L60) would also need to be changed I think.

This should probably be updated in unstable too which is already at 9.2.14 but I figured that might need to be another issue?

### Notify maintainers


@birkb 
---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aopen+is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/454752
