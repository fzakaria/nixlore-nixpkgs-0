From: "Cyb3rVix3n" <Cyb3rVix3n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Backport_to_Stable:_session-desktop_1.16.10_=E2=86=92_1.17.5?=
Date: Sun, 11 Jan 2026 21:25:05 +0000
Message-ID: <479152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/479152
X-GitHub-Login: Cyb3rVix3n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Package name

session-desktop

### Version in unstable

1.17.5

### Version in stable

1.16.10

### Reasoning for backport

Session-desktop 1.16.10 seems to be broken and returns a blank screen. I could reproduce this on two distinct machines.

According to the maintainers version 1.17.5 seems to fix this, also see the issue in the session-desktop project.
[https://github.com/session-foundation/session-desktop/issues/1586](url)

### Notify maintainers

@Alexnortung @UlyssesZh 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/479152
