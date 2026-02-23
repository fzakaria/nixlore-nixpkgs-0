From: "luxaritas" <luxaritas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Backport_to_Stable:_lutris_0.5.19_=E2=86=92_0.5.20?=
Date: Mon, 23 Feb 2026 00:46:15 +0000
Message-ID: <493182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493182
X-GitHub-Login: luxaritas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Package name

lutris

### Version in unstable

0.5.20

### Version in stable

0.5.19

### Reasoning for backport

Two game sources are largely broken in 0.5.19 - the [EA App source](https://github.com/lutris/lutris/issues/6035) relies on a now-defunct API for fetching games, and [logging in to Itch](https://github.com/lutris/lutris/issues/6215) is blocked by Cloudflare Turnstyle.

Browsing through the [current set of issues on 0.5.20](https://github.com/lutris/lutris/issues?q=is%3Aissue%20label%3A0.5.20), only one seems particularly concerning to my eye: https://github.com/lutris/lutris/issues/6425

### Notify maintainers

@Steinhagen 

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
GitHub: https://github.com/NixOS/nixpkgs/issues/493182
