From: "Malix-Labs" <Malix-Labs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Backport_to_Stable:_github-copilot-cli_0.1.36_=E2=86=92_0.0.328?=
Date: Sat, 25 Oct 2025 22:17:24 +0000
Message-ID: <455655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/455655
X-GitHub-Login: Malix-Labs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Package name

github-copilot-cli

### Version in unstable

0.0.328

### Version in stable

0.1.36

### Reasoning for backport

The SemVer are weird but there seems to have been a refactor since the version present in the current stable (0.1.36)

https://github.com/github/copilot-cli
https://www.npmjs.com/package/@githubnext/github-copilot-cli
https://www.npmjs.com/package/@github/copilot

I don't even know if the two packages are even similar, but they have the same name

There are also different homepages

Also, there has been new releases since: https://github.com/github/copilot-cli/releases

Also notice that the maintainers for both packages (stable and unstable) are different

### Notify maintainers

@malob @dbreyfogle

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
GitHub: https://github.com/NixOS/nixpkgs/issues/455655
