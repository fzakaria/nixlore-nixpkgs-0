From: "tmplt" <tmplt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_Request:_python3Packages.fmpy_0.3.27_=E2=86=92_0.3.32?=
Date: Sat, 07 Nov 2026 08:51:06 +0000
Message-ID: <584335@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/584335
X-GitHub-Login: tmplt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Package name

python3Packages.fmpy

### Upstream version

0.3.32

### Nixpkgs version

0.3.27

### Changelog

https://github.com/CATIA-Systems/FMPy/releases/tag/v0.3.32

### Additional context

fmpy is currently out-of-date by almost a year. I am the current maintainer but no longer depend on the library. This is mainly because a move away from Python on my end, but also due to the time required to maintain the package: fmpy has been rewritten to use an internal Rust library, making an update non-trivial (not counting all the patches nixpkgs must apply).

I'm considering removing the package. If and when this issue is marked stale (unless requested to do so earlier), I will close this issue and create a removal PR. If someone else would like to take ownership of the packaging effort, feel free to do so.

### Notify maintainers

Tagging people who've been involved in the packaging effort thus far: @doronbehar @balodja @GaetanLepage.

Also tagging the maintainer of fmpy to signal that the library is difficult to package: @t-sommer.

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this package update does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Aopen+is%3Apr+label%3A%228.has%3A+package+%28update%29%22) or in [Nixpkgs Unstable](https://search.nixos.org/packages?channel=unstable).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+package+%28update%29%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/584335
