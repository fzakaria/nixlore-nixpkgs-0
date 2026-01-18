From: "Crocmagnon" <Crocmagnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Backport_to_Stable:_btop_1.4.5_=E2=86=92_1.4.6?=
Date: Sun, 18 Jan 2026 07:36:11 +0000
Message-ID: <481249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481249
X-GitHub-Login: Crocmagnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Package name

btop

### Version in unstable

1.4.6

### Version in stable

1.4.5

### Reasoning for backport

1.4.5 breaks I/O display for btrfs (https://github.com/aristocratos/btop/issues/1270). This has been addressed in https://github.com/aristocratos/btop/pull/1285 which is released in 1.4.6.

### Notify maintainers

@khaneliman @rmcgibbo @ryan4yin

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this backport does not yet exist in an [open pull request](https://github.com/NixOS/nixpkgs/pulls?q=is%3Apr+in%3Atitle+backport).
- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%229.needs%3A+port+to+stable%22+).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/481249
