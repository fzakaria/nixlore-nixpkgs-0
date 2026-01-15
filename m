From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_sphinx_8.2.3_=E2=86=92_9.1.0?=
Date: Thu, 15 Jan 2026 09:58:03 +0000
Message-ID: <480314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/480314
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (26.05)

### Package name

sphinx

### Upstream version

9.1.0

### Nixpkgs version

8.2.3

### Changelog

_No response_

### Additional context

This is needed for updating `strictdoc`, as @LucienDufour experienced https://github.com/NixOS/nixpkgs/pull/471689#issuecomment-3674450819. sphinx 8.2.3 uses docutils < 0.22 while strictdoc requires >= 0.22.2. Newer sphinx would work with docutils < 0.23, so this would do the trick.

Both @LucienDufour and I tried quickly and naively updating the package but did not succeed.

### Notify maintainers

sphinx is unmaintained and the team recently removed (https://github.com/NixOS/nixpkgs/pull/472811). @SuperSandro2000, you currently have an open PR for sphinx, could you help?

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
GitHub: https://github.com/NixOS/nixpkgs/issues/480314
